# E59-delay-bounded-cast：Delay読出し位置の限定範囲キャスト

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

有限かつ2^22以下の遅延位置でも、毎sampleのfloat→u32変換に飽和処理が残る。

## 変更と評価

new/prepare/update_timeの不変条件を用いてto_int_unchecked::<i32>で変換。State追加なし、実装+4/−3行、境界テスト+9行。kernel207→196命令。

不採用。8ケース中1短縮0悪化、Pingpong−0.642ns（Holm p=.0403）。DelayLead−0.128ns、autoDelay−0.0027nsは差未検出。全fingerprint一致、Delay7テストと4rate/200万frame同値照合、実8MiBリングのMiri境界試験は合格したが、unsafe追加に見合う全体利益が小さい。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`f701ae0acf1c97a25d1e6cc71d9e7c4cf8c270a7`（source SHA-256 `6093aaaf3c72a15a8163fbe703a83a67b5c72b066eda4198a665432c78b4525c`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111359`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Delay読出し位置の限定範囲キャストの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E59-delay-bounded-cast/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 13.598±0.119 | 13.658±0.124 | +0.060±0.192 | [-0.078, +0.197] | 0.983 (9) | 1 | 差未検出 |
| delay-lead | 32.876±0.267 | 32.748±0.161 | -0.128±0.324 | [-0.360, +0.104] | -1.246 (9) | 1 | 差未検出 |
| ping-pong-keys | 86.346±0.541 | 85.704±0.297 | -0.642±0.551 | [-1.036, -0.248] | -3.685 (9) | 0.0403 | 短縮 |
| chain-pad | 262.711±3.213 | 261.493±0.339 | -1.218±3.360 | [-3.622, +1.185] | -1.147 (9) | 1 | 差未検出 |
| chain-lead | 65.868±0.350 | 65.796±0.706 | -0.072±0.615 | [-0.512, +0.368] | -0.370 (9) | 1 | 差未検出 |
| auto-delay-feedback | 77.312±0.487 | 77.309±0.502 | -0.003±0.776 | [-0.558, +0.553] | -0.011 (9) | 1 | 差未検出 |
| auto-reverb-mix | 296.159±0.745 | 296.545±1.094 | +0.386±1.394 | [-0.611, +1.383] | 0.876 (9) | 1 | 差未検出 |
| auto-chorus-depth | 292.232±2.619 | 291.198±0.398 | -1.034±2.580 | [-2.880, +0.811] | -1.268 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E59-delay-bounded-cast/measurements.json)（48 KiB）。
10対応ブロック・5秒cooldown。prepare失敗、無効tempo、変換端点1/1.5/11025/2^22、tempo fadeをMiriで確認（91.91秒）。通常Delay基準の安全なu32変換を維持する。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E59-delay-bounded-cast/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E59-delay-bounded-cast/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
