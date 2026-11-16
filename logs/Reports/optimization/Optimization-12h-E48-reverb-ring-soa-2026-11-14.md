# E48-reverb-ring-soa：共通Reverbリングの各線を連続区間へ配置する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

8値を1frameへまとめるAoSリングは各遅延線のreadが64B strideとなる。線ごとの連続区間なら8B strideを維持できる。

## 変更と評価

1つのVec<f64>を8個の等長区間へ分け、共通write/validを使う。state560→280Bと容量はAoSと同じ。process_sampleは元333→294命令だが、AoS266より増え、SSE2化を失い、bounds分岐・spillも増えた。

採用しない。8ケース中4悪化1改善、autoReverbは+10.092 ns、ReverbPad+0.646 ns、Chain+0.674 ns、Tail+0.569 nsと悪化した。全fingerprint一致、Reverb4テストと20百万frameの状態更新・tail比較はbit一致、prepareの容量・受付境界も維持したが、同じメモリ増加を伴うAoS案より改善の根拠が弱い。

## 測定条件

- 基準：`31082c9625f5615e0d9da111cf6feb070d6469d5`（source SHA-256 `544da57f0149ecaa120c7102db838ae8b4920cb99f831d16ceb4c4a6fdc71d8b`）。
- 候補：`3b8c57ef4a4afb20a8913be16d213ddd98e31501`（source SHA-256 `4fc17ef4172eceb8c61fb879cb744fbf4986c0ded4de847a80388f7f74fac487`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111348`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![共通Reverbリングの各線を連続区間へ配置するの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E48-reverb-ring-soa/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 14.728±0.189 | 14.879±0.193 | +0.151±0.244 | [-0.023, +0.326] | 1.965 (9) | 0.2431 | 差未検出 |
| saw-chords | 156.410±0.372 | 156.578±0.521 | +0.168±0.481 | [-0.176, +0.512] | 1.104 (9) | 0.5966 | 差未検出 |
| reverb-pad | 245.352±0.314 | 245.998±0.241 | +0.646±0.339 | [+0.403, +0.888] | 6.021 (9) | 0.000987 | 悪化 |
| chain-pad | 263.608±0.374 | 264.282±0.224 | +0.674±0.263 | [+0.486, +0.862] | 8.111 (9) | 0.0001311 | 悪化 |
| release-tail | 66.762±0.343 | 67.331±0.263 | +0.569±0.220 | [+0.411, +0.727] | 8.168 (9) | 0.0001311 | 悪化 |
| auto-reverb-mix | 297.342±0.660 | 307.434±1.076 | +10.092±1.422 | [+9.075, +11.109] | 22.444 (9) | 2.621e-08 | 悪化 |
| auto-chorus-depth | 300.200±1.583 | 297.560±1.282 | -2.639±2.359 | [-4.327, -0.952] | -3.538 (9) | 0.02532 | 短縮 |
| auto-compressor-threshold | 239.695±0.882 | 239.462±1.519 | -0.234±1.787 | [-1.512, +1.045] | -0.413 (9) | 0.6891 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E48-reverb-ring-soa/measurements.json)（48 KiB）。
- メモリ容量はAoS試作と同じ。48kHzで324192→524288B/slot、上限付近で10848248→16777216B/slot。
- 追加音声比較は4rate/200万frameと、受付境界10条件×Size3種類×60万frameの18百万frame。絶対差0。
- 非標準レートでは2冪容量の境界直後にメモリ増加率が大きくなる。約50.1935kHzで従来約339KBに対し1MiB、約803.096kHzで従来5424152Bに対し16MiBとなり、最大側では約3.09倍になる（確保式による算出）。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E48-reverb-ring-soa/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E48-reverb-ring-soa/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
