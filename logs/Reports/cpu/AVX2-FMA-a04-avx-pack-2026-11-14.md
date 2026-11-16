# A04：16値をAVX2で圧縮する差分mask

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：比較結果を4laneからpack・並替えで16bitへまとめ、movemask回数を減らす。

比較：`a01-avx2-fma` → `a04-avx-pack`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：1短縮・40差未検出・悪化0。全項目maskの追加SIMD化による主要オートメーションの改善は小さく、この方式は採用しない。

有意短縮 1、差未検出 40、有意悪化 0。
変更後の最大ケース平均：281.333 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a04-avx-pack/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.421 ± 0.224 | 18.282 ± 0.173 | -0.139 ± 0.347 | -1.265 | 9 | 1 | not_detected |
| saw-bass | 35.680 ± 0.229 | 35.748 ± 0.239 | 0.068 ± 0.341 | 0.632 | 9 | 1 | not_detected |
| triangle-pluck | 52.238 ± 0.737 | 51.928 ± 0.209 | -0.310 ± 0.666 | -1.472 | 9 | 1 | not_detected |
| square-lead | 27.885 ± 0.266 | 27.898 ± 0.991 | 0.013 ± 1.062 | 0.03961 | 9 | 1 | not_detected |
| saw-chords | 149.450 ± 0.249 | 149.109 ± 0.486 | -0.341 ± 0.579 | -1.864 | 9 | 1 | not_detected |
| slow-pad | 228.645 ± 0.249 | 229.817 ± 3.628 | 1.172 ± 3.591 | 1.032 | 9 | 1 | not_detected |
| three-osc-keys | 139.575 ± 0.362 | 139.997 ± 0.848 | 0.422 ± 0.799 | 1.669 | 9 | 1 | not_detected |
| phase-mod-bell | 141.465 ± 0.445 | 141.228 ± 0.237 | -0.237 ± 0.595 | -1.258 | 9 | 1 | not_detected |
| portamento-lead | 36.853 ± 0.332 | 36.922 ± 0.176 | 0.068 ± 0.392 | 0.5506 | 9 | 1 | not_detected |
| soft-bass | 43.688 ± 0.236 | 43.836 ± 0.326 | 0.148 ± 0.464 | 1.009 | 9 | 1 | not_detected |
| hard-lead | 29.838 ± 0.166 | 30.000 ± 0.219 | 0.162 ± 0.250 | 2.049 | 9 | 1 | not_detected |
| compressor-bass | 44.824 ± 0.143 | 44.865 ± 0.250 | 0.042 ± 0.256 | 0.5146 | 9 | 1 | not_detected |
| compressor-chords | 160.749 ± 0.373 | 160.652 ± 0.916 | -0.097 ± 1.017 | -0.3016 | 9 | 1 | not_detected |
| delay-lead | 31.108 ± 0.265 | 31.120 ± 0.293 | 0.012 ± 0.401 | 0.0942 | 9 | 1 | not_detected |
| ping-pong-keys | 145.440 ± 0.370 | 145.592 ± 0.811 | 0.152 ± 0.966 | 0.4976 | 9 | 1 | not_detected |
| reverb-pad | 239.701 ± 4.813 | 238.026 ± 0.256 | -1.675 ± 4.840 | -1.094 | 9 | 1 | not_detected |
| chorus-pad | 234.541 ± 0.275 | 235.196 ± 1.863 | 0.655 ± 1.928 | 1.075 | 9 | 1 | not_detected |
| flanger-lead | 33.883 ± 0.169 | 34.154 ± 0.579 | 0.271 ± 0.633 | 1.356 | 9 | 1 | not_detected |
| phaser-keys | 163.079 ± 2.441 | 161.921 ± 0.428 | -1.159 ± 2.489 | -1.472 | 9 | 1 | not_detected |
| eq-keys | 156.455 ± 0.622 | 155.608 ± 0.300 | -0.848 ± 0.501 | -5.347 | 9 | 0.01904 | faster |
| limiter-chords | 150.480 ± 2.205 | 151.453 ± 4.771 | 0.973 ± 4.038 | 0.7619 | 9 | 1 | not_detected |
| chain-pad | 254.816 ± 0.571 | 254.655 ± 0.459 | -0.161 ± 0.748 | -0.6812 | 9 | 1 | not_detected |
| chain-lead | 63.742 ± 0.190 | 64.062 ± 0.809 | 0.320 ± 0.806 | 1.256 | 9 | 1 | not_detected |
| release-tail | 63.665 ± 0.417 | 63.484 ± 0.252 | -0.182 ± 0.344 | -1.669 | 9 | 1 | not_detected |
| idle-pad | 3.400 ± 0.114 | 3.398 ± 0.113 | -0.002 ± 0.099 | -0.05346 | 9 | 1 | not_detected |
| auto-cutoff | 184.493 ± 0.913 | 180.024 ± 4.708 | -4.469 ± 5.131 | -2.754 | 9 | 0.8483 | not_detected |
| auto-resonance | 205.296 ± 0.680 | 201.284 ± 5.410 | -4.012 ± 5.311 | -2.389 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.236 ± 1.186 | 247.054 ± 4.235 | -2.182 ± 3.875 | -1.781 | 9 | 1 | not_detected |
| auto-drive | 225.117 ± 5.127 | 222.735 ± 6.656 | -2.381 ± 7.483 | -1.006 | 9 | 1 | not_detected |
| auto-mix | 217.975 ± 1.623 | 212.457 ± 3.895 | -5.519 ± 4.450 | -3.922 | 9 | 0.14 | not_detected |
| auto-pan | 204.872 ± 3.859 | 201.250 ± 3.830 | -3.622 ± 5.318 | -2.154 | 9 | 1 | not_detected |
| auto-volume | 186.272 ± 0.307 | 184.458 ± 5.021 | -1.813 ± 4.959 | -1.156 | 9 | 1 | not_detected |
| auto-width | 199.371 ± 5.999 | 199.897 ± 13.336 | 0.526 ± 16.203 | 0.1027 | 9 | 1 | not_detected |
| auto-phase-mod | 152.770 ± 1.172 | 150.462 ± 4.003 | -2.307 ± 3.587 | -2.034 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.544 ± 0.575 | 80.035 ± 0.888 | 0.491 ± 1.231 | 1.262 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.643 ± 0.930 | 216.918 ± 2.901 | -0.725 ± 2.873 | -0.7979 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.111 ± 0.909 | 68.137 ± 4.611 | -2.974 ± 4.780 | -1.967 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.550 ± 0.619 | 281.333 ± 4.199 | -1.217 ± 4.374 | -0.8797 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.401 ± 0.910 | 275.632 ± 4.423 | -1.768 ± 4.569 | -1.224 | 9 | 1 | not_detected |
| auto-phaser-center | 206.619 ± 2.237 | 213.150 ± 40.871 | 6.531 ± 41.066 | 0.5029 | 9 | 1 | not_detected |
| auto-compressor-threshold | 222.898 ± 0.463 | 218.478 ± 4.889 | -4.420 ± 4.865 | -2.873 | 9 | 0.717 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a04-avx-pack/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a04-avx-pack/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
