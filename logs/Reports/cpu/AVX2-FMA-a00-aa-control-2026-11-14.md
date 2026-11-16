# A00：同じバイナリ同士の対照測定

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：測定系だけで系統的な前後差が生じていないか確認する。

比較：`a01-avx2-fma` → `a01-avx2-fma`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：41ケースすべて差未検出。全ブロックを保存し、個別候補の対応比較を継続する。

有意短縮 0、差未検出 41、有意悪化 0。
変更後の最大ケース平均：282.782 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a00-aa-control/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.376 ± 0.152 | 18.372 ± 0.223 | -0.004 ± 0.287 | -0.04336 | 9 | 1 | not_detected |
| saw-bass | 35.811 ± 0.306 | 35.629 ± 0.125 | -0.182 ± 0.304 | -1.9 | 9 | 1 | not_detected |
| triangle-pluck | 51.951 ± 0.340 | 52.254 ± 0.614 | 0.303 ± 0.782 | 1.225 | 9 | 1 | not_detected |
| square-lead | 27.812 ± 0.275 | 27.749 ± 0.164 | -0.063 ± 0.386 | -0.5175 | 9 | 1 | not_detected |
| saw-chords | 149.659 ± 0.732 | 149.587 ± 0.500 | -0.072 ± 0.761 | -0.298 | 9 | 1 | not_detected |
| slow-pad | 228.547 ± 0.402 | 228.880 ± 0.832 | 0.333 ± 0.896 | 1.175 | 9 | 1 | not_detected |
| three-osc-keys | 139.379 ± 0.244 | 139.572 ± 0.410 | 0.193 ± 0.533 | 1.145 | 9 | 1 | not_detected |
| phase-mod-bell | 141.875 ± 1.254 | 141.542 ± 0.384 | -0.333 ± 0.974 | -1.083 | 9 | 1 | not_detected |
| portamento-lead | 36.914 ± 0.573 | 37.096 ± 0.843 | 0.182 ± 1.115 | 0.5173 | 9 | 1 | not_detected |
| soft-bass | 43.592 ± 0.194 | 43.583 ± 0.155 | -0.009 ± 0.270 | -0.1092 | 9 | 1 | not_detected |
| hard-lead | 30.025 ± 0.350 | 29.912 ± 0.231 | -0.113 ± 0.234 | -1.534 | 9 | 1 | not_detected |
| compressor-bass | 45.032 ± 0.274 | 44.950 ± 0.235 | -0.082 ± 0.199 | -1.301 | 9 | 1 | not_detected |
| compressor-chords | 161.204 ± 0.725 | 160.998 ± 1.008 | -0.206 ± 1.381 | -0.4723 | 9 | 1 | not_detected |
| delay-lead | 31.309 ± 0.756 | 31.088 ± 0.368 | -0.222 ± 0.949 | -0.7389 | 9 | 1 | not_detected |
| ping-pong-keys | 146.634 ± 3.537 | 145.464 ± 0.438 | -1.169 ± 3.724 | -0.9931 | 9 | 1 | not_detected |
| reverb-pad | 238.217 ± 0.353 | 239.354 ± 3.567 | 1.138 ± 3.591 | 1.002 | 9 | 1 | not_detected |
| chorus-pad | 234.849 ± 0.997 | 234.399 ± 0.214 | -0.451 ± 0.983 | -1.449 | 9 | 1 | not_detected |
| flanger-lead | 33.910 ± 0.250 | 33.999 ± 0.247 | 0.089 ± 0.455 | 0.6185 | 9 | 1 | not_detected |
| phaser-keys | 162.485 ± 0.640 | 162.482 ± 0.184 | -0.003 ± 0.570 | -0.01787 | 9 | 1 | not_detected |
| eq-keys | 157.506 ± 4.383 | 156.336 ± 0.697 | -1.170 ± 4.428 | -0.8355 | 9 | 1 | not_detected |
| limiter-chords | 149.503 ± 0.323 | 151.340 ± 4.215 | 1.837 ± 4.335 | 1.34 | 9 | 1 | not_detected |
| chain-pad | 254.302 ± 0.242 | 254.404 ± 0.321 | 0.102 ± 0.425 | 0.7599 | 9 | 1 | not_detected |
| chain-lead | 63.905 ± 0.512 | 63.876 ± 0.660 | -0.030 ± 0.891 | -0.1064 | 9 | 1 | not_detected |
| release-tail | 63.779 ± 0.673 | 63.407 ± 0.179 | -0.372 ± 0.718 | -1.64 | 9 | 1 | not_detected |
| idle-pad | 3.487 ± 0.276 | 3.385 ± 0.107 | -0.102 ± 0.269 | -1.204 | 9 | 1 | not_detected |
| auto-cutoff | 184.260 ± 0.563 | 186.620 ± 5.569 | 2.360 ± 5.087 | 1.467 | 9 | 1 | not_detected |
| auto-resonance | 205.359 ± 0.284 | 206.716 ± 3.797 | 1.358 ± 3.691 | 1.163 | 9 | 1 | not_detected |
| auto-cutoff-amount | 248.772 ± 0.579 | 249.011 ± 0.764 | 0.239 ± 1.148 | 0.6583 | 9 | 1 | not_detected |
| auto-drive | 223.061 ± 0.969 | 223.098 ± 0.751 | 0.037 ± 1.259 | 0.09344 | 9 | 1 | not_detected |
| auto-mix | 217.426 ± 1.031 | 216.979 ± 0.198 | -0.448 ± 1.036 | -1.367 | 9 | 1 | not_detected |
| auto-pan | 203.519 ± 2.962 | 205.232 ± 4.347 | 1.713 ± 5.814 | 0.9319 | 9 | 1 | not_detected |
| auto-volume | 187.103 ± 2.054 | 188.154 ± 5.704 | 1.051 ± 6.530 | 0.5091 | 9 | 1 | not_detected |
| auto-width | 197.352 ± 1.444 | 197.256 ± 0.829 | -0.095 ± 1.815 | -0.1661 | 9 | 1 | not_detected |
| auto-phase-mod | 154.597 ± 3.995 | 152.248 ± 0.434 | -2.349 ± 4.141 | -1.794 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.443 ± 0.520 | 79.286 ± 0.471 | -0.158 ± 0.813 | -0.6135 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.502 ± 0.667 | 220.050 ± 6.315 | 2.547 ± 6.318 | 1.275 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.642 ± 0.375 | 71.040 ± 1.054 | 0.398 ± 1.289 | 0.9767 | 9 | 1 | not_detected |
| auto-reverb-mix | 283.416 ± 2.462 | 282.782 ± 0.686 | -0.634 ± 2.844 | -0.7053 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.873 ± 1.067 | 279.159 ± 4.489 | 1.286 ± 3.780 | 1.076 | 9 | 1 | not_detected |
| auto-phaser-center | 207.931 ± 7.079 | 205.876 ± 1.112 | -2.055 ± 7.310 | -0.8887 | 9 | 1 | not_detected |
| auto-compressor-threshold | 225.094 ± 4.176 | 225.290 ± 5.230 | 0.196 ± 7.661 | 0.08093 | 9 | 1 | not_detected |

前後は同じAVX2/FMAバイナリ。速度差を作るコード変更はない。クールタイムは独立性の保証ではなく、差の分布・自己相関もstatistics.jsonへ保存する。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a00-aa-control/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a00-aa-control/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
