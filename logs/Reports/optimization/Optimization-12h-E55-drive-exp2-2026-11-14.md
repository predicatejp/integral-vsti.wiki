# E55-drive-exp2：Distortion Gainをexp2で換算

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Gainの連続変更では10の累乗による振幅換算が毎sample発生する。

## 変更と評価

10^(dB/20)をexp2(dB×log2(10)/20)へ変更する1行案。追加Stateなし。

性能の採用保留。Linux8ケースではauto-drive−2.540ns（Holm p=.01550）、他7差未検出・悪化検出0。単体ADAA144条件と後段高Gain EQ＋Masterの12条件では、記録したf64/f32のabsolute RMSは全て1e−4以下であり、RMS精度条件を通過。f32 peak0.00024414は単発丸め差の診断値で、RMS不合格の根拠とはしない。Parameters17テスト合格。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`b3c41b057c4e51effd9b2da6d9fd64b4b7f16e9e`（source SHA-256 `fdae0963e5925a9c804d08975d344648840aa7aabcee0826c7e39f8f272f81a8`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111355`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Distortion Gainをexp2で換算の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E55-drive-exp2/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 13.570±0.121 | 13.770±0.205 | +0.200±0.260 | [+0.014, +0.387] | 2.436 (9) | 0.2633 | 差未検出 |
| soft-bass | 44.944±0.274 | 45.840±3.142 | +0.896±3.007 | [-1.255, +3.047] | 0.942 (9) | 1 | 差未検出 |
| hard-lead | 32.103±0.197 | 32.146±0.317 | +0.043±0.308 | [-0.177, +0.264] | 0.443 (9) | 1 | 差未検出 |
| chain-lead | 65.659±0.252 | 65.535±0.508 | -0.124±0.503 | [-0.484, +0.236] | -0.778 (9) | 1 | 差未検出 |
| auto-drive | 237.955±1.060 | 235.415±1.869 | -2.540±1.860 | [-3.870, -1.209] | -4.319 (9) | 0.0155 | 短縮 |
| auto-mix | 231.135±0.601 | 231.333±0.921 | +0.198±0.942 | [-0.476, +0.872] | 0.665 (9) | 1 | 差未検出 |
| auto-reverb-mix | 296.542±0.559 | 296.466±1.131 | -0.076±1.384 | [-1.065, +0.914] | -0.173 (9) | 1 | 差未検出 |
| auto-chorus-depth | 291.882±1.350 | 291.960±2.738 | +0.077±3.536 | [-2.453, +2.607] | 0.069 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E55-drive-exp2/measurements.json)（47 KiB）。
追加音声probeはSoft/Hard・9振幅（0〜1e5）・8信号/Gainパターンを比較。固定/連続Gain、近接入力、impulse、noise、mono/stereo切替を含む。ソースdistortion-gain-exp2-check.rs、結果effects-e55-drive-exp2-audio.csv。DSP全体の比較とは区別する。 後段EQ検証はeffects-e58-drive-exp-eq-audio.csv/.svgとeffects-e58-drive-exp-audio.metadata.jsonを参照。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E55-drive-exp2/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E55-drive-exp2/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
