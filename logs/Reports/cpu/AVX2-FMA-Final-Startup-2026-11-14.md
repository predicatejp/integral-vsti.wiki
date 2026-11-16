# 最終実装のCPU起動・ABI検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

[調査の索引](AVX2-FMA-2026-11-14)

固定実装 `4736ce6233de8d27d269f9c83d611aadffd61627` からstable/MSRV、Linux/Windowsの実ライブラリー4本を再ビルドし、52検査を全て通過した。ライブラリーと検証プログラムのSHA256を保存し、その実物を使って起動ゲートとVST3 ABIを確認した。

| OS | Toolchain | CPUモデル別ロード | 対応CPUのABI | 非対応CPUの拒否 | unwind |
| --- | --- | --- | --- | --- | --- |
| linux | stable | 13/13 | 成功 | 成功 | CFI |
| windows | stable | 6/6 | 成功 | 成功 | SEH・20位置unwind |
| linux | 1.95.0 | 13/13 | 成功 | 成功 | CFI |
| windows | 1.95.0 | 6/6 | 成功 | 成功 | SEH・20位置unwind |

対応CPUではf32/f64の既存ABI検査と、ホスト向け版 `dev-4736ce6233de8d27d269f9c83d611aadffd61627` との一致を確認した。非対応CPUでは工場取得がnull、ModuleEntry/InitDllが失敗となり、DSP作成へ進まない。LinuxはCore 2/Nehalem/Sandy BridgeとAVX2・FMA・XSAVE・AVX・SSE依存等を欠くモデル、WindowsはCore 2/Sandy BridgeとAVX2・FMA・XSAVEを欠くモデルで実際にロードした。Haswellモデルでは両OSで成功した。

Windowsは公開入口のPE unwind情報を検査し、CPU判定関数の20位置でRBXとstackの復元を確認した。Linuxは同関数のCFIを照合した。ロード試験はRustコードの入口だけでなく、各OSのローダーと実ライブラリーの初期化を通る。Windows DLLはWine 11で実行し、CPUモデル別ロードにはQEMU user-modeを使用した。

ビルドは固定checkoutの`.cargo/config.toml`のflagsを使用し、Windowsのクロスリンク用引数を加えた。外側のINTEGRAL_RELEASE_VERSION/INTEGRAL_COMMITを除去し、版はそのcheckoutのHEADから生成した。検証ログにはcommit、source hash、artifact hash、実コマンドを記録した。

[実装の識別情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-startup/identity.json)、[4ライブラリーのビルド情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-startup/libraries.json)、[52検査の結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-startup/checks.json)、[検証プログラムのhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-startup/probe-hashes.json)、[検証プログラムのコンパイル](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-startup/probe-build.json)、[再現driver](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-startup/final-startup.py.txt)。

[CPUゲートの設計と根拠](AVX2-FMA-cpu-startup-2026-11-14)、[パス表記の対応](AVX2-FMA-Reproduction-Paths-2026-11-14)、[初期候補3e802dcの検査記録](AVX2-FMA-Initial-Startup-2026-11-14)。
