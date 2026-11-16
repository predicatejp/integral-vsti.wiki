# AVX2・FMA必須ビルドの安全な起動境界

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：音源全体をAVX2・FMAで最適化しながら、非対応CPUでは不正命令を実行する前にVST3のロードを失敗させる。

採用方式は、両OSのRustビルドへ`+avx2,+fma`を指定し、`GetPluginFactory`、`ModuleEntry`、`InitDll`の入口だけをbaseline命令の裸関数として固定する構成。検出はモジュール／Factoryの起動時に行う。音声コールバックにCPU検出や関数ポインターの配送を追加しない。

![起動経路](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/cpu-startup/startup.svg)

## ビルド方式の比較

| 方式 | 利点 | 必要な配慮 |
| --- | --- | --- |
| genericビルド＋DSP関数の`target_feature` | 通常のRust入口をbaselineのまま保てる。 | 非inlineの子関数には設定が自動伝播しない。対象関数とunsafe境界を広く管理する必要がある。 |
| 全体`+avx2,+fma`＋裸関数の起動境界 | 依存を含む命令選択とinlineの自由度を保ち、実行時配送を増やさない。 | ローダー初期化と裸関数のunwind情報を実バイナリで検証する。 |

コンパイル時に有効なfeatureは`is_x86_feature_detected!`で常にtrueへ畳み込まれるため、このマクロを全体最適化ビルドの起動判定には使わない。通常のRust関数を入口にすると、判定前のコードへAVX命令が入る余地も残る。[Rustのfeature検出](https://doc.rust-lang.org/std/macro.is_x86_feature_detected.html)、[naked属性](https://doc.rust-lang.org/reference/attributes/codegen.html#the-naked-attribute)。

## CPUとOSの判定

| 手順 | 要件 |
| --- | --- |
| CPUID leaf 0 | 最大基本leafが7以上。 |
| CPUID leaf 1 ECX | FMA、XSAVE、OSXSAVE、AVX、およびSSE3・SSSE3・SSE4.1・SSE4.2。maskは`0x1c181201`。 |
| XGETBV(0) | XMMとYMMの状態保存が共に有効（`XCR0 & 6 == 6`）。XSAVE/OSXSAVE確認後だけ実行する。 |
| CPUID leaf 7、subleaf 0 EBX | AVX2のbit 5が有効。 |

SSE3〜SSE4.2はLLVMが`+avx2,+fma`の依存として有効化するため、仮想CPUで個別に隠された場合も拒否する。OSの状態保存確認はRust標準ライブラリの判定と同じ要件に沿う。[Rust標準ライブラリのx86検出](https://doc.rust-lang.org/src/std_detect/detect/os/x86.rs.html)。

非対応時はモジュール開始がfalse、Factory取得がnullを返す。Factoryをモジュール開始より先に呼んだ場合にも同じ判定を行う。これらはVST3ホストがロード失敗として扱う戻り値である。[公式VST3 Windowsローダー](https://github.com/steinbergmedia/vst3_public_sdk/blob/master/source/vst/hosting/module_win32.cpp)。

## ローダー初期化とunwind

WindowsのCRT初期化はVST3入口より先に実行されるため、入口の逆アセンブルだけで安全性を判断しない。検証したDLLはTLS callbackが0件で、非対応CPU上でもCRTを含む全DLLロード／アンロードが成功した。Linuxの初期化配列は`frame_dummy`とRust標準ライブラリの引数保存で、いずれもbaseline命令だった。[Windows CRT初期化](https://learn.microsoft.com/en-us/cpp/build/run-time-library-behavior?view=msvc-170)。

CPUIDが変更するcallee-savedのRBXはpush/popで保存し、WindowsにはSEH、LinuxにはCFIを付ける。Factory入口にも、Windowsの40byte（shadow spaceを含む）／Linuxの8byteのstack確保を記述する。R11へ一時退避するだけの試作は、通常の復帰時には値を戻せても非同期unwindでRBXを復元できず、棄却した。[Windows x64のunwind規約](https://learn.microsoft.com/en-us/cpp/build/x64-calling-convention?view=msvc-170)、[Rust裸関数のunwind](https://doc.rust-lang.org/reference/inline-assembly.html#rules-for-naked-inline-assembly)。

`RtlLookupFunctionEntry`と`RtlVirtualUnwind`を使用し、入口・プロローグ後・CPUID前後・エピローグの20命令位置から、RSP・復帰アドレス・RBXの復元を確認した。stable/MSRVの両DLLで成功。Linuxでも両関数のFDEとCFA/RBX復元規則を確認した。[Windows unwind結果とPE情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/cpu-startup/unwind.json)、[Linux CFI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/cpu-startup/elf-cfi.txt)。

## CPU別ロード結果

Rust stable 1.99.1（LLVM23.1.1）とMSRV 1.95.0、QEMU 7.2.22、Wine11.0を使用。実装検証時のソースは`a4b32e68dea2d222cd495cdde29d994061ce7429`、比較元mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。

Linuxはgeneric/globalの2ビルド×13CPU条件、合計26条件で、ロード・Factory先行呼出し・モジュール開始・Factory取得・解放・アンロードを確認した。

| CPUモデル | 期待動作 | generic | global AVX2/FMA |
| --- | --- | --- | --- |
| `core2duo` | 拒否 | 成功 | 成功 |
| `Nehalem` | 拒否 | 成功 | 成功 |
| `SandyBridge` | 拒否 | 成功 | 成功 |
| `Haswell,-avx2` | 拒否 | 成功 | 成功 |
| `Haswell,-fma` | 拒否 | 成功 | 成功 |
| `Haswell,-xsave` | 拒否 | 成功 | 成功 |
| `Haswell,-avx` | 拒否 | 成功 | 成功 |
| `Haswell,level=1` | 拒否 | 成功 | 成功 |
| `Haswell,-sse3` | 拒否 | 成功 | 成功 |
| `Haswell,-ssse3` | 拒否 | 成功 | 成功 |
| `Haswell,-sse4.1` | 拒否 | 成功 | 成功 |
| `Haswell,-sse4.2` | 拒否 | 成功 | 成功 |
| `Haswell` | 受理 | 成功 | 成功 |

Windowsは全体AVX2/FMAのstable/MSRVビルド×6CPU条件、合計12条件を同じ手順で確認した。

| CPUモデル | 期待動作 | stable 1.99.1 | MSRV 1.95.0 |
| --- | --- | --- | --- |
| `core2duo` | 拒否 | 成功 | 成功 |
| `SandyBridge` | 拒否 | 成功 | 成功 |
| `Haswell,-avx2` | 拒否 | 成功 | 成功 |
| `Haswell,-fma` | 拒否 | 成功 | 成功 |
| `Haswell,-xsave` | 拒否 | 成功 | 成功 |
| `Haswell` | 受理 | 成功 | 成功 |

stableの検証ビルドは最終起動コードを作業差分でビルドしたため、埋込みversionは`dev-fbc8145620d5ca2fbb66450e363f79954aebf9df`。MSRV Windowsは最終snapshot `a4b32e6`そのものをビルドした。各実バイナリのhashを結果JSONへ保持する。

対応CPUでは両OSの既存SDK ABI検査（100インスタンス、float32/64、ノート、保存・復元、ライフサイクル）も成功。非対応CPUでは同じ検査プログラムの`--unsupported-cpu`モードが成功した。MSRV Windowsの製品DLLでも両モードを確認した。[全38条件とバイナリhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/cpu-startup/results.json)。

## 検証環境の切り分け

- 最初のQEMU起動は依存ライブラリ展開と重なってQEMU自体がSIGBUSになった。展開完了後にversion確認から全条件を再実行した。
- Wine8はsandboxの`/run/user`へのIPC作成で起動できず、公式WineHQのWine11を私有領域へ展開した。Wine11は通常sandbox内で動作した。
- QEMUからWineの通常wrapperを起動するだけでは、Wineの再execでネイティブ実行へ戻りCPUマスクが失われた。この結果を負例の合否に使わず、Wine公式loaderの条件を確認して検証時だけ`WINELOADERNOEXEC=1`を指定し、全条件を再実行した。Wine本体の書換えは行わない。[Wine11のloader](https://github.com/wine-mirror/wine/blob/wine-11.0/dlls/ntdll/unix/loader.c)。

## 再現資料

[ロード検査Cソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/cpu-startup/cpu-loader.c)、[Windows unwind検査Cソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/cpu-startup/cpu-unwind.c)、[CPU行列の実行スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/cpu-startup/reproduce.py)。Windowsはx64のCコンパイラーで、Linuxは`cc -O2 cpu-loader.c -ldl -o cpu-loader`でビルドする。Windows用は`cl /O2 cpu-loader.c`および`cl /O2 cpu-unwind.c`を使用できる。

`reproduce.py --help`に従い、ビルドしたloader、製品ライブラリ、QEMU、Wine、専用prefixを指定する。Wine prefixは事前に初期化し、他の試験と共用しない。恒久ABI検査の拒否モードは`abi-smoke <library> --unsupported-cpu`で実行する。

Rust/リンカー、依存クレート、ビルドフラグ、起動境界を変更した場合は、実ライブラリの非対応CPUロードとunwind検証を繰り返す。

[調査の索引](AVX2-FMA-2026-11-14)
