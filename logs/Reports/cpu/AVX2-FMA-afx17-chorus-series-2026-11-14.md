# AFX17: Chorusの系列内呼出しを省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：定常区間のChorus本体をloopへ展開し、sampleごとの呼出しや係数の再loadを省く。

比較：`a01-avx2-fma` → `afx17-chorus-series`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：不採用。0短縮32差未検出9悪化。系列内の関数呼出しを省く変更は全体の短縮につながらなかった。

有意短縮 0、差未検出 32、有意悪化 9。
変更後の最大ケース平均：284.727 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx17-chorus-series/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.371 ± 0.150 | 18.449 ± 0.205 | 0.077 ± 0.302 | 0.808 | 9 | 1 | not_detected |
| saw-bass | 35.821 ± 0.295 | 35.662 ± 0.146 | -0.159 ± 0.344 | -1.463 | 9 | 1 | not_detected |
| triangle-pluck | 52.093 ± 0.311 | 54.157 ± 4.604 | 2.064 ± 4.465 | 1.462 | 9 | 1 | not_detected |
| square-lead | 27.814 ± 0.297 | 28.183 ± 0.245 | 0.369 ± 0.491 | 2.38 | 9 | 1 | not_detected |
| saw-chords | 151.034 ± 4.273 | 151.206 ± 0.290 | 0.172 ± 4.247 | 0.128 | 9 | 1 | not_detected |
| slow-pad | 229.485 ± 1.333 | 232.418 ± 1.148 | 2.933 ± 1.651 | 5.619 | 9 | 0.01142 | slower |
| three-osc-keys | 141.245 ± 4.325 | 151.284 ± 37.697 | 10.038 ± 38.440 | 0.8258 | 9 | 1 | not_detected |
| phase-mod-bell | 141.311 ± 0.169 | 141.592 ± 0.363 | 0.281 ± 0.362 | 2.455 | 9 | 1 | not_detected |
| portamento-lead | 37.319 ± 1.299 | 37.178 ± 0.181 | -0.141 ± 1.314 | -0.339 | 9 | 1 | not_detected |
| soft-bass | 43.696 ± 0.350 | 43.654 ± 0.198 | -0.041 ± 0.393 | -0.3306 | 9 | 1 | not_detected |
| hard-lead | 30.723 ± 2.467 | 30.392 ± 0.212 | -0.332 ± 2.532 | -0.4144 | 9 | 1 | not_detected |
| compressor-bass | 46.085 ± 3.501 | 44.885 ± 0.209 | -1.199 ± 3.521 | -1.077 | 9 | 1 | not_detected |
| compressor-chords | 161.013 ± 0.195 | 163.214 ± 0.884 | 2.201 ± 0.973 | 7.158 | 9 | 0.001968 | slower |
| delay-lead | 31.060 ± 0.363 | 31.454 ± 0.146 | 0.394 ± 0.309 | 4.036 | 9 | 0.08845 | not_detected |
| ping-pong-keys | 145.422 ± 0.297 | 145.672 ± 0.562 | 0.250 ± 0.532 | 1.487 | 9 | 1 | not_detected |
| reverb-pad | 238.355 ± 0.646 | 241.823 ± 0.349 | 3.468 ± 0.730 | 15.02 | 9 | 4.57e-06 | slower |
| chorus-pad | 234.646 ± 0.232 | 236.292 ± 0.272 | 1.646 ± 0.386 | 13.47 | 9 | 1.141e-05 | slower |
| flanger-lead | 34.168 ± 0.992 | 32.688 ± 0.179 | -1.480 ± 1.099 | -4.258 | 9 | 0.06566 | not_detected |
| phaser-keys | 163.995 ± 3.202 | 164.245 ± 0.468 | 0.250 ± 3.386 | 0.2334 | 9 | 1 | not_detected |
| eq-keys | 158.098 ± 4.382 | 159.144 ± 4.468 | 1.045 ± 6.654 | 0.4966 | 9 | 1 | not_detected |
| limiter-chords | 149.827 ± 0.611 | 151.477 ± 0.436 | 1.650 ± 0.631 | 8.272 | 9 | 0.0006431 | slower |
| chain-pad | 254.536 ± 0.341 | 257.652 ± 1.923 | 3.116 ± 2.128 | 4.63 | 9 | 0.04079 | slower |
| chain-lead | 63.887 ± 0.629 | 64.359 ± 0.244 | 0.472 ± 0.704 | 2.12 | 9 | 1 | not_detected |
| release-tail | 63.636 ± 0.253 | 63.927 ± 0.230 | 0.291 ± 0.413 | 2.225 | 9 | 1 | not_detected |
| idle-pad | 3.366 ± 0.150 | 3.338 ± 0.092 | -0.028 ± 0.125 | -0.7141 | 9 | 1 | not_detected |
| auto-cutoff | 184.904 ± 1.563 | 185.802 ± 0.784 | 0.898 ± 1.881 | 1.51 | 9 | 1 | not_detected |
| auto-resonance | 205.297 ± 0.602 | 206.302 ± 0.290 | 1.005 ± 0.738 | 4.309 | 9 | 0.0629 | not_detected |
| auto-cutoff-amount | 249.006 ± 1.057 | 249.996 ± 1.311 | 0.991 ± 1.709 | 1.834 | 9 | 1 | not_detected |
| auto-drive | 223.202 ± 1.082 | 223.152 ± 0.228 | -0.051 ± 1.166 | -0.1373 | 9 | 1 | not_detected |
| auto-mix | 217.085 ± 0.482 | 217.040 ± 0.381 | -0.045 ± 0.632 | -0.2257 | 9 | 1 | not_detected |
| auto-pan | 203.676 ± 1.604 | 204.384 ± 1.393 | 0.708 ± 2.072 | 1.081 | 9 | 1 | not_detected |
| auto-volume | 187.880 ± 3.225 | 187.688 ± 0.390 | -0.192 ± 3.236 | -0.1876 | 9 | 1 | not_detected |
| auto-width | 197.684 ± 2.878 | 198.226 ± 0.580 | 0.542 ± 3.067 | 0.559 | 9 | 1 | not_detected |
| auto-phase-mod | 152.643 ± 1.109 | 153.690 ± 2.290 | 1.047 ± 2.736 | 1.21 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.654 ± 0.558 | 79.851 ± 0.392 | 0.197 ± 0.758 | 0.8228 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.186 ± 0.365 | 218.137 ± 0.578 | 0.951 ± 0.609 | 4.938 | 9 | 0.02736 | slower |
| auto-delay-feedback | 70.748 ± 0.133 | 71.840 ± 0.292 | 1.092 ± 0.351 | 9.844 | 9 | 0.000159 | slower |
| auto-reverb-mix | 282.412 ± 0.401 | 284.727 ± 1.282 | 2.316 ± 1.140 | 6.421 | 9 | 0.0044 | slower |
| auto-chorus-depth | 278.867 ± 4.903 | 280.452 ± 3.384 | 1.585 ± 6.611 | 0.7579 | 9 | 1 | not_detected |
| auto-phaser-center | 206.183 ± 1.343 | 206.837 ± 0.373 | 0.654 ± 1.255 | 1.648 | 9 | 1 | not_detected |
| auto-compressor-threshold | 224.894 ± 5.343 | 225.927 ± 4.036 | 1.033 ± 6.997 | 0.4669 | 9 | 1 | not_detected |

本体+14/−3行、State/unsafe/依存追加0。108条件10,262,700frameでbaseline scalarとbit一致、4unit合格。区間長0/1/2/3/7/31/32/127/256、reset/Depth/Rate/Time/Mix変更/不正prepare後の状態を含む。単sample本体の演算順は同じ。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx17-chorus-series/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx17-chorus-series/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
