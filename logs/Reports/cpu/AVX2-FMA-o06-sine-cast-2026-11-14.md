# O06：正弦波の象限判定を検証済み整数変換へ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：範囲が0〜4と既知の値から象限を求める際の飽和変換を省く。

比較：`a01-avx2-fma` → `o06-sine-index`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：4短縮・37差未検出・悪化0。Sineと固定PMの小幅な短縮を確認し、C01から現C09へ採用した。

有意短縮 4、差未検出 37、有意悪化 0。
変更後の最大ケース平均：281.208 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o06-sine-cast/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.307 ± 0.186 | 16.941 ± 0.167 | -1.366 ± 0.313 | -13.79 | 9 | 9.353e-06 | faster |
| saw-bass | 35.861 ± 0.238 | 35.580 ± 0.191 | -0.281 ± 0.285 | -3.112 | 9 | 0.418 | not_detected |
| triangle-pluck | 52.141 ± 0.286 | 52.404 ± 1.555 | 0.263 ± 1.528 | 0.5444 | 9 | 1 | not_detected |
| square-lead | 27.742 ± 0.188 | 27.793 ± 0.501 | 0.051 ± 0.575 | 0.2804 | 9 | 1 | not_detected |
| saw-chords | 150.806 ± 4.140 | 149.396 ± 1.381 | -1.410 ± 4.522 | -0.986 | 9 | 1 | not_detected |
| slow-pad | 228.748 ± 0.471 | 228.419 ± 0.392 | -0.329 ± 0.700 | -1.486 | 9 | 1 | not_detected |
| three-osc-keys | 139.811 ± 0.849 | 137.840 ± 0.341 | -1.971 ± 1.080 | -5.771 | 9 | 0.01022 | faster |
| phase-mod-bell | 141.518 ± 0.329 | 138.731 ± 0.326 | -2.787 ± 0.484 | -18.21 | 9 | 8.477e-07 | faster |
| portamento-lead | 36.801 ± 0.243 | 36.859 ± 0.302 | 0.058 ± 0.358 | 0.5126 | 9 | 1 | not_detected |
| soft-bass | 43.688 ± 0.270 | 43.471 ± 0.253 | -0.216 ± 0.450 | -1.52 | 9 | 1 | not_detected |
| hard-lead | 29.864 ± 0.246 | 29.802 ± 0.176 | -0.062 ± 0.254 | -0.7717 | 9 | 1 | not_detected |
| compressor-bass | 44.998 ± 0.206 | 44.866 ± 0.186 | -0.132 ± 0.259 | -1.606 | 9 | 1 | not_detected |
| compressor-chords | 161.759 ± 2.328 | 160.677 ± 0.498 | -1.082 ± 2.395 | -1.429 | 9 | 1 | not_detected |
| delay-lead | 31.131 ± 0.229 | 30.905 ± 0.250 | -0.226 ± 0.315 | -2.273 | 9 | 1 | not_detected |
| ping-pong-keys | 145.475 ± 0.358 | 142.669 ± 0.707 | -2.807 ± 0.891 | -9.967 | 9 | 0.0001435 | faster |
| reverb-pad | 238.306 ± 0.277 | 238.134 ± 0.349 | -0.173 ± 0.280 | -1.952 | 9 | 1 | not_detected |
| chorus-pad | 234.632 ± 0.362 | 234.278 ± 0.213 | -0.355 ± 0.404 | -2.773 | 9 | 0.6497 | not_detected |
| flanger-lead | 33.937 ± 0.187 | 33.972 ± 0.258 | 0.036 ± 0.221 | 0.5099 | 9 | 1 | not_detected |
| phaser-keys | 163.182 ± 2.231 | 162.706 ± 2.446 | -0.475 ± 3.522 | -0.4267 | 9 | 1 | not_detected |
| eq-keys | 156.445 ± 0.763 | 155.765 ± 0.344 | -0.680 ± 0.762 | -2.82 | 9 | 0.6214 | not_detected |
| limiter-chords | 150.298 ± 2.476 | 148.950 ± 0.169 | -1.347 ± 2.548 | -1.672 | 9 | 1 | not_detected |
| chain-pad | 255.482 ± 3.669 | 254.687 ± 0.899 | -0.795 ± 4.022 | -0.6251 | 9 | 1 | not_detected |
| chain-lead | 63.907 ± 0.301 | 63.664 ± 0.203 | -0.243 ± 0.435 | -1.765 | 9 | 1 | not_detected |
| release-tail | 63.532 ± 0.267 | 63.568 ± 0.287 | 0.036 ± 0.213 | 0.5358 | 9 | 1 | not_detected |
| idle-pad | 3.345 ± 0.094 | 3.383 ± 0.097 | 0.038 ± 0.130 | 0.9318 | 9 | 1 | not_detected |
| auto-cutoff | 185.027 ± 2.159 | 183.778 ± 0.506 | -1.249 ± 2.404 | -1.643 | 9 | 1 | not_detected |
| auto-resonance | 206.010 ± 1.436 | 208.127 ± 6.908 | 2.116 ± 7.012 | 0.9545 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.621 ± 1.232 | 247.998 ± 0.366 | -1.623 ± 1.311 | -3.913 | 9 | 0.1303 | not_detected |
| auto-drive | 226.044 ± 6.331 | 221.847 ± 1.180 | -4.198 ± 6.484 | -2.047 | 9 | 1 | not_detected |
| auto-mix | 217.534 ± 1.246 | 215.651 ± 4.451 | -1.882 ± 4.700 | -1.267 | 9 | 1 | not_detected |
| auto-pan | 203.810 ± 1.994 | 202.559 ± 1.350 | -1.251 ± 2.730 | -1.449 | 9 | 1 | not_detected |
| auto-volume | 186.337 ± 0.273 | 188.301 ± 3.193 | 1.964 ± 3.308 | 1.877 | 9 | 1 | not_detected |
| auto-width | 198.979 ± 5.664 | 198.252 ± 5.761 | -0.726 ± 8.641 | -0.2658 | 9 | 1 | not_detected |
| auto-phase-mod | 152.541 ± 1.557 | 150.465 ± 0.254 | -2.076 ± 1.676 | -3.918 | 9 | 0.1303 | not_detected |
| auto-pitch-bend | 79.373 ± 0.313 | 79.357 ± 0.234 | -0.015 ± 0.362 | -0.1346 | 9 | 1 | not_detected |
| auto-eq-frequency | 218.639 ± 2.111 | 217.202 ± 1.296 | -1.437 ± 2.568 | -1.77 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.671 ± 0.299 | 70.585 ± 0.325 | -0.086 ± 0.401 | -0.6802 | 9 | 1 | not_detected |
| auto-reverb-mix | 283.196 ± 1.216 | 281.208 ± 2.037 | -1.988 ± 2.109 | -2.98 | 9 | 0.4943 | not_detected |
| auto-chorus-depth | 277.393 ± 1.110 | 276.109 ± 1.490 | -1.284 ± 1.301 | -3.121 | 9 | 0.418 | not_detected |
| auto-phaser-center | 206.787 ± 2.352 | 205.522 ± 2.497 | -1.265 ± 3.283 | -1.218 | 9 | 1 | not_detected |
| auto-compressor-threshold | 222.827 ± 0.249 | 222.112 ± 0.542 | -0.715 ± 0.642 | -3.519 | 9 | 0.2284 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o06-sine-cast/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o06-sine-cast/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
