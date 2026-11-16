# D01：Voice設定配送の展開範囲を縮める

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：エフェクトのみの変更時に不要なレジスタ退避を省く。

比較：`a01-avx2-fma` → `d01-voice-setter-outline`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：4短縮・37差未検出・悪化0。単独の小幅な短縮は比較資料として保持し、製品の設定配送にはD07/D08を採用する。

有意短縮 4、差未検出 37、有意悪化 0。
変更後の最大ケース平均：283.027 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d01-voice-setter-outline/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.363 ± 0.190 | 18.257 ± 0.137 | -0.106 ± 0.264 | -1.274 | 9 | 1 | not_detected |
| saw-bass | 36.950 ± 3.487 | 35.777 ± 0.210 | -1.173 ± 3.540 | -1.048 | 9 | 1 | not_detected |
| triangle-pluck | 51.919 ± 0.219 | 51.941 ± 0.311 | 0.021 ± 0.277 | 0.2435 | 9 | 1 | not_detected |
| square-lead | 27.799 ± 0.244 | 27.865 ± 0.270 | 0.066 ± 0.251 | 0.8267 | 9 | 1 | not_detected |
| saw-chords | 151.011 ± 4.457 | 150.092 ± 0.594 | -0.920 ± 4.128 | -0.7046 | 9 | 1 | not_detected |
| slow-pad | 235.175 ± 20.784 | 230.322 ± 2.642 | -4.854 ± 21.285 | -0.7211 | 9 | 1 | not_detected |
| three-osc-keys | 139.521 ± 0.407 | 139.539 ± 0.476 | 0.018 ± 0.789 | 0.07273 | 9 | 1 | not_detected |
| phase-mod-bell | 141.346 ± 0.305 | 141.519 ± 0.382 | 0.173 ± 0.617 | 0.8858 | 9 | 1 | not_detected |
| portamento-lead | 36.711 ± 0.197 | 36.717 ± 0.156 | 0.006 ± 0.240 | 0.08532 | 9 | 1 | not_detected |
| soft-bass | 43.571 ± 0.233 | 43.714 ± 0.303 | 0.143 ± 0.395 | 1.148 | 9 | 1 | not_detected |
| hard-lead | 29.761 ± 0.217 | 29.917 ± 0.243 | 0.156 ± 0.382 | 1.294 | 9 | 1 | not_detected |
| compressor-bass | 44.991 ± 0.369 | 44.984 ± 0.255 | -0.007 ± 0.546 | -0.04254 | 9 | 1 | not_detected |
| compressor-chords | 161.000 ± 0.354 | 161.468 ± 0.164 | 0.468 ± 0.388 | 3.813 | 9 | 0.1531 | not_detected |
| delay-lead | 31.062 ± 0.308 | 31.441 ± 0.860 | 0.379 ± 0.991 | 1.209 | 9 | 1 | not_detected |
| ping-pong-keys | 146.494 ± 3.430 | 145.361 ± 0.340 | -1.133 ± 3.556 | -1.008 | 9 | 1 | not_detected |
| reverb-pad | 238.526 ± 0.591 | 239.110 ± 0.454 | 0.583 ± 0.553 | 3.337 | 9 | 0.3133 | not_detected |
| chorus-pad | 236.211 ± 4.153 | 235.105 ± 0.174 | -1.106 ± 4.228 | -0.8274 | 9 | 1 | not_detected |
| flanger-lead | 33.949 ± 0.177 | 33.905 ± 0.189 | -0.044 ± 0.287 | -0.4858 | 9 | 1 | not_detected |
| phaser-keys | 162.317 ± 0.338 | 164.669 ± 5.150 | 2.352 ± 5.222 | 1.424 | 9 | 1 | not_detected |
| eq-keys | 156.102 ± 0.238 | 156.808 ± 0.792 | 0.706 ± 0.694 | 3.218 | 9 | 0.3685 | not_detected |
| limiter-chords | 149.741 ± 0.546 | 150.087 ± 0.700 | 0.345 ± 0.908 | 1.202 | 9 | 1 | not_detected |
| chain-pad | 254.890 ± 1.497 | 255.073 ± 0.416 | 0.182 ± 1.360 | 0.4233 | 9 | 1 | not_detected |
| chain-lead | 63.864 ± 0.248 | 63.789 ± 0.432 | -0.075 ± 0.411 | -0.5784 | 9 | 1 | not_detected |
| release-tail | 63.755 ± 0.366 | 63.667 ± 0.354 | -0.088 ± 0.384 | -0.727 | 9 | 1 | not_detected |
| idle-pad | 3.462 ± 0.110 | 3.430 ± 0.089 | -0.031 ± 0.160 | -0.6237 | 9 | 1 | not_detected |
| auto-cutoff | 184.208 ± 0.332 | 183.776 ± 1.478 | -0.432 ± 1.638 | -0.8341 | 9 | 1 | not_detected |
| auto-resonance | 205.160 ± 0.547 | 208.577 ± 14.864 | 3.417 ± 15.036 | 0.7186 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.556 ± 1.511 | 247.960 ± 1.975 | -1.596 ± 2.797 | -1.804 | 9 | 1 | not_detected |
| auto-drive | 223.382 ± 1.718 | 220.710 ± 0.717 | -2.672 ± 1.788 | -4.726 | 9 | 0.04105 | faster |
| auto-mix | 217.108 ± 0.424 | 213.818 ± 0.298 | -3.290 ± 0.522 | -19.94 | 9 | 3.82e-07 | faster |
| auto-pan | 203.252 ± 1.488 | 203.042 ± 1.807 | -0.210 ± 2.782 | -0.2388 | 9 | 1 | not_detected |
| auto-volume | 186.764 ± 1.049 | 185.891 ± 0.534 | -0.873 ± 1.065 | -2.594 | 9 | 0.987 | not_detected |
| auto-width | 196.792 ± 0.303 | 196.750 ± 1.022 | -0.042 ± 0.997 | -0.1348 | 9 | 1 | not_detected |
| auto-phase-mod | 152.357 ± 0.809 | 152.200 ± 1.754 | -0.157 ± 1.143 | -0.4357 | 9 | 1 | not_detected |
| auto-pitch-bend | 82.651 ± 7.005 | 79.300 ± 0.375 | -3.351 ± 7.071 | -1.499 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.371 ± 0.503 | 216.504 ± 0.627 | -0.867 ± 0.553 | -4.958 | 9 | 0.03052 | faster |
| auto-delay-feedback | 70.742 ± 0.384 | 70.303 ± 1.073 | -0.439 ± 0.931 | -1.49 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.607 ± 1.016 | 283.027 ± 5.346 | 0.420 ± 5.540 | 0.2397 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.752 ± 0.951 | 275.278 ± 0.372 | -2.475 ± 1.000 | -7.823 | 9 | 0.001058 | faster |
| auto-phaser-center | 206.005 ± 1.355 | 205.028 ± 2.136 | -0.977 ± 2.708 | -1.141 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.019 ± 0.288 | 222.486 ± 2.989 | -0.533 ± 2.891 | -0.5834 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d01-voice-setter-outline/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d01-voice-setter-outline/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
