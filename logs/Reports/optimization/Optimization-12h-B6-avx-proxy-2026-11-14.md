# B6：AVX2によるパラメーター差分maskの比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

134個の正規化値を比較して変更位置を作る処理を、AVX2の4要素同時比較で短縮できるか調べた。標準音声スイートとは別の単体実験であり、単位は音声サンプル当たりではなく1回の差分作成・グループ照会当たりのns。

## 比較方法

現行のSSE2 16要素packと、AVX2の4要素movemask・16要素pack・32要素packを比較した。32要素packでは符号付きpackで比較結果の−1/0を1 byteへ圧縮し、最後に順序を並べ替えて32 bitのmaskを得る。SSE2 fallbackを維持し、AVX2対応判定は標準ライブラリーのキャッシュを使用する。

CPU検出は測定前に実行した。各呼出し中のcachedbit参照、分岐、target_feature関数の非inline呼出し、vzeroupperは測定に含む。15個の連続パラメーター群への問い合わせも全方式で共通に実行した。

## 結果

全14条件・3案で有意な短縮を検出した。最良の32要素packは変更がある条件で約2.3〜2.4 ns、無変更条件で2.1 nsの短縮。ただし本体へ組み込んだ際のコード生成と固定スイート全41ケースの影響を確認するまでは採用判定を行わない。

![差分maskの単体比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B6-avx-proxy/parameter-avx-probe.svg)

| 変更位置 | SSE2 平均 ns | AVX4 差 ns | AVX16 差 ns | AVX32 差 ns |
| --- | ---: | ---: | ---: | ---: |
| unchanged | 12.597 | -0.202 | -1.322 | -2.103 |
| 8 | 13.929 | -0.370 | -1.943 | -2.389 |
| 13 | 13.935 | -0.370 | -1.900 | -2.319 |
| 19 | 13.932 | -0.375 | -1.915 | -2.387 |
| 21 | 14.040 | -0.484 | -2.056 | -2.433 |
| 33 | 13.938 | -0.370 | -1.973 | -2.334 |
| 37 | 13.941 | -0.365 | -1.972 | -2.335 |
| 52 | 13.931 | -0.367 | -1.962 | -2.362 |
| 66 | 13.938 | -0.368 | -1.461 | -2.389 |
| 76 | 13.932 | -0.371 | -1.951 | -2.359 |
| 93 | 13.953 | -0.405 | -1.974 | -2.349 |
| 109 | 13.932 | -0.390 | -1.920 | -2.331 |
| 133 | 13.932 | -0.374 | -1.947 | -2.392 |
| multi | 13.931 | -0.364 | -1.938 | -2.366 |

## 条件と妥当性

CPU 0へ固定、測定中は共通lockで重い処理を排除した。10ブロック、ブロック間5秒、各実行前に最低10 msのburn-in、1実行100万回。14条件×4方式をブロック内で無作為順に実行した（seed 2026111321）。対応のある両側t検定、42比較全体でHolm補正（5%）。外れ値は除外していない。

全134位置について、±0・NaN・無限大・負値を含む6種類の入力組のmaskを検証した。±0は同値、NaNは変更とする既存のf64 !=の挙動を維持する。全測定のチェックサムも全方式で一致した。

原データはparameter-avx-probe.json、再現ソースはparameter-avx-probe.rsとparameter-avx-probe.py。実行順・全測定値・対応差・t値・p値・信頼区間・source/binary SHA-256・絶対測定時刻をJSONに保存した。

## 再現資料

- [全ブロック・順序・統計量・コンパイラ情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B6-avx-proxy/measurements.json)。
- [parameter-avx-probe.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B6-avx-proxy/parameter-avx-probe.rs)。
- [parameter-avx-probe.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B6-avx-proxy/parameter-avx-probe.py)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B6-avx-proxy/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。

実行用Pythonから参照する `baseline/scripts/bench-standard.py` は固定main `d937f28`のものを用いる。
