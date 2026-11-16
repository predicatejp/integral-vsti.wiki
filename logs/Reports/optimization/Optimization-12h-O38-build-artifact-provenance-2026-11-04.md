# O38: 測定用バイナリの由来と独立ビルドの確認

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

現行の配布版は`4aa7f97eb39324644ef9dd13d0eba16ff00f8f51`。このページは独立ビルドから現行配布物までの由来と、保存した履歴版を区別して記録する。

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

[監査JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/windows-artifact-audit.json)には完全なSHA256、versionの読出し位置、各PE sectionのhash、測定JSONとの対応、保存patchの一致判定を収録した。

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

初回の対応は[独立ビルド時の対応表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest-independent.json)へ保存した。現在の保存名は上表のとおりであり、最終測定物は次節で区別する。

[候補初回ビルドmetadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/metadata-independent-build.json) / [候補Windows完全ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/windows.log) / [候補Linux完全ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/linux.log) / [DLLの埋込みversionとsection](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/embedded-version.json)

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

[現行manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest.json)は最終4ファイルと保存した履歴版を区別し、各実ファイルのhashをソースcommit・source hashへ対応付ける。baseline-default.so、candidate-default.so、candidate-independent.dllは先行比較の再現用として残す。

[明示GNU baselineの証明](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-explicit/metadata.json) / [完全ビルドログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-explicit/linux.log) / [Linuxバンドルのsection比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/linux-bundle-sections.json) / [Windowsバンドルのsection比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/windows-bundle-sections.json) / [配布ZIPの検査要約](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/windows-distribution-summary.json) / [LinuxバンドルとABI検証ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/distribution-linux.log) / [Windowsバンドルログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-candidate-build/distribution-windows.log)

## 履歴: 21744adの配布ビルド

検証設定とMiri試験量の調整後、commit `21744ad8b855dc9d7da2af88bca24eca8dc361a9`を公式build-vst3.pyで再生成した。変更されたsrc/synth.rsからテスト項目を除いた製品ソースは4b版と同一だった。全tracked sourceのhashは `357ef4c43c8d074fa7be6f91ee28f29d0c538376b6c1f7b4ddf61fbc8c0e94c7`。

CPU4・1 job・Rust 1.99.1でLinux GNUとWindows MSVCを順にビルドし、本体のCompiling、前後のsource一致、build-infoの21744ad・dirty=falseを確認した。バンドル作成・検査を含む所要時間はLinux 11.75秒、Windows 7.34秒だった。ZIPの全CRC、ライブラリと保存物の全bytes一致を検証した。Linuxは183ファイル、Windowsは169ファイルで、WindowsのMachineは0x8664。

| 最終候補 | SHA256 |
|---|---|
| candidate-217.so | `e7fe3533fb3e8130b6011382dc8a48f873fd082245c5135a739a30d37bb0ba2c` |
| candidate-217.dll | `06e3a0360a241a2adbd3a2435c975fc2dbf936b5f76e5d064bc65cb2885e2b37` |
| Linux ZIP | `9cb335c0f866a77ef38b516bbf18b06cb3c511951e2f82392a747caf4a91fa7b` |
| Windows ZIP | `b458cf23bde41e8e430ac928f88e54811da533d15e14f70ae8489626ff4247cf` |

Windows .textの差は12 bytesで、すべてclass_info2の開発版version末尾12文字の即値だった。Linux .textの命令アドレスと命令数は一致し、差のある1790命令中1786命令は同じ定数データへ向けたRIP相対アドレスの変更だった。残りはclass_info2のversion先頭32文字のロード2個と末尾12文字の即値2個であり、44文字を復元して両commitとの一致を確認した。DSP演算と読出す値は変わっていない。

4b版のDLL/SOとmanifestを履歴として保存し、[現行manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest.json)のcandidateを217版へ更新した。旧4b版と比較した結果はその実測物へ対応付けたまま保持する。

[最終build metadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/metadata.json) / [Linux完全ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/linux.log) / [Windows完全ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/windows.log) / [製品ソースの同一性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/product-source-equality.json) / [section比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/section-comparison.json) / [Linuxの全変更命令と読出し値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/linux-text-instructions.json) / [Linux照合スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final217-build/compare-linux-instructions.py)

## 履歴: 5548de0の配布ビルド

