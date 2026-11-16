# O22：波形Tableの読出し情報を選択時に保持

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：Tableを介するoffset/lengthの依存ロードを減らす。

比較：`c01-oscillator` → `o22-table-address`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：1短縮・39差未検出・1悪化。保持領域の増加に見合う効果がなく、採用しない。

有意短縮 1、差未検出 39、有意悪化 1。
変更後の最大ケース平均：266.882 ns／ステレオサンプル。200 ns以下は30/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o22-table-address/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 11.238 ± 0.158 | 11.924 ± 0.202 | 0.686 ± 0.285 | 7.607 | 9 | 0.001354 | slower |
| saw-bass | 35.794 ± 3.267 | 34.328 ± 0.229 | -1.467 ± 3.349 | -1.385 | 9 | 1 | not_detected |
| triangle-pluck | 48.608 ± 0.228 | 48.385 ± 0.288 | -0.224 ± 0.413 | -1.711 | 9 | 1 | not_detected |
| square-lead | 26.768 ± 0.180 | 26.747 ± 0.285 | -0.021 ± 0.391 | -0.1678 | 9 | 1 | not_detected |
| saw-chords | 140.104 ± 1.576 | 139.402 ± 0.347 | -0.703 ± 1.576 | -1.41 | 9 | 1 | not_detected |
| slow-pad | 210.823 ± 0.301 | 210.009 ± 0.842 | -0.814 ± 0.933 | -2.759 | 9 | 0.7531 | not_detected |
| three-osc-keys | 127.316 ± 0.472 | 125.017 ± 1.150 | -2.299 ± 1.333 | -5.452 | 9 | 0.01618 | faster |
| phase-mod-bell | 68.807 ± 0.247 | 68.980 ± 0.383 | 0.172 ± 0.461 | 1.181 | 9 | 1 | not_detected |
| portamento-lead | 34.876 ± 0.201 | 35.026 ± 0.568 | 0.149 ± 0.558 | 0.8473 | 9 | 1 | not_detected |
| soft-bass | 42.466 ± 0.186 | 42.337 ± 0.274 | -0.130 ± 0.378 | -1.083 | 9 | 1 | not_detected |
| hard-lead | 28.848 ± 0.219 | 28.712 ± 0.180 | -0.137 ± 0.222 | -1.946 | 9 | 1 | not_detected |
| compressor-bass | 44.221 ± 1.325 | 44.441 ± 2.121 | 0.220 ± 2.703 | 0.2571 | 9 | 1 | not_detected |
| compressor-chords | 151.018 ± 0.293 | 150.749 ± 0.250 | -0.270 ± 0.409 | -2.084 | 9 | 1 | not_detected |
| delay-lead | 29.882 ± 0.224 | 30.000 ± 0.295 | 0.118 ± 0.409 | 0.9128 | 9 | 1 | not_detected |
| ping-pong-keys | 72.645 ± 0.410 | 72.935 ± 0.607 | 0.290 ± 0.754 | 1.216 | 9 | 1 | not_detected |
| reverb-pad | 221.711 ± 3.874 | 219.209 ± 0.239 | -2.501 ± 4.022 | -1.966 | 9 | 1 | not_detected |
| chorus-pad | 217.225 ± 1.169 | 215.497 ± 0.365 | -1.728 ± 1.270 | -4.302 | 9 | 0.07343 | not_detected |
| flanger-lead | 32.861 ± 0.209 | 32.922 ± 0.306 | 0.061 ± 0.448 | 0.4343 | 9 | 1 | not_detected |
| phaser-keys | 152.405 ± 0.280 | 151.955 ± 0.267 | -0.450 ± 0.425 | -3.35 | 9 | 0.2984 | not_detected |
| eq-keys | 146.162 ± 0.314 | 146.068 ± 0.595 | -0.094 ± 0.621 | -0.4792 | 9 | 1 | not_detected |
| limiter-chords | 141.280 ± 5.772 | 139.334 ± 0.353 | -1.947 ± 5.962 | -1.033 | 9 | 1 | not_detected |
| chain-pad | 237.122 ± 0.749 | 236.052 ± 1.082 | -1.069 ± 0.753 | -4.494 | 9 | 0.05858 | not_detected |
| chain-lead | 62.743 ± 0.166 | 62.635 ± 0.263 | -0.109 ± 0.332 | -1.033 | 9 | 1 | not_detected |
| release-tail | 61.817 ± 0.445 | 61.798 ± 0.205 | -0.019 ± 0.398 | -0.1518 | 9 | 1 | not_detected |
| idle-pad | 3.477 ± 0.147 | 3.406 ± 0.078 | -0.071 ± 0.160 | -1.403 | 9 | 1 | not_detected |
| auto-cutoff | 174.544 ± 1.759 | 173.731 ± 0.596 | -0.813 ± 1.924 | -1.336 | 9 | 1 | not_detected |
| auto-resonance | 194.335 ± 0.614 | 193.789 ± 0.459 | -0.546 ± 0.861 | -2.005 | 9 | 1 | not_detected |
| auto-cutoff-amount | 236.954 ± 0.691 | 238.176 ± 2.002 | 1.221 ± 1.990 | 1.94 | 9 | 1 | not_detected |
| auto-drive | 212.658 ± 4.596 | 216.678 ± 18.798 | 4.020 ± 19.947 | 0.6373 | 9 | 1 | not_detected |
| auto-mix | 205.087 ± 1.887 | 204.120 ± 1.378 | -0.967 ± 2.605 | -1.174 | 9 | 1 | not_detected |
| auto-pan | 193.309 ± 2.069 | 192.965 ± 1.931 | -0.344 ± 2.825 | -0.3847 | 9 | 1 | not_detected |
| auto-volume | 177.216 ± 1.635 | 176.416 ± 0.813 | -0.800 ± 1.471 | -1.72 | 9 | 1 | not_detected |
| auto-width | 186.853 ± 1.180 | 186.031 ± 0.727 | -0.822 ± 0.593 | -4.384 | 9 | 0.06689 | not_detected |
| auto-phase-mod | 148.594 ± 1.214 | 148.982 ± 0.616 | 0.388 ± 1.394 | 0.8801 | 9 | 1 | not_detected |
| auto-pitch-bend | 78.487 ± 3.160 | 77.004 ± 0.550 | -1.483 ± 3.151 | -1.488 | 9 | 1 | not_detected |
| auto-eq-frequency | 209.352 ± 2.177 | 209.797 ± 1.596 | 0.446 ± 3.228 | 0.4365 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.080 ± 0.537 | 70.865 ± 0.914 | 0.786 ± 1.179 | 2.108 | 9 | 1 | not_detected |
| auto-reverb-mix | 263.688 ± 0.635 | 266.882 ± 2.295 | 3.194 ± 2.517 | 4.013 | 9 | 0.1097 | not_detected |
| auto-chorus-depth | 260.668 ± 5.060 | 260.235 ± 1.295 | -0.432 ± 5.032 | -0.2718 | 9 | 1 | not_detected |
| auto-phaser-center | 196.130 ± 1.214 | 195.736 ± 0.902 | -0.393 ± 1.637 | -0.7595 | 9 | 1 | not_detected |
| auto-compressor-threshold | 213.165 ± 0.546 | 213.743 ± 3.465 | 0.578 ± 3.484 | 0.5251 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o22-table-address/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o22-table-address/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
