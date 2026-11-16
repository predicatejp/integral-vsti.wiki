# E65-reverb-flat-storage：Reverbの8線を連続領域へ格納する比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

独立した8個のVecは未使用capacityと個別ptr/lenを保持し、Stateと読出しmetadataを増やしている。

## 変更と評価

各線の長さ・cursorを維持して1個のVecと9個の境界offsetへまとめる。確保サンプル数は不変、State−96B、kernel333→326命令、stack40Bで不変。

不採用。標準7ケース0改善1悪化、Sine+0.262ns（Holm=.00103）、autoReverb−0.390nsは差未検出。全fingerprint一致、4unitと4rate/200万frameの設定更新・reset・tail比較はbit一致だが、対象速度利益を確認できなかった。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`046821bbfcfa92e6508b1fcf2b55ea7d2dbbdebc`（source SHA-256 `bac49a84d67edae96b258ff3c4934344f3a3323d5c7b13025fbcb788a685ddac`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111365`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの8線を連続領域へ格納する比較の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E65-reverb-flat-storage/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 13.676±0.145 | 13.939±0.135 | +0.262±0.133 | [+0.168, +0.357] | 6.261 (9) | 0.001033 | 悪化 |
| reverb-pad | 244.010±1.943 | 246.137±4.434 | +2.128±3.283 | [-0.221, +4.476] | 2.049 (9) | 0.4243 | 差未検出 |
| chain-pad | 262.153±0.339 | 261.882±0.969 | -0.270±0.967 | [-0.962, +0.421] | -0.884 (9) | 1 | 差未検出 |
| chain-lead | 65.541±0.220 | 65.534±0.243 | -0.008±0.179 | [-0.136, +0.120] | -0.137 (9) | 1 | 差未検出 |
| auto-reverb-mix | 296.757±1.239 | 296.367±0.635 | -0.390±1.615 | [-1.546, +0.765] | -0.764 (9) | 1 | 差未検出 |
| auto-chorus-depth | 291.688±1.058 | 291.400±0.685 | -0.288±1.105 | [-1.079, +0.503] | -0.824 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 238.330±0.893 | 239.146±1.274 | +0.817±1.573 | [-0.309, +1.942] | 1.642 (9) | 0.6754 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E65-reverb-flat-storage/measurements.json)（42 KiB）。
10対応ブロック・5秒cooldown、seed2026111365。予約時のTail prefix誤記が未知prefixとして無視されたため、結果確認前に実際の7ケースを評価範囲として記録した。Tailの音声同値性は別の連続照合で検証した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E65-reverb-flat-storage/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E65-reverb-flat-storage/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