Miri専用の反復数調整後、`5548de0b01977699044555e7fa6bb9059e20c2cf`を同じ公式経路でビルドした。4b版以後に変わった3つのsrcファイルについて、テスト項目を除いた製品ソースの同一性を確認した。全tracked sourceのhashは `2a1b90c0383d99e79e7dd3f9051085a106fbe2e1d60c1c2d7ae0230f1bb2c21d`。

CPU4・1 jobでLinux 7.45秒、Windows 7.59秒。両方でCompiling、source前後一致、build-infoの最終commit・dirty=false、ZIP全CRC・保存ライブラリとのbytes一致を確認した。Linux ZIPは183ファイル・27,466,683 bytes、Windows ZIPは169ファイル・26,992,387 bytes。Windows PE Machineは0x8664。

| 最終候補 | SHA256 |
|---|---|
| candidate-5548.so | `ab82ca247d2c88d6ebe12859fb16eeb180dd85ecca37862e461cf08077b31768` |
| candidate-5548.dll | `3f62bf7b601a7dd4ad512c1ba8ff1a1bbd8ace6fc0fd51b5a164a55ac370adcf` |
| Linux ZIP | `00420ff16caafb38be5dc37897266a00764b20c68556817fbbe0b33ea0309a84` |
| Windows ZIP | `e556050584cb1f234268ba039d1fb5ddb7bd4bf514295d174a03949ad78cc803` |

4b版と比べたWindows .textの差は9 bytesで、すべてversion末尾12文字の即値領域に収まる。Linux .textは3011 bytesが異なり、差のある2818命令のうち2814命令が同じ定数データへのRIP相対参照、残る4命令がversionの読出し・即値書込みである。命令アドレス・命令数は一致し、DSP演算と読出す値は同一だった。

217版も`candidate-217`として保存し、[現行manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest.json)を5548版へ更新した。公式ZIP名と、ホストに返す完全なcommit入りversion・build-infoを一致させている。

[最終build metadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final5548-build/metadata.json) / [Linuxログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final5548-build/linux.log) / [Windowsログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final5548-build/windows.log) / [製品ソース同一性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final5548-build/product-source-equality.json) / [section比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final5548-build/section-comparison.json) / [Linuxの命令・読出し値照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final5548-build/linux-text-instructions.json) / [照合スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final5548-build/compare-linux-instructions.py)

## 履歴: 0ff42a7の配布ビルド

C++検証fixtureとMiri実行構成を調整した`0ff42a745a5ca7d50d4e41b2525bf13f17aca6a8`を対象に、公式build-vst3.pyでWindows/LinuxのバンドルとZIPを生成した。4b版以降の製品ソースは同一で、全tracked sourceのhashは `b2a47b93912c7d52b9b77ceba6bb7c229525ba4dfb16e8ce439aec938b7f6225`。

CPU4・1 job、Linux 7.22秒、Windows 7.41秒。Compiling、ビルド前後のsource一致、dirty=false、ZIPの全CRCと保存バイナリの一致を確認した。Linux ZIPは183ファイル・27,466,637 bytes、Windows ZIPは169ファイル・26,992,383 bytes。アーカイブ名・build-info・ホスト向けversionに最終commitの40桁を含む。

| 最終候補 | SHA256 |
|---|---|
| candidate-0ff.so | `49663a8dc365c05fae5353816f0d37292df86225b3bb5a5d6619020abb639365` |
| candidate-0ff.dll | `007b21666014beb673be6cff1d353de439a27b35e6db225c3ebbe09b691279b1` |
| Linux ZIP | `16c7a398f7f8a4ef8e6e2f639b88a6402e50de6c4d850ce5c231833cac054d45` |
| Windows ZIP | `e83ccb2dd4a7b103caa15c576cc3ada62bd8e8952fa5444d07b78da0270da47e` |

4b版とのWindows .text差11 bytesは、version末尾12文字の即値領域だけだった。Linux .text差2107 bytesに対応する1955命令中、1951命令は同じ定数データへのRIP相対参照で、4命令はversionのロードと即値だった。命令アドレスと命令数は一致し、DSPの演算・読出し値は同一である。旧5548版を退避し、[現行manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest.json)のcandidateを当時の0ff版へ更新した。

[最終build metadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final0ff-build/metadata.json) / [Linuxログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final0ff-build/linux.log) / [Windowsログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final0ff-build/windows.log) / [製品ソース同一性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final0ff-build/product-source-equality.json) / [section比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final0ff-build/section-comparison.json) / [Linuxの命令・読出し値照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final0ff-build/linux-text-instructions.json) / [照合スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final0ff-build/compare-linux-instructions.py)

