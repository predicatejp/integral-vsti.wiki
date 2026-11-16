# O14：単発振器の位相更新を直接行う

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：1要素に自動生成されるAVXマスク処理を除く。

比較：`a01-avx2-fma` → `o14-phase-single`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：単独5短縮・35差未検出・1悪化。Sine・固定PMの大きな短縮をC01へ統合し、固定mainとの比較で悪化0を確認して現C09へ採用した。

有意短縮 5、差未検出 35、有意悪化 1。
変更後の最大ケース平均：282.239 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o14-phase-single/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.322 ± 0.116 | 12.046 ± 0.236 | -6.276 ± 0.251 | -78.94 | 9 | 1.659e-12 | faster |
| saw-bass | 35.710 ± 0.184 | 35.688 ± 0.216 | -0.023 ± 0.305 | -0.2355 | 9 | 1 | not_detected |
| triangle-pluck | 51.964 ± 0.308 | 49.969 ± 0.218 | -1.995 ± 0.347 | -18.2 | 9 | 7.921e-07 | faster |
| square-lead | 27.702 ± 0.170 | 27.751 ± 0.255 | 0.049 ± 0.343 | 0.4472 | 9 | 1 | not_detected |
| saw-chords | 150.020 ± 1.836 | 148.924 ± 0.246 | -1.096 ± 1.841 | -1.883 | 9 | 1 | not_detected |
| slow-pad | 228.652 ± 0.204 | 228.749 ± 0.350 | 0.097 ± 0.403 | 0.7593 | 9 | 1 | not_detected |
| three-osc-keys | 139.654 ± 0.660 | 138.044 ± 0.286 | -1.610 ± 0.645 | -7.89 | 9 | 0.0008902 | faster |
| phase-mod-bell | 141.317 ± 0.306 | 69.003 ± 0.341 | -72.315 ± 0.382 | -597.9 | 9 | 2.138e-20 | faster |
| portamento-lead | 37.146 ± 0.659 | 36.690 ± 0.165 | -0.456 ± 0.688 | -2.096 | 9 | 1 | not_detected |
| soft-bass | 43.710 ± 0.316 | 43.299 ± 0.160 | -0.411 ± 0.373 | -3.481 | 9 | 0.2423 | not_detected |
| hard-lead | 29.855 ± 0.200 | 29.998 ± 0.320 | 0.143 ± 0.343 | 1.32 | 9 | 1 | not_detected |
| compressor-bass | 44.927 ± 0.208 | 44.761 ± 0.193 | -0.166 ± 0.261 | -2.014 | 9 | 1 | not_detected |
| compressor-chords | 161.490 ± 1.305 | 160.673 ± 0.417 | -0.817 ± 1.486 | -1.739 | 9 | 1 | not_detected |
| delay-lead | 30.943 ± 0.109 | 30.940 ± 0.195 | -0.003 ± 0.171 | -0.04814 | 9 | 1 | not_detected |
| ping-pong-keys | 145.606 ± 0.541 | 72.668 ± 0.285 | -72.938 ± 0.495 | -465.9 | 9 | 1.967e-19 | faster |
| reverb-pad | 238.634 ± 1.430 | 238.173 ± 0.408 | -0.461 ± 1.577 | -0.9243 | 9 | 1 | not_detected |
| chorus-pad | 235.251 ± 2.014 | 234.788 ± 1.907 | -0.463 ± 2.841 | -0.5156 | 9 | 1 | not_detected |
| flanger-lead | 34.046 ± 0.227 | 33.928 ± 0.271 | -0.119 ± 0.310 | -1.209 | 9 | 1 | not_detected |
| phaser-keys | 163.731 ± 3.290 | 162.013 ± 0.356 | -1.718 ± 3.353 | -1.62 | 9 | 1 | not_detected |
| eq-keys | 157.878 ± 4.228 | 155.720 ± 0.151 | -2.158 ± 4.220 | -1.617 | 9 | 1 | not_detected |
| limiter-chords | 149.843 ± 0.901 | 149.809 ± 1.383 | -0.035 ± 1.769 | -0.06186 | 9 | 1 | not_detected |
| chain-pad | 255.920 ± 2.569 | 254.708 ± 1.263 | -1.212 ± 2.306 | -1.662 | 9 | 1 | not_detected |
| chain-lead | 63.716 ± 0.205 | 63.827 ± 0.294 | 0.112 ± 0.342 | 1.031 | 9 | 1 | not_detected |
| release-tail | 63.676 ± 0.233 | 63.837 ± 0.689 | 0.161 ± 0.749 | 0.6812 | 9 | 1 | not_detected |
| idle-pad | 3.442 ± 0.125 | 3.366 ± 0.055 | -0.076 ± 0.118 | -2.044 | 9 | 1 | not_detected |
| auto-cutoff | 184.476 ± 0.565 | 186.166 ± 6.087 | 1.690 ± 6.042 | 0.8843 | 9 | 1 | not_detected |
| auto-resonance | 206.023 ± 1.936 | 204.562 ± 0.307 | -1.461 ± 1.844 | -2.506 | 9 | 1 | not_detected |
| auto-cutoff-amount | 248.864 ± 0.539 | 250.352 ± 0.277 | 1.488 ± 0.495 | 9.511 | 9 | 0.0002007 | slower |
| auto-drive | 223.090 ± 0.655 | 221.950 ± 0.843 | -1.139 ± 1.085 | -3.321 | 9 | 0.3037 | not_detected |
| auto-mix | 218.830 ± 5.084 | 215.920 ± 1.740 | -2.911 ± 5.388 | -1.708 | 9 | 1 | not_detected |
| auto-pan | 205.184 ± 6.545 | 202.429 ± 0.397 | -2.755 ± 6.506 | -1.339 | 9 | 1 | not_detected |
| auto-volume | 187.248 ± 1.483 | 187.082 ± 1.463 | -0.166 ± 2.326 | -0.2253 | 9 | 1 | not_detected |
| auto-width | 196.934 ± 0.516 | 196.886 ± 0.545 | -0.048 ± 0.673 | -0.2254 | 9 | 1 | not_detected |
| auto-phase-mod | 153.087 ± 1.304 | 151.855 ± 0.988 | -1.233 ± 1.753 | -2.224 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.607 ± 0.547 | 79.588 ± 0.356 | -0.019 ± 0.772 | -0.07914 | 9 | 1 | not_detected |
| auto-eq-frequency | 218.075 ± 1.739 | 218.786 ± 5.812 | 0.712 ± 6.525 | 0.3448 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.882 ± 0.377 | 70.935 ± 0.564 | 0.053 ± 0.450 | 0.3742 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.613 ± 0.923 | 282.239 ± 1.208 | -0.374 ± 1.622 | -0.7293 | 9 | 1 | not_detected |
| auto-chorus-depth | 276.982 ± 0.304 | 276.727 ± 0.449 | -0.255 ± 0.549 | -1.467 | 9 | 1 | not_detected |
| auto-phaser-center | 206.665 ± 2.875 | 205.645 ± 1.106 | -1.020 ± 2.403 | -1.342 | 9 | 1 | not_detected |
| auto-compressor-threshold | 224.117 ± 3.195 | 222.646 ± 0.670 | -1.471 ± 3.456 | -1.346 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o14-phase-single/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o14-phase-single/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
