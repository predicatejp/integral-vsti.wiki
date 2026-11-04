# O38: 測定用バイナリの由来と独立ビルドの確認

共有targetで別worktreeを切り替えた際、先に作成されたソースのmtimeが既存成果物より古いと、Cargoが本体をFreshとして再使用する例を確認した。EFのchunk16試作では、最初のビルドが0.02秒で終わり、chunk32のDLLと命令列が残った。ソースの更新時刻を進めて再ビルドするとCompilingとなり、stack予約量とDLL hashも変わった。

この事象を受け、既存の実VST測定について保存DLL/SOのハッシュ、埋込みversion、保存したソース差分、Compilingの記録を照合した。ファイル名・Git IDだけから実際の生成物を推定しない。

## 保存物の照合

| 比較・保存物 | 想定ソース | 保存hashと測定JSON | 本体Compilingログ | その他の根拠 |
|---|---|---|---|---|
| Windows baseline.dll | 27ecc45 | 一致 | あり、71秒 | 埋込みversion一致。後述の独立再ビルドとコード・データ一致 |
| Windows C6 DLL | b82bbb1 | 一致 | あり、4.23秒 | 埋込みversion一致。保存targetのDLLとbuild-infoも一致 |
| W3 Windows C17 DLL | 8c9754d | 一致 | 保存ファイルなし | 埋込みversion一致。保存patchはmain→8c9754dのsrc差分と一致 |
| W2 Linux baseline.so | 27ecc45 | 一致 | あり、82秒 | 独立再ビルドとファイル全体が一致 |
| W2 Linux C12 SO | 3a8b07d | 一致 | あり、7.21秒 | 保存patchはmain→3a8b07dのsrc差分と一致 |
| Windows chunk32 DLL | ff680ff | 保存されたhashと一致 | あり、3.43秒 | 埋込みversion一致 |

W3のC17は、埋込みversionと測定したDLLの同一性を確認できたが、本体のCompilingログが保存されていなかった。中間測定として記録を保持し、最終比較には別targetで新規生成したバイナリを使う。

旧Windows DLLのversionは、コンパイラーが最初32 bytesを定数領域、末尾12 bytesを2個の即値書込みへ分割していた。class_info2のRIP相対読込みと書込み先を追い、44文字を復元した。

- baseline: `dev-27ecc45e105abaab7497e26146ca5a6d0c68dce4`
- C6: `dev-b82bbb1af2595136ebe198831141aec0cb6bab61`
- C17: `dev-8c9754deb96a9703025e21122c42907af4b62f8d`

[監査JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/windows-artifact-audit.json)には完全なSHA256、versionの読出し位置、各PE sectionのhash、測定JSONとの対応、保存patchの一致判定を収録した。

## baseline27の最初の独立再ビルド（Linux target未指定）

開始時に存在しない専用targetを作り、Windows MSVCとLinux GNUをCPU4・1 jobで順次生成した。`release --locked --lib -vv`、Rust 1.99.1、WindowsはLLVM 19 lld-linkと既存のMSVC SDK、LinuxはX11のビルド環境を使用した。

本体のCompiling記録を必須とし、全tracked filesのhash、Git HEAD、clean状態を各ビルドの前後で比較した。ソース内容は両ビルドを通じて変わらず、build-infoも27ecc45、dirty=falseだった。計測はWindows 72.43秒、Linux 84.69秒で完了した。

ソースhashはファイル名順に「相対ファイル名＋NUL＋内容」を連結してSHA256を求めた。値は `e95d49ea23a10c29d52daebf202c5bba68b4dd69b19a36d0ed4019c42b38a97a`。DLL/SOのhashは、ビルド後に退避した実ファイルから読んだ。

| 新規保存物 | SHA256 |
|---|---|
| baseline.dll | `cfd80276a9f6780b02ced962effb6212df66f733a2d3a52f8ad66fd96a9b5888` |
| baseline-default.so | `59dcd531a56c45aab1bc64cc48fe5e62de38cb815f6aff36e8dfa902bd847568` |