## 履歴: f275c9dの配布ビルド

GUI検証fixtureの調整後、`f275c9d22f359d165926ec4cd58025d443965cac`を公式build-vst3.pyで再生成した。4b版以降の製品ソースは同一で、全tracked sourceのhashは `f576754f22803725340ce565d7a5b15862a7552e5db503e8478582064ee7b356`。

CPU10・1 job・Rust 1.99.1で、Linux 6.92秒、Windows 6.98秒。Compiling、ビルド前後のsource一致、dirty=false、ZIPの全CRCと保存バイナリの一致を確認した。Linux ZIPは183ファイル・27,466,667 bytes、Windows ZIPは169ファイル・26,992,385 bytes。Windows PE Machineは0x8664。アーカイブ名・build-info・ホスト向けversionは完全なcommit IDで一致する。

| 現行配布物 | SHA256 |
|---|---|
| candidate-f275.so | `41d2601c5b7503fc96542ecb0b6394f7d68594c64bfc6e47d6ad43dfd837823f` |
| candidate-f275.dll | `605f4686ecc10d019c9e2333c750ee85ab14a2dfe0a4ec237a8644b028e25000` |
| Linux ZIP | `56734d4cbe89e2b75caad575fa6c826d2c75dfb2d88f43af099e70aa84a9513d` |
| Windows ZIP | `e03b0e8b9358ee2b75196698d0041e4e1ab8bb4f3d850d0cd6add9ffdb0e3e25` |

4b版と比べたWindows .textの11 bytes差は、version末尾12文字の即値領域だけだった。Linux .textは1139 bytesが異なり、変更された1051命令のうち1048命令は同じ定数データへのRIP相対参照、残る3命令はversionの先頭16文字の読出しと末尾12文字の即値だった。versionの中間16文字は同じアドレスの定数が置き換わり、その読出し命令自体は同一である。4断片から44文字のversionを復元した。命令アドレス・命令数・DSPの演算と読出し値は同一だった。

旧版は`candidate-0ff`として退避し、[現行manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest.json)のcandidateをf275版へ更新した。実測に使用する保存DLL/SOは配布ZIP内の実ファイルと全bytes一致する。

[build metadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/finalf275-build/metadata.json) / [Linuxログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/finalf275-build/linux.log) / [Windowsログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/finalf275-build/windows.log) / [製品ソース同一性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/finalf275-build/product-source-equality.json) / [section比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/finalf275-build/section-comparison.json) / [Linuxの命令・読出し値照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/finalf275-build/linux-text-instructions.json) / [照合スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/finalf275-build/compare-linux-instructions.py)

## 履歴: 4f5df63の配布ビルド

Windows GUI検証fixtureを調整した`4f5df638c64e63d05e01129f7aa13f573cca38cb`を公式build-vst3.pyで再生成した。4b版以降の製品ソースは同一で、全tracked sourceのhashは `405de7a77d3382a114097c4efccb756ab5fa1a0d14f5c1774f28e67536129d45`。

CPU10・1 job・Rust 1.99.1で、Linux 6.88秒、Windows 6.97秒。Compiling、ビルド前後のsource一致、dirty=false、ZIP全CRCと保存バイナリとのbytes一致を確認した。Linux ZIPは183ファイル・27,466,654 bytes、Windows ZIPは169ファイル・26,992,385 bytes。Windows PE Machineは0x8664。アーカイブ名・build-info・ホスト向けversionは完全なcommit IDで一致する。

| 現行配布物 | SHA256 |
|---|---|
| candidate-4f5.so | `c99742403c04fa0298ede2aae26d6a91af81dbde3b5f2a741246c36314a1d649` |
| candidate-4f5.dll | `0177fef91c0e304388ad188f24db92b9af948ac4b6786d67de111e54ab78f18c` |
| Linux ZIP | `7c9aaf2c60bb98ae368f07c2d531175fc86c591f2a4e105b23f3c5e3dd64e95f` |
| Windows ZIP | `caddecddad96017db4e14a3d7113a9d50e0a6dd4276fe0ca2e1a62e69590806a` |

4b版とのWindows .text差11 bytesは、version末尾12文字の即値領域だけだった。Linux .text差3173 bytesに対応する2970変更命令中、2966命令は同じ定数データへのRIP相対参照で、残る4命令はversionのロードと即値だった。44文字のversionを復元し、命令アドレス・命令数・DSPの演算と読出し値の同一性を確認した。

