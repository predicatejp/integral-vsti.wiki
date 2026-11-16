# R03：エンベロープの積和演算

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：AttackとDecayの線形式をFMAで評価し、算術命令の数を減らす。

比較：`a01-avx2-fma` → `r03-envelope-fma`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：0短縮・41差未検出・0悪化。追加の音声条件で−80dBFSを超えるため、誤差条件を緩めた場合の候補として記録する。

有意短縮 0、差未検出 41、有意悪化 0。
変更後の最大ケース平均：282.420 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r03-envelope-fma/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.328 ± 0.118 | 18.620 ± 0.194 | 0.292 ± 0.251 | 3.685 | 9 | 0.2066 | not_detected |
| saw-bass | 36.886 ± 3.459 | 35.678 ± 0.263 | -1.208 ± 3.583 | -1.066 | 9 | 1 | not_detected |
| triangle-pluck | 52.033 ± 0.355 | 52.026 ± 0.344 | -0.007 ± 0.511 | -0.04203 | 9 | 1 | not_detected |
| square-lead | 27.669 ± 0.200 | 27.521 ± 0.155 | -0.148 ± 0.245 | -1.918 | 9 | 1 | not_detected |
| saw-chords | 151.800 ± 4.242 | 150.871 ± 4.341 | -0.929 ± 6.658 | -0.441 | 9 | 1 | not_detected |
| slow-pad | 233.429 ± 15.374 | 228.184 ± 0.292 | -5.245 ± 15.395 | -1.077 | 9 | 1 | not_detected |
| three-osc-keys | 140.760 ± 4.399 | 139.578 ± 0.686 | -1.182 ± 4.683 | -0.7984 | 9 | 1 | not_detected |
| phase-mod-bell | 141.382 ± 0.296 | 141.739 ± 0.352 | 0.358 ± 0.468 | 2.415 | 9 | 1 | not_detected |
| portamento-lead | 36.710 ± 0.234 | 36.699 ± 0.295 | -0.011 ± 0.398 | -0.08394 | 9 | 1 | not_detected |
| soft-bass | 43.551 ± 0.181 | 43.477 ± 0.197 | -0.074 ± 0.251 | -0.9369 | 9 | 1 | not_detected |
| hard-lead | 29.980 ± 0.151 | 29.753 ± 0.233 | -0.228 ± 0.246 | -2.926 | 9 | 0.6747 | not_detected |
| compressor-bass | 45.088 ± 0.501 | 44.959 ± 0.246 | -0.129 ± 0.547 | -0.7466 | 9 | 1 | not_detected |
| compressor-chords | 160.821 ± 0.315 | 161.055 ± 0.396 | 0.234 ± 0.434 | 1.705 | 9 | 1 | not_detected |
| delay-lead | 31.170 ± 0.298 | 31.031 ± 0.652 | -0.139 ± 0.628 | -0.698 | 9 | 1 | not_detected |
| ping-pong-keys | 145.594 ± 0.531 | 145.939 ± 0.371 | 0.345 ± 0.474 | 2.302 | 9 | 1 | not_detected |
| reverb-pad | 239.387 ± 3.413 | 237.801 ± 0.446 | -1.586 ± 3.646 | -1.376 | 9 | 1 | not_detected |
| chorus-pad | 236.072 ± 4.088 | 234.009 ± 0.222 | -2.062 ± 4.052 | -1.609 | 9 | 1 | not_detected |
| flanger-lead | 33.985 ± 0.309 | 34.100 ± 0.583 | 0.114 ± 0.679 | 0.5325 | 9 | 1 | not_detected |
| phaser-keys | 162.736 ± 0.469 | 162.473 ± 0.325 | -0.262 ± 0.661 | -1.255 | 9 | 1 | not_detected |
| eq-keys | 157.372 ± 1.140 | 156.190 ± 0.361 | -1.181 ± 1.376 | -2.714 | 9 | 0.9296 | not_detected |
| limiter-chords | 149.497 ± 0.219 | 149.465 ± 0.250 | -0.032 ± 0.237 | -0.4295 | 9 | 1 | not_detected |
| chain-pad | 255.028 ± 1.500 | 253.872 ± 0.342 | -1.156 ± 1.618 | -2.26 | 9 | 1 | not_detected |
| chain-lead | 63.899 ± 0.854 | 63.388 ± 0.275 | -0.511 ± 0.829 | -1.949 | 9 | 1 | not_detected |
| release-tail | 63.736 ± 0.210 | 63.620 ± 0.405 | -0.116 ± 0.556 | -0.6613 | 9 | 1 | not_detected |
| idle-pad | 3.406 ± 0.109 | 3.460 ± 0.151 | 0.055 ± 0.164 | 1.052 | 9 | 1 | not_detected |
| auto-cutoff | 186.355 ± 5.973 | 186.282 ± 2.418 | -0.074 ± 6.546 | -0.03557 | 9 | 1 | not_detected |
| auto-resonance | 205.086 ± 0.470 | 204.685 ± 0.488 | -0.400 ± 0.670 | -1.888 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.142 ± 0.472 | 249.132 ± 0.301 | -0.010 ± 0.622 | -0.05271 | 9 | 1 | not_detected |
| auto-drive | 223.265 ± 1.427 | 222.568 ± 2.616 | -0.697 ± 3.076 | -0.7165 | 9 | 1 | not_detected |
| auto-mix | 217.829 ± 1.677 | 219.092 ± 5.471 | 1.263 ± 6.167 | 0.6476 | 9 | 1 | not_detected |
| auto-pan | 203.033 ± 0.460 | 203.216 ± 0.464 | 0.184 ± 0.757 | 0.7671 | 9 | 1 | not_detected |
| auto-volume | 187.338 ± 1.790 | 187.451 ± 1.521 | 0.113 ± 2.633 | 0.1352 | 9 | 1 | not_detected |
| auto-width | 197.523 ± 1.446 | 199.863 ± 6.549 | 2.340 ± 6.754 | 1.096 | 9 | 1 | not_detected |
| auto-phase-mod | 152.344 ± 0.856 | 152.687 ± 0.357 | 0.343 ± 1.064 | 1.019 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.439 ± 0.526 | 79.108 ± 0.548 | -0.332 ± 0.878 | -1.194 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.436 ± 0.571 | 222.584 ± 16.689 | 5.148 ± 16.647 | 0.9779 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.875 ± 0.862 | 70.744 ± 0.472 | -0.131 ± 0.923 | -0.4474 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.374 ± 0.453 | 282.420 ± 5.257 | 0.046 ± 5.470 | 0.02674 | 9 | 1 | not_detected |
| auto-chorus-depth | 279.983 ± 5.541 | 276.730 ± 1.421 | -3.252 ± 5.172 | -1.988 | 9 | 1 | not_detected |
| auto-phaser-center | 206.430 ± 2.031 | 205.744 ± 0.967 | -0.686 ± 2.420 | -0.896 | 9 | 1 | not_detected |
| auto-compressor-threshold | 224.675 ± 5.524 | 222.977 ± 0.543 | -1.699 ± 5.451 | -0.9854 | 9 | 1 | not_detected |

全ケースを事前に固定し、10ブロックを完走してから判定する。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r03-envelope-fma/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r03-envelope-fma/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