Linuxは旧baseline.soと全bytesが一致した。Windowsは54,150,656 bytes中12 bytesだけが異なり、差分はCOFFの時刻、Debug Directoryの時刻、CodeView GUIDの範囲に収まった。この3つのメタデータを除く全bytesは一致し、.textも完全一致した。既存baselineの実コードを独立生成で再確認できた。

## 最終候補4b310e3の最初の独立ビルド

最終ソース `4b310e3ee7d1452d22c0a61b43b7230290a0f8f2` についても、baselineとは別の新規targetでWindows/Linuxを生成した。CPU4・1 job、コンパイラー、Cargoコマンド、依存設定はbaselineと同じ。Windowsは76.14秒、Linuxは84.84秒で完了した。

各OSで本体のCompiling、Git HEADと全tracked filesのビルド前後一致、build-infoのdirty=falseを確認した。ソースhashは `8243aed68f176d54701fa817966a08de558911dccb34394fbf2969e543ce6c86`。DLLのclass_info2から復元したversionも、最終commit全40桁と一致した。

| 最終候補の保存物 | SHA256 |
|---|---|
| candidate-independent.dll | `babdc0ae26644544c3ea35efbb3eb64e0877d07b77e2626564165e1036ebc3d3` |
| candidate-default.so | `39f9c95ebf8980b408f110e67d2d61b58771ad03bf9f10cc3537572e90ddc584` |

初回の対応は[独立ビルド時の対応表](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest-independent.json)へ保存した。現在の保存名は上表のとおりであり、最終測定物は次節で区別する。

[候補初回ビルドmetadata](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/metadata-independent-build.json) / [候補Windows完全ログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/windows.log) / [候補Linux完全ログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/linux.log) / [DLLの埋込みversionとsection](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/embedded-version.json)

## 4b版で配布経路を揃えた測定物

公式のbuild-vst3.pyはLinuxでも`--target x86_64-unknown-linux-gnu`を明示する。最初の独立ビルドはこの指定を省いていた。候補バンドルの.textは未指定版より64 bytes大きく、hashも異なったため、最終比較を配布と同じtarget指定へ統一した。

baseline27は、既存の専用target内にある未使用のGNU target subdirへ、`release --locked --lib --target x86_64-unknown-linux-gnu -j 1 -vv`で再生成した。CPU4、Compiling記録、全tracked sourceの前後一致、build-infoの27ecc45/dirty=falseを確認し、81.63秒で完了した。候補のLinux SOは、ABI・GUI検証で生成したバンドルと全bytesが等しい保存物を用いる。

Windows候補も、169ファイル・CRC・PE x86_64・versionを検査した配布ZIPのDLLと全bytesが同じ保存物へ揃えた。配布DLLの.textは先の独立ビルドと完全一致する。先行する既定target版・独立DLLの音声比較は過去記録として保持した。4b版の配布経路で比較した保存物は次のとおり。

| 4b版の比較保存物 | SHA256 | 由来 |
|---|---|---|
| baseline.dll | `cfd80276a9f6780b02ced962effb6212df66f733a2d3a52f8ad66fd96a9b5888` | 独立MSVCビルド |
| candidate-4b.dll | `0918561cfabcd40b40297bebecc5eddf74915b14feaa2c3e9738da8df182913f` | 配布ZIPと同一のDLL |
| baseline.so | `9858158252c577e84090224c70f092a8c02f53729075103a32ae26f553600a93` | 独立GNUビルド、target明示 |
| candidate-4b.so | `75ecef6356042e60516aff858823f1e69f7e52928c5ba7399c26fb8df2f3e66c` | ABI検証済みGNUバンドルと同一 |

[現行manifest](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest.json)は最終4ファイルと保存した履歴版を区別し、各実ファイルのhashをソースcommit・source hashへ対応付ける。baseline-default.so、candidate-default.so、candidate-independent.dllは先行比較の再現用として残す。

[明示GNU baselineの証明](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-explicit/metadata.json) / [完全ビルドログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-explicit/linux.log) / [Linuxバンドルのsection比較](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/linux-bundle-sections.json) / [Windowsバンドルのsection比較](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/windows-bundle-sections.json) / [配布ZIPの検査要約](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/windows-distribution-summary.json) / [LinuxバンドルとABI検証ログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/distribution-linux.log) / [Windowsバンドルログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/distribution-windows.log)

