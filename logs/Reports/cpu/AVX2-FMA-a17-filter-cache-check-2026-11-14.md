# A17：検証済み係数キャッシュで入力検査を省略

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：同じ設定・レートを毎サンプル検証し直す処理を減らす。

比較：`a01-avx2-fma` → `a17-filter-cache-check`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：6短縮、34差未検出、1悪化。Auto Resonanceが4.74ns悪化するため不採用。

有意短縮 6、差未検出 34、有意悪化 1。
変更後の最大ケース平均：282.826 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a17-filter-cache-check/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.270 ± 0.116 | 18.248 ± 0.148 | -0.022 ± 0.237 | -0.2909 | 9 | 1 | not_detected |
| saw-bass | 35.813 ± 0.289 | 35.460 ± 0.254 | -0.354 ± 0.473 | -2.366 | 9 | 1 | not_detected |
| triangle-pluck | 51.843 ± 0.193 | 52.071 ± 0.642 | 0.228 ± 0.749 | 0.9609 | 9 | 1 | not_detected |
| square-lead | 27.946 ± 0.723 | 27.428 ± 0.167 | -0.518 ± 0.741 | -2.208 | 9 | 1 | not_detected |
| saw-chords | 149.651 ± 0.335 | 149.042 ± 0.174 | -0.609 ± 0.397 | -4.851 | 9 | 0.03174 | faster |
| slow-pad | 228.794 ± 0.560 | 227.365 ± 0.303 | -1.429 ± 0.592 | -7.638 | 9 | 0.001215 | faster |
| three-osc-keys | 142.202 ± 5.461 | 138.256 ± 0.414 | -3.946 ± 5.505 | -2.267 | 9 | 1 | not_detected |
| phase-mod-bell | 141.289 ± 0.334 | 141.173 ± 0.244 | -0.116 ± 0.398 | -0.9219 | 9 | 1 | not_detected |
| portamento-lead | 37.220 ± 1.102 | 36.515 ± 0.265 | -0.705 ± 0.912 | -2.444 | 9 | 0.9274 | not_detected |
| soft-bass | 43.609 ± 0.393 | 43.242 ± 0.260 | -0.367 ± 0.563 | -2.061 | 9 | 1 | not_detected |
| hard-lead | 29.964 ± 0.106 | 29.588 ± 0.235 | -0.376 ± 0.236 | -5.05 | 9 | 0.02485 | faster |
| compressor-bass | 45.082 ± 0.301 | 45.737 ± 3.627 | 0.655 ± 3.530 | 0.5866 | 9 | 1 | not_detected |
| compressor-chords | 160.916 ± 0.336 | 162.559 ± 5.075 | 1.642 ± 5.266 | 0.9864 | 9 | 1 | not_detected |
| delay-lead | 30.964 ± 0.213 | 30.788 ± 0.266 | -0.175 ± 0.388 | -1.43 | 9 | 1 | not_detected |
| ping-pong-keys | 145.299 ± 0.373 | 145.211 ± 0.353 | -0.088 ± 0.413 | -0.6778 | 9 | 1 | not_detected |
| reverb-pad | 238.501 ± 0.413 | 237.101 ± 0.294 | -1.400 ± 0.546 | -8.111 | 9 | 0.0007733 | faster |
| chorus-pad | 234.832 ± 0.655 | 233.390 ± 0.196 | -1.441 ± 0.610 | -7.471 | 9 | 0.001409 | faster |
| flanger-lead | 33.952 ± 0.218 | 33.693 ± 0.214 | -0.259 ± 0.352 | -2.326 | 9 | 1 | not_detected |
| phaser-keys | 162.314 ± 0.240 | 163.476 ± 5.358 | 1.163 ± 5.425 | 0.6778 | 9 | 1 | not_detected |
| eq-keys | 156.391 ± 0.543 | 155.774 ± 0.316 | -0.617 ± 0.650 | -3.001 | 9 | 0.4182 | not_detected |
| limiter-chords | 149.556 ± 0.406 | 149.023 ± 0.417 | -0.533 ± 0.532 | -3.169 | 9 | 0.3357 | not_detected |
| chain-pad | 255.880 ± 3.689 | 253.238 ± 0.291 | -2.642 ± 3.744 | -2.232 | 9 | 1 | not_detected |
| chain-lead | 63.891 ± 0.359 | 63.298 ± 0.320 | -0.593 ± 0.219 | -8.574 | 9 | 0.0005068 | faster |
| release-tail | 63.574 ± 0.333 | 63.494 ± 0.273 | -0.080 ± 0.442 | -0.5724 | 9 | 1 | not_detected |
| idle-pad | 3.364 ± 0.090 | 3.355 ± 0.126 | -0.009 ± 0.168 | -0.1661 | 9 | 1 | not_detected |
| auto-cutoff | 184.337 ± 0.819 | 183.478 ± 0.395 | -0.859 ± 0.810 | -3.353 | 9 | 0.2629 | not_detected |
| auto-resonance | 205.578 ± 0.951 | 210.321 ± 0.508 | 4.743 ± 0.933 | 16.07 | 9 | 2.537e-06 | slower |
| auto-cutoff-amount | 249.929 ± 2.510 | 253.034 ± 1.391 | 3.105 ± 3.088 | 3.18 | 9 | 0.3357 | not_detected |
| auto-drive | 224.031 ± 2.811 | 220.972 ± 1.120 | -3.059 ± 3.251 | -2.975 | 9 | 0.4206 | not_detected |
| auto-mix | 217.413 ± 0.697 | 216.881 ± 3.501 | -0.532 ± 3.246 | -0.5187 | 9 | 1 | not_detected |
| auto-pan | 203.254 ± 1.652 | 201.872 ± 0.253 | -1.383 ± 1.623 | -2.694 | 9 | 0.6406 | not_detected |
| auto-volume | 187.107 ± 1.247 | 186.361 ± 1.272 | -0.746 ± 2.127 | -1.109 | 9 | 1 | not_detected |
| auto-width | 198.659 ± 2.874 | 197.929 ± 2.802 | -0.730 ± 4.496 | -0.5132 | 9 | 1 | not_detected |
| auto-phase-mod | 152.553 ± 0.988 | 152.556 ± 1.371 | 0.003 ± 1.434 | 0.006604 | 9 | 1 | not_detected |
| auto-pitch-bend | 81.527 ± 6.734 | 80.301 ± 2.796 | -1.225 ± 7.413 | -0.5226 | 9 | 1 | not_detected |
| auto-eq-frequency | 218.309 ± 1.897 | 217.339 ± 1.663 | -0.970 ± 3.146 | -0.9747 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.701 ± 0.111 | 71.257 ± 0.376 | 0.557 ± 0.403 | 4.369 | 9 | 0.06117 | not_detected |
| auto-reverb-mix | 283.923 ± 4.917 | 282.826 ± 0.777 | -1.097 ± 5.102 | -0.6798 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.911 ± 1.451 | 278.865 ± 1.771 | 0.954 ± 0.725 | 4.162 | 9 | 0.07808 | not_detected |
| auto-phaser-center | 205.816 ± 0.795 | 204.657 ± 0.191 | -1.159 ± 0.863 | -4.247 | 9 | 0.07102 | not_detected |
| auto-compressor-threshold | 223.223 ± 0.879 | 223.055 ± 0.986 | -0.169 ± 1.252 | -0.4261 | 9 | 1 | not_detected |

Filterの10単体試験は成功。A09/A10のOptionを返す方式とは別に、既存係数APIを維持してキャッシュ一致を検証の入口で使った。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a17-filter-cache-check/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a17-filter-cache-check/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
