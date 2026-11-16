# B9-shared-cutoff-misses：カットオフ倍率共有を非同時・別velocityの和音で比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

同時刻・同velocityの標準和音だけでは、共有cacheのmissが多い通常の演奏を評価できない。

## 変更と評価

音を17 msずつずらす和音と、Filter Sens=100%で各音のvelocityが異なる和音を別の5ケースにした。同じ共通ハーネスを両実装へ適用する。

全5ケースで悪化。strummed Reverb/Chorusは+2.34/+2.94 ns、別velocity Reverb/Chorus/Amountは+1.35/+1.92/+4.44 ns。全50音声ペアはbit一致。この条件でも共有cache案を採用する根拠は得られない。

## 測定条件

- 基準：`53b54d4f826abbe3dba6e46248ea28853102211c`（source SHA-256 `225175bef0c4a3e2c9c92ded6d770fa72736b4c93a9b212996d03f328a5ab02d`）。
- 候補：`dc7204b89845f6d791239cbbcc22c36be227bb13`（source SHA-256 `5ef5538b02f6db4f39d078d8da8ba8f9bea20027db740e7e70d178fed0da1a06`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111325`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![カットオフ倍率共有を非同時・別velocityの和音で比較の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B9-shared-cutoff-misses/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| strummed-reverb | 314.933±0.919 | 317.270±1.054 | +2.338±1.067 | [+1.575, +3.101] | 6.930 (9) | 0.0003312 | 悪化 |
| strummed-chorus | 316.635±0.667 | 319.571±0.893 | +2.936±1.334 | [+1.981, +3.890] | 6.958 (9) | 0.0003312 | 悪化 |
| velocity-reverb | 314.233±1.715 | 315.582±0.679 | +1.350±1.406 | [+0.344, +2.356] | 3.035 (9) | 0.01413 | 悪化 |
| velocity-chorus | 316.194±0.882 | 318.118±0.573 | +1.925±1.344 | [+0.963, +2.886] | 4.528 (9) | 0.002861 | 悪化 |
| velocity-cutoff-amount | 294.743±1.667 | 299.188±1.961 | +4.445±2.763 | [+2.468, +6.422] | 5.087 (9) | 0.00197 | 悪化 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B9-shared-cutoff-misses/measurements.json)（31 KiB）。
- 標準41ケースとは別familyの追加5ケースを使用した。strummedは各音を17 msずつ遅らせ、velocity群はCutoff Sens=100%と0.8/0.65/0.75/0.7の各音velocityを使用する。測定driverは標準と同一で、共通ハーネス・source・binaryのhashをJSONに記録した。 [追加5条件の共通ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B9-shared-cutoff-misses/standard.rs.txt)。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B9-shared-cutoff-misses/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B9-shared-cutoff-misses/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