## 21744adの最終配布ビルド

検証設定とMiri試験量の調整後、最終commit `21744ad8b855dc9d7da2af88bca24eca8dc361a9`を公式build-vst3.pyで再生成した。変更されたsrc/synth.rsからテスト項目を除いた製品ソースは4b版と同一だった。全tracked sourceのhashは `357ef4c43c8d074fa7be6f91ee28f29d0c538376b6c1f7b4ddf61fbc8c0e94c7`。

CPU4・1 job・Rust 1.99.1でLinux GNUとWindows MSVCを順にビルドし、本体のCompiling、前後のsource一致、build-infoの21744ad・dirty=falseを確認した。バンドル作成・検査を含む所要時間はLinux 11.75秒、Windows 7.34秒だった。ZIPの全CRC、ライブラリと保存物の全bytes一致を検証した。Linuxは183ファイル、Windowsは169ファイルで、WindowsのMachineは0x8664。

| 最終候補 | SHA256 |
|---|---|
| candidate.so | `e7fe3533fb3e8130b6011382dc8a48f873fd082245c5135a739a30d37bb0ba2c` |
| candidate.dll | `06e3a0360a241a2adbd3a2435c975fc2dbf936b5f76e5d064bc65cb2885e2b37` |
| Linux ZIP | `9cb335c0f866a77ef38b516bbf18b06cb3c511951e2f82392a747caf4a91fa7b` |
| Windows ZIP | `b458cf23bde41e8e430ac928f88e54811da533d15e14f70ae8489626ff4247cf` |

Windows .textの差は12 bytesで、すべてclass_info2の開発版version末尾12文字の即値だった。Linux .textの命令アドレスと命令数は一致し、差のある1790命令中1786命令は同じ定数データへ向けたRIP相対アドレスの変更だった。残りはclass_info2のversion先頭32文字のロード2個と末尾12文字の即値2個であり、44文字を復元して両commitとの一致を確認した。DSP演算と読出す値は変わっていない。

4b版のDLL/SOとmanifestを履歴として保存し、[現行manifest](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest.json)のcandidateを217版へ更新した。旧4b版と比較した結果はその実測物へ対応付けたまま保持する。

[最終build metadata](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/metadata.json) / [Linux完全ログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/linux.log) / [Windows完全ログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/windows.log) / [製品ソースの同一性](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/product-source-equality.json) / [section比較](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/section-comparison.json) / [Linuxの全変更命令と読出し値](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/linux-text-instructions.json) / [Linux照合スクリプト](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/compare-linux-instructions.py)

## 再現資料

[ビルドmetadata](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/metadata.json) / [Windows完全ログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/windows.log) / [Linux完全ログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/linux.log) / [Windows section・メタデータ比較](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/windows-section-comparison.json) / [Linux全体比較](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/linux-comparison.json)

公開ログでは個人・作業領域の絶対パスを`<repository>`・`<target>`・`<cargo-home>`・`<toolchain>`等へ正規化した。metadataは元ログと公開ログのSHA256を分けて持ち、ソースとバイナリのhashは実ファイルの値を保持する。

[独立ビルド脚本](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/build-independent-libraries.py)はソース・出力先・SDK等のパスを引数で指定し、Windows/Linuxの両targetを明示する。新しいtargetだけを受け付け、期待するcommitとビルド前後の全ソース一致を検査する。[Linux target未指定だった初回の脚本](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/build-independent-libraries-default-target.py)も履歴として保存した。

```sh
python build-independent-libraries.py \
  --source REPOSITORY --target NEW_TARGET --output LIBRARY_DIRECTORY \
  --logs LOG_DIRECTORY --commit 27ecc45e105abaab7497e26146ca5a6d0c68dce4 \
  --cross-tools CROSS_TOOLS --llvm-root LLVM_ROOT \
  --xwin-cache XWIN_CACHE --x11-root X11_ROOT --cpu 4
```

[旧baseline Windowsログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/old-baseline-windows.log) / [旧C6 Windowsログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/old-c6-windows.log) / [旧baseline Linuxログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/old-baseline-linux.log) / [旧C12 Linuxログ](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/old-c12-linux.log)
