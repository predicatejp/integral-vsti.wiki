# 最終版のローカル検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

対象は[`4736ce6`](https://github.com/predicatejp/integral-vsti/tree/4736ce6233de8d27d269f9c83d611aadffd61627)。固定したcheckoutを使い、通常CIに対応するテスト・静的解析・依存関係監査・カバレッジと、今回の変更に必要な追加検証を実行した。

Rust stable 1.99.1とMSRV 1.95.0を使用。WindowsのMSVCバイナリーはWine 11で実行した。ビルドと検証は性能測定との共通lockで排他し、速度測定の実行区間と重ねない。

| 対象 | 検証 | 結果 |
| --- | --- | --- |
| linux | `fmt` | 合格 |
| linux | `clippy` | 合格 |
| linux | `test-stable-test` | 合格、180 tests |
| linux | `test-stable-release` | 合格、180 tests |
| linux | `test-1.95.0-test` | 合格、180 tests |
| linux | `test-1.95.0-release` | 合格、180 tests |
| linux | `doc` | 合格 |
| linux | `metadata` | 合格 |
| linux | `paired-statistics` | 合格 |
| linux | `benchmark-adapter` | 合格 |
| linux | `benchmark-rust-build` | 合格 |
| linux | `benchmark-rust-tests` | 合格、4 tests |
| linux | `component-benchmark-build` | 合格 |
| linux | `coverage` | 合格、180 tests |
| linux | `dependency-audit` | 合格 |
| windows | `clippy` | 合格 |
| windows | `test-stable` | 合格、180 tests |
| windows | `test-1.95.0` | 合格、180 tests |

行カバレッジは10,574/12,441（84.99%）、関数は667/794。カバレッジの値と、ホストとのABI・CPU起動境界の検証は区別する。

ベンチマークのAPI接続は、固定mainの値渡しAPIと最終版の参照APIを同じハーネスから実際にビルドし、41ケース名と3つの代表音声fingerprintが一致することを確認した。標準スイートのRust検査4件、対応測定・統計処理のPython検査8件も通過した。

全コマンド・終了コード・ログのhashは[Linux](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-quality/linux.json)、[Windows](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-quality/windows.json)に保存。計測用ソースと比較の条件は[調査索引](AVX2-FMA-2026-11-14)から参照できる。