旧版は`candidate-f275`として保存し、[現行manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest.json)のcandidateを4f5版へ更新した。実測に使用する保存DLL/SOは配布ZIP内の実ファイルと全bytes一致する。

[build metadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4f5-build/metadata.json) / [Linuxログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4f5-build/linux.log) / [Windowsログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4f5-build/windows.log) / [製品ソース同一性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4f5-build/product-source-equality.json) / [section比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4f5-build/section-comparison.json) / [Linuxの命令・読出し値照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4f5-build/linux-text-instructions.json) / [照合スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4f5-build/compare-linux-instructions.py)

## 現行4aa7f97の配布ビルド

R61を採用した`4aa7f97eb39324644ef9dd13d0eba16ff00f8f51`を公式build-vst3.pyで再生成した。R61はVoiceの系列先頭を通常生成した後、両Envelopeが停止済みでFilter=Noneの無音区間をまとめて埋める処理であり、製品コードを11行追加する。この実装を含むバイナリを最終比較物とした。全tracked sourceのhashは `e73734ff8e49c12fd503fb16cce918bd4103d266d24c521a0869e20e60413b0b`。

CPU10・1 job・Rust 1.99.1で、Linux 7.06秒、Windows 7.18秒。Compiling、ビルド前後のsource一致、dirty=false、ZIPの全CRCと保存バイナリのbytes一致を確認した。Linux ZIPは183ファイル・27,466,631 bytes、Windows ZIPは169ファイル・26,992,462 bytes。アーカイブ名・build-info・ホスト向けversionは完全なcommit IDで一致する。

| 現行配布物 | SHA256 |
|---|---|
| candidate.so | `02a65a15b3342caa00cc6c0a9080c0d66541b5f632d7f22665473ec9bb5770fc` |
| candidate.dll | `761427c9bbec958b8bfdc9727c79117fd7a9021a9cb7fb22e4070e25ce6a405a` |
| Linux ZIP | `3d712766d49563b931ce4fcbe0dd0e3863321f7d7e3431ec70a6e8a81cc3bb51` |
| Windows ZIP | `20882292f104a92ad3b16f5ea33f47bcae2aa29b5d8d8352c03c454f7a406b1c` |

旧版は`candidate-4f5`として保存し、[現行manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-build-manifest.json)を4aa版へ更新した。以前の4f5までの機械コード同一性の記録は各履歴版に対応する。R61を含む4aa版の精度・性能は、この版の実ファイルで評価する。

[build metadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4aa-build/metadata.json) / [Linuxログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4aa-build/linux.log) / [Windowsログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4aa-build/windows.log) / [製品変更の記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4aa-build/product-change.json) / [4f5からのsrc差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final4aa-build/from-4f5-source.patch)

## 再現資料

[ビルドmetadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/metadata.json) / [Windows完全ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/windows.log) / [Linux完全ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/linux.log) / [Windows section・メタデータ比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/windows-section-comparison.json) / [Linux全体比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/linux-comparison.json)

公開ログでは個人・作業領域の絶対パスを`<repository>`・`<target>`・`<cargo-home>`・`<toolchain>`等へ正規化した。metadataは元ログと公開ログのSHA256を分けて持ち、ソースとバイナリのhashは実ファイルの値を保持する。

[独立ビルド脚本](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/build-independent-libraries.py)はソース・出力先・SDK等のパスを引数で指定し、Windows/Linuxの両targetを明示する。新しいtargetだけを受け付け、期待するcommitとビルド前後の全ソース一致を検査する。[Linux target未指定だった初回の脚本](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/build-independent-libraries-default-target.py)も履歴として保存した。

```sh
python build-independent-libraries.py \
  --source REPOSITORY --target NEW_TARGET --output LIBRARY_DIRECTORY \
  --logs LOG_DIRECTORY --commit 27ecc45e105abaab7497e26146ca5a6d0c68dce4 \
  --cross-tools CROSS_TOOLS --llvm-root LLVM_ROOT \
  --xwin-cache XWIN_CACHE --x11-root X11_ROOT --cpu 4
```

[旧baseline Windowsログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/old-baseline-windows.log) / [旧C6 Windowsログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/old-c6-windows.log) / [旧baseline Linuxログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/old-baseline-linux.log) / [旧C12 Linuxログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O38-build-artifact-provenance/final-baseline-build/old-c12-linux.log)
