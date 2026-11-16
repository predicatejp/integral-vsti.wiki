# E69-effects-off-outer-guard：Offスロットの系列呼出しを外側で省く比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Offスロットでも系列メソッドを呼ぶ経路を、呼出し前の条件判定で省けるか確認する。

## 変更と評価

Effects::process_samplesのslotループへOff判定2行を追加。State・演算・履歴は同じ。単体CGU1プローブは既に子処理を展開し、1468→1473命令、stack1464→1448B。

棄却。12ケースで短縮0・悪化5。ReverbPad+2.929ns、ChorusPad+3.022ns、ChainPad+2.872ns、autoReverb+2.628ns、autoChorus+2.674ns。全120組のfingerprint一致、Effectsの10unit成功。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`34d543faa58f14776e22b31268e86be3ab79e433`（source SHA-256 `4a09f52a3260c1d019ce79a3ee85dc938ed1d5967acdf1e0ed575162d1b37090`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111369`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Offスロットの系列呼出しを外側で省く比較の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E69-effects-off-outer-guard/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 13.707±0.147 | 13.709±0.104 | +0.002±0.155 | [-0.109, +0.113] | 0.039 (9) | 1 | 差未検出 |
| saw-chords | 155.542±2.251 | 155.949±0.401 | +0.407±2.237 | [-1.193, +2.008] | 0.576 (9) | 1 | 差未検出 |
| compressor-bass | 45.940±0.273 | 47.738±5.542 | +1.798±5.531 | [-2.159, +5.754] | 1.028 (9) | 1 | 差未検出 |
| delay-lead | 33.076±0.319 | 33.171±0.180 | +0.094±0.412 | [-0.200, +0.389] | 0.725 (9) | 1 | 差未検出 |
| reverb-pad | 243.617±0.306 | 246.545±0.473 | +2.929±0.433 | [+2.619, +3.238] | 21.410 (9) | 4.975e-08 | 悪化 |
| chorus-pad | 239.701±0.208 | 242.723±0.251 | +3.022±0.300 | [+2.807, +3.236] | 31.848 (9) | 1.748e-09 | 悪化 |
| chain-pad | 262.087±0.423 | 264.960±0.328 | +2.872±0.330 | [+2.636, +3.108] | 27.530 (9) | 5.876e-09 | 悪化 |
| chain-lead | 65.698±0.208 | 65.996±0.392 | +0.298±0.476 | [-0.043, +0.638] | 1.978 (9) | 0.5548 | 差未検出 |
| idle-pad | 4.510±0.062 | 4.530±0.100 | +0.021±0.108 | [-0.056, +0.098] | 0.611 (9) | 1 | 差未検出 |
| auto-reverb-mix | 296.664±0.962 | 299.292±0.575 | +2.628±0.993 | [+1.918, +3.339] | 8.368 (9) | 0.0001235 | 悪化 |
| auto-chorus-depth | 291.339±0.266 | 294.013±0.469 | +2.674±0.471 | [+2.337, +3.011] | 17.959 (9) | 2.107e-07 | 悪化 |
| auto-compressor-threshold | 239.593±2.534 | 239.743±0.209 | +0.150±2.475 | [-1.621, +1.920] | 0.191 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E69-effects-off-outer-guard/measurements.json)（70 KiB）。
標準系列12ケースを事前固定。単体assemblyはCGU1、標準性能測定は既定CGU16。呼出し数の削減を前提とせず実測で判断した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E69-effects-off-outer-guard/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E69-effects-off-outer-guard/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
