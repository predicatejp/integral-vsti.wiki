# A06：Thin LTO

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：リンク時の関数間最適化で処理時間を削れるか調べる。

比較：`a01-avx2-fma` → `a06-thin-lto`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：1短縮・1悪化・39差未検出。採用しない。

有意短縮 1、差未検出 39、有意悪化 1。
変更後の最大ケース平均：283.098 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a06-thin-lto/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.366 ± 0.240 | 18.261 ± 0.178 | -0.105 ± 0.313 | -1.055 | 9 | 1 | not_detected |
| saw-bass | 35.665 ± 0.156 | 35.849 ± 0.293 | 0.184 ± 0.289 | 2.019 | 9 | 1 | not_detected |
| triangle-pluck | 51.979 ± 0.413 | 51.959 ± 0.206 | -0.020 ± 0.438 | -0.1411 | 9 | 1 | not_detected |
| square-lead | 27.751 ± 0.266 | 28.055 ± 1.152 | 0.304 ± 1.234 | 0.7795 | 9 | 1 | not_detected |
| saw-chords | 149.938 ± 1.469 | 149.985 ± 0.413 | 0.047 ± 1.678 | 0.08818 | 9 | 1 | not_detected |
| slow-pad | 228.604 ± 0.350 | 228.399 ± 0.217 | -0.205 ± 0.478 | -1.355 | 9 | 1 | not_detected |
| three-osc-keys | 139.254 ± 0.190 | 139.560 ± 0.263 | 0.307 ± 0.375 | 2.584 | 9 | 1 | not_detected |
| phase-mod-bell | 141.368 ± 0.321 | 141.093 ± 0.189 | -0.275 ± 0.307 | -2.828 | 9 | 0.732 | not_detected |
| portamento-lead | 36.729 ± 0.177 | 37.046 ± 0.528 | 0.317 ± 0.597 | 1.678 | 9 | 1 | not_detected |
| soft-bass | 43.959 ± 0.981 | 43.525 ± 0.168 | -0.434 ± 1.085 | -1.266 | 9 | 1 | not_detected |
| hard-lead | 29.858 ± 0.126 | 29.825 ± 0.207 | -0.033 ± 0.208 | -0.5059 | 9 | 1 | not_detected |
| compressor-bass | 45.156 ± 0.797 | 44.886 ± 0.194 | -0.270 ± 0.638 | -1.336 | 9 | 1 | not_detected |
| compressor-chords | 160.740 ± 0.286 | 161.321 ± 0.394 | 0.581 ± 0.295 | 6.232 | 9 | 0.006113 | slower |
| delay-lead | 31.245 ± 0.621 | 30.976 ± 0.242 | -0.269 ± 0.748 | -1.139 | 9 | 1 | not_detected |
| ping-pong-keys | 146.696 ± 3.440 | 145.378 ± 0.434 | -1.317 ± 3.263 | -1.277 | 9 | 1 | not_detected |
| reverb-pad | 238.884 ± 2.028 | 238.237 ± 0.300 | -0.647 ± 2.130 | -0.9607 | 9 | 1 | not_detected |
| chorus-pad | 235.669 ± 3.716 | 237.257 ± 7.709 | 1.588 ± 4.210 | 1.193 | 9 | 1 | not_detected |
| flanger-lead | 33.860 ± 0.194 | 33.840 ± 0.182 | -0.020 ± 0.308 | -0.2018 | 9 | 1 | not_detected |
| phaser-keys | 162.193 ± 0.282 | 162.860 ± 0.424 | 0.668 ± 0.580 | 3.638 | 9 | 0.2113 | not_detected |
| eq-keys | 156.253 ± 0.547 | 156.627 ± 0.460 | 0.374 ± 0.552 | 2.147 | 9 | 1 | not_detected |
| limiter-chords | 150.804 ± 4.266 | 150.590 ± 2.369 | -0.215 ± 5.140 | -0.132 | 9 | 1 | not_detected |
| chain-pad | 254.535 ± 0.518 | 257.134 ± 7.816 | 2.598 ± 7.766 | 1.058 | 9 | 1 | not_detected |
| chain-lead | 63.720 ± 0.201 | 63.704 ± 0.513 | -0.016 ± 0.463 | -0.1082 | 9 | 1 | not_detected |
| release-tail | 63.755 ± 0.489 | 63.648 ± 0.278 | -0.106 ± 0.439 | -0.7654 | 9 | 1 | not_detected |
| idle-pad | 3.308 ± 0.078 | 3.265 ± 0.112 | -0.043 ± 0.150 | -0.8978 | 9 | 1 | not_detected |
| auto-cutoff | 184.101 ± 0.389 | 187.070 ± 8.865 | 2.969 ± 8.531 | 1.101 | 9 | 1 | not_detected |
| auto-resonance | 205.399 ± 0.654 | 205.199 ± 0.247 | -0.199 ± 0.693 | -0.9106 | 9 | 1 | not_detected |
| auto-cutoff-amount | 250.286 ± 4.996 | 251.410 ± 4.064 | 1.124 ± 6.934 | 0.5126 | 9 | 1 | not_detected |
| auto-drive | 222.744 ± 0.115 | 222.551 ± 2.002 | -0.194 ± 2.013 | -0.3042 | 9 | 1 | not_detected |
| auto-mix | 217.522 ± 0.744 | 215.312 ± 0.534 | -2.210 ± 1.087 | -6.431 | 9 | 0.004954 | faster |
| auto-pan | 203.008 ± 0.688 | 203.844 ± 1.531 | 0.836 ± 1.562 | 1.694 | 9 | 1 | not_detected |
| auto-volume | 187.004 ± 1.701 | 188.319 ± 2.955 | 1.315 ± 3.503 | 1.187 | 9 | 1 | not_detected |
| auto-width | 197.775 ± 2.780 | 198.993 ± 2.538 | 1.218 ± 3.717 | 1.036 | 9 | 1 | not_detected |
| auto-phase-mod | 152.437 ± 0.651 | 152.888 ± 1.123 | 0.451 ± 1.374 | 1.038 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.375 ± 0.734 | 79.262 ± 0.783 | -0.112 ± 0.982 | -0.3618 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.301 ± 0.339 | 217.810 ± 0.685 | 0.509 ± 0.631 | 2.55 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.874 ± 0.457 | 71.550 ± 0.376 | 0.676 ± 0.658 | 3.249 | 9 | 0.3807 | not_detected |
| auto-reverb-mix | 284.359 ± 4.925 | 283.098 ± 2.557 | -1.261 ± 5.294 | -0.7533 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.580 ± 1.068 | 277.281 ± 0.468 | -0.298 ± 1.134 | -0.8321 | 9 | 1 | not_detected |
| auto-phaser-center | 206.114 ± 2.117 | 206.511 ± 1.702 | 0.397 ± 3.106 | 0.4044 | 9 | 1 | not_detected |
| auto-compressor-threshold | 224.690 ± 5.265 | 224.784 ± 2.481 | 0.094 ± 6.197 | 0.0481 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a06-thin-lto/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a06-thin-lto/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
