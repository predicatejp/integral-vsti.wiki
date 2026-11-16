# O03：ADAA原始関数補間のFMA化

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：ADAAのHorner式をFMAで短縮する。

比較：`a01-avx2-fma` → `o03-adaa-fma`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：3短縮・38差未検出。極小KneeのCompressor後段でRMS−77.50dBFSの反例があり採用しない。

有意短縮 3、差未検出 38、有意悪化 0。
変更後の最大ケース平均：281.740 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o03-adaa-fma/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.308 ± 0.213 | 18.257 ± 0.118 | -0.051 ± 0.225 | -0.7243 | 9 | 1 | not_detected |
| saw-bass | 35.812 ± 0.240 | 35.745 ± 0.201 | -0.067 ± 0.267 | -0.7929 | 9 | 1 | not_detected |
| triangle-pluck | 52.062 ± 0.250 | 52.439 ± 1.111 | 0.377 ± 1.224 | 0.9743 | 9 | 1 | not_detected |
| square-lead | 27.671 ± 0.173 | 27.596 ± 0.201 | -0.074 ± 0.191 | -1.228 | 9 | 1 | not_detected |
| saw-chords | 150.504 ± 2.222 | 150.151 ± 2.504 | -0.353 ± 3.657 | -0.3056 | 9 | 1 | not_detected |
| slow-pad | 229.793 ± 3.523 | 231.139 ± 5.111 | 1.346 ± 6.610 | 0.6439 | 9 | 1 | not_detected |
| three-osc-keys | 139.422 ± 0.253 | 139.334 ± 0.345 | -0.088 ± 0.476 | -0.5842 | 9 | 1 | not_detected |
| phase-mod-bell | 141.356 ± 0.311 | 135.351 ± 0.338 | -6.005 ± 0.430 | -44.19 | 9 | 3.19e-10 | faster |
| portamento-lead | 36.654 ± 0.299 | 36.781 ± 0.248 | 0.128 ± 0.331 | 1.217 | 9 | 1 | not_detected |
| soft-bass | 43.629 ± 0.312 | 43.490 ± 0.134 | -0.139 ± 0.203 | -2.167 | 9 | 1 | not_detected |
| hard-lead | 29.916 ± 0.219 | 29.857 ± 0.192 | -0.059 ± 0.232 | -0.8069 | 9 | 1 | not_detected |
| compressor-bass | 44.867 ± 0.170 | 45.049 ± 0.285 | 0.182 ± 0.234 | 2.452 | 9 | 1 | not_detected |
| compressor-chords | 160.734 ± 0.237 | 160.561 ± 0.319 | -0.174 ± 0.303 | -1.814 | 9 | 1 | not_detected |
| delay-lead | 30.986 ± 0.209 | 31.125 ± 0.320 | 0.139 ± 0.263 | 1.669 | 9 | 1 | not_detected |
| ping-pong-keys | 145.283 ± 0.578 | 139.288 ± 0.314 | -5.996 ± 0.448 | -42.3 | 9 | 4.6e-10 | faster |
| reverb-pad | 238.138 ± 0.280 | 238.905 ± 2.246 | 0.767 ± 2.070 | 1.171 | 9 | 1 | not_detected |
| chorus-pad | 234.312 ± 0.172 | 234.361 ± 0.232 | 0.049 ± 0.282 | 0.5495 | 9 | 1 | not_detected |
| flanger-lead | 33.911 ± 0.218 | 33.889 ± 0.221 | -0.022 ± 0.329 | -0.2115 | 9 | 1 | not_detected |
| phaser-keys | 162.424 ± 0.759 | 162.045 ± 0.187 | -0.379 ± 0.798 | -1.504 | 9 | 1 | not_detected |
| eq-keys | 156.274 ± 0.307 | 157.512 ± 4.106 | 1.238 ± 4.179 | 0.9364 | 9 | 1 | not_detected |
| limiter-chords | 149.525 ± 0.520 | 149.176 ± 0.237 | -0.350 ± 0.643 | -1.721 | 9 | 1 | not_detected |
| chain-pad | 255.748 ± 3.625 | 254.401 ± 0.534 | -1.347 ± 3.306 | -1.288 | 9 | 1 | not_detected |
| chain-lead | 63.671 ± 0.357 | 63.556 ± 0.241 | -0.115 ± 0.384 | -0.9463 | 9 | 1 | not_detected |
| release-tail | 63.524 ± 0.368 | 63.472 ± 0.220 | -0.052 ± 0.361 | -0.4599 | 9 | 1 | not_detected |
| idle-pad | 3.271 ± 0.110 | 3.274 ± 0.065 | 0.004 ± 0.152 | 0.074 | 9 | 1 | not_detected |
| auto-cutoff | 185.283 ± 2.449 | 184.671 ± 1.235 | -0.613 ± 2.994 | -0.647 | 9 | 1 | not_detected |
| auto-resonance | 205.996 ± 2.827 | 206.048 ± 2.824 | 0.052 ± 0.816 | 0.2025 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.903 ± 1.641 | 248.946 ± 0.343 | -0.956 ± 1.758 | -1.721 | 9 | 1 | not_detected |
| auto-drive | 223.787 ± 1.869 | 222.861 ± 1.140 | -0.925 ± 1.264 | -2.314 | 9 | 1 | not_detected |
| auto-mix | 217.578 ± 1.163 | 219.109 ± 5.662 | 1.531 ± 5.976 | 0.8102 | 9 | 1 | not_detected |
| auto-pan | 202.914 ± 0.448 | 205.248 ± 5.388 | 2.334 ± 5.553 | 1.329 | 9 | 1 | not_detected |
| auto-volume | 187.015 ± 1.286 | 187.097 ± 1.893 | 0.082 ± 2.698 | 0.0958 | 9 | 1 | not_detected |
| auto-width | 198.952 ± 6.075 | 198.439 ± 3.474 | -0.513 ± 7.478 | -0.2171 | 9 | 1 | not_detected |
| auto-phase-mod | 153.080 ± 1.937 | 146.115 ± 1.079 | -6.966 ± 2.194 | -10.04 | 9 | 0.0001348 | faster |
| auto-pitch-bend | 79.607 ± 0.549 | 79.380 ± 0.362 | -0.227 ± 0.700 | -1.027 | 9 | 1 | not_detected |
| auto-eq-frequency | 218.239 ± 1.948 | 218.182 ± 2.043 | -0.057 ± 3.223 | -0.0556 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.367 ± 1.201 | 70.758 ± 0.495 | -0.609 ± 1.283 | -1.502 | 9 | 1 | not_detected |
| auto-reverb-mix | 284.026 ± 5.045 | 281.740 ± 0.842 | -2.286 ± 5.197 | -1.391 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.350 ± 0.917 | 276.727 ± 0.577 | -0.623 ± 1.086 | -1.814 | 9 | 1 | not_detected |
| auto-phaser-center | 206.652 ± 2.659 | 206.109 ± 1.244 | -0.543 ± 3.032 | -0.566 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.109 ± 0.592 | 222.932 ± 0.450 | -0.178 ± 0.740 | -0.7588 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o03-adaa-fma/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o03-adaa-fma/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
