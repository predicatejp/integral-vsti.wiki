# O16：位相折返しの条件式

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：boolから浮動小数への変換を選択式に置き換える。

比較：`a01-avx2-fma` → `o16-phase-select`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：有意短縮0・悪化8。採用しない。

有意短縮 0、差未検出 33、有意悪化 8。
変更後の最大ケース平均：284.546 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o16-phase-select/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.306 ± 0.193 | 18.398 ± 0.254 | 0.093 ± 0.321 | 0.9124 | 9 | 1 | not_detected |
| saw-bass | 35.743 ± 0.277 | 35.853 ± 0.207 | 0.110 ± 0.348 | 0.9983 | 9 | 1 | not_detected |
| triangle-pluck | 52.089 ± 0.407 | 52.091 ± 0.230 | 0.002 ± 0.495 | 0.01074 | 9 | 1 | not_detected |
| square-lead | 27.814 ± 0.230 | 28.097 ± 0.235 | 0.283 ± 0.402 | 2.223 | 9 | 1 | not_detected |
| saw-chords | 149.517 ± 0.251 | 151.132 ± 1.422 | 1.615 ± 1.368 | 3.732 | 9 | 0.1498 | not_detected |
| slow-pad | 228.650 ± 0.639 | 231.414 ± 0.840 | 2.764 ± 1.141 | 7.659 | 9 | 0.001158 | slower |
| three-osc-keys | 139.371 ± 0.207 | 141.013 ± 1.693 | 1.643 ± 1.583 | 3.282 | 9 | 0.2848 | not_detected |
| phase-mod-bell | 141.551 ± 0.602 | 141.333 ± 0.379 | -0.219 ± 0.528 | -1.312 | 9 | 1 | not_detected |
| portamento-lead | 37.364 ± 1.101 | 37.212 ± 0.624 | -0.152 ± 0.890 | -0.5384 | 9 | 1 | not_detected |
| soft-bass | 43.550 ± 0.195 | 43.815 ± 0.110 | 0.265 ± 0.239 | 3.511 | 9 | 0.205 | not_detected |
| hard-lead | 30.062 ± 0.240 | 30.290 ± 0.416 | 0.228 ± 0.561 | 1.283 | 9 | 1 | not_detected |
| compressor-bass | 45.115 ± 0.195 | 44.927 ± 0.216 | -0.188 ± 0.301 | -1.971 | 9 | 1 | not_detected |
| compressor-chords | 160.773 ± 0.238 | 162.016 ± 0.316 | 1.243 ± 0.342 | 11.49 | 9 | 4.575e-05 | slower |
| delay-lead | 30.965 ± 0.193 | 31.567 ± 0.494 | 0.602 ± 0.608 | 3.13 | 9 | 0.3518 | not_detected |
| ping-pong-keys | 145.406 ± 0.656 | 145.240 ± 0.583 | -0.167 ± 0.787 | -0.6693 | 9 | 1 | not_detected |
| reverb-pad | 238.529 ± 0.600 | 240.972 ± 0.617 | 2.444 ± 0.921 | 8.387 | 9 | 0.0005754 | slower |
| chorus-pad | 234.719 ± 0.867 | 236.961 ± 0.274 | 2.241 ± 0.778 | 9.106 | 9 | 0.0003027 | slower |
| flanger-lead | 34.180 ± 0.551 | 34.366 ± 0.264 | 0.186 ± 0.571 | 1.029 | 9 | 1 | not_detected |
| phaser-keys | 163.464 ± 3.049 | 164.832 ± 4.508 | 1.368 ± 5.801 | 0.746 | 9 | 1 | not_detected |
| eq-keys | 156.029 ± 0.223 | 157.259 ± 0.429 | 1.229 ± 0.423 | 9.192 | 9 | 0.0002873 | slower |
| limiter-chords | 150.707 ± 4.217 | 151.461 ± 2.022 | 0.754 ± 2.658 | 0.897 | 9 | 1 | not_detected |
| chain-pad | 254.691 ± 0.964 | 257.006 ± 0.436 | 2.315 ± 1.062 | 6.896 | 9 | 0.002483 | slower |
| chain-lead | 63.742 ± 0.298 | 63.992 ± 0.198 | 0.249 ± 0.389 | 2.028 | 9 | 1 | not_detected |
| release-tail | 63.575 ± 0.394 | 63.489 ± 0.184 | -0.086 ± 0.408 | -0.6687 | 9 | 1 | not_detected |
| idle-pad | 3.407 ± 0.061 | 3.358 ± 0.131 | -0.049 ± 0.132 | -1.175 | 9 | 1 | not_detected |
| auto-cutoff | 184.738 ± 1.484 | 185.267 ± 0.203 | 0.529 ± 1.545 | 1.083 | 9 | 1 | not_detected |
| auto-resonance | 205.160 ± 0.497 | 206.090 ± 0.548 | 0.929 ± 0.607 | 4.844 | 9 | 0.03116 | slower |
| auto-cutoff-amount | 249.525 ± 1.642 | 249.479 ± 1.491 | -0.046 ± 2.441 | -0.05907 | 9 | 1 | not_detected |
| auto-drive | 222.862 ± 0.491 | 223.464 ± 0.868 | 0.602 ± 1.155 | 1.648 | 9 | 1 | not_detected |
| auto-mix | 217.224 ± 0.591 | 216.792 ± 0.265 | -0.432 ± 0.566 | -2.411 | 9 | 1 | not_detected |
| auto-pan | 209.954 ± 21.235 | 206.758 ± 6.755 | -3.196 ± 23.001 | -0.4394 | 9 | 1 | not_detected |
| auto-volume | 186.261 ± 0.281 | 189.471 ± 5.739 | 3.210 ± 5.802 | 1.749 | 9 | 1 | not_detected |
| auto-width | 196.870 ± 0.500 | 198.672 ± 1.242 | 1.802 ± 1.343 | 4.242 | 9 | 0.07154 | not_detected |
| auto-phase-mod | 152.261 ± 0.907 | 152.790 ± 1.844 | 0.529 ± 2.073 | 0.8071 | 9 | 1 | not_detected |
| auto-pitch-bend | 80.072 ± 1.131 | 79.475 ± 0.329 | -0.597 ± 1.219 | -1.549 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.724 ± 0.950 | 220.380 ± 6.012 | 2.656 ± 6.287 | 1.336 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.844 ± 0.420 | 71.887 ± 0.351 | 1.043 ± 0.460 | 7.171 | 9 | 0.001888 | slower |
| auto-reverb-mix | 283.117 ± 2.415 | 284.546 ± 2.397 | 1.428 ± 3.640 | 1.241 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.839 ± 2.189 | 279.831 ± 1.158 | 1.991 ± 2.710 | 2.324 | 9 | 1 | not_detected |
| auto-phaser-center | 206.291 ± 3.107 | 206.931 ± 0.647 | 0.640 ± 3.231 | 0.6261 | 9 | 1 | not_detected |
| auto-compressor-threshold | 222.827 ± 0.293 | 233.085 ± 26.437 | 10.257 ± 26.509 | 1.224 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o16-phase-select/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o16-phase-select/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
