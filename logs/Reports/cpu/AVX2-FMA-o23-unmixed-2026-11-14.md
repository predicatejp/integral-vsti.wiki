# O23：帯域混合と減衰のない波形を特殊化

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：全ユニゾンのmix=0、gain=1を設定時に判定して生成処理を省く。

比較：`c01-oscillator` → `o23-unmixed`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：有意短縮0・差未検出35・悪化6。採用しない。

有意短縮 0、差未検出 35、有意悪化 6。
変更後の最大ケース平均：263.862 ns／ステレオサンプル。200 ns以下は30/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o23-unmixed/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 11.263 ± 0.150 | 12.036 ± 0.171 | 0.773 ± 0.289 | 8.455 | 9 | 0.0005249 | slower |
| saw-bass | 34.711 ± 0.273 | 34.531 ± 0.237 | -0.181 ± 0.268 | -2.13 | 9 | 1 | not_detected |
| triangle-pluck | 48.577 ± 0.295 | 48.428 ± 0.346 | -0.149 ± 0.331 | -1.425 | 9 | 1 | not_detected |
| square-lead | 26.661 ± 0.268 | 26.949 ± 0.696 | 0.288 ± 0.764 | 1.193 | 9 | 1 | not_detected |
| saw-chords | 139.545 ± 0.338 | 144.175 ± 2.671 | 4.630 ± 2.835 | 5.165 | 9 | 0.02128 | slower |
| slow-pad | 211.102 ± 0.426 | 213.247 ± 0.741 | 2.145 ± 0.515 | 13.16 | 9 | 1.36e-05 | slower |
| three-osc-keys | 127.193 ± 0.440 | 127.514 ± 0.386 | 0.321 ± 0.546 | 1.86 | 9 | 1 | not_detected |
| phase-mod-bell | 69.095 ± 0.443 | 68.591 ± 0.196 | -0.504 ± 0.388 | -4.109 | 9 | 0.09245 | not_detected |
| portamento-lead | 34.959 ± 0.169 | 35.012 ± 0.136 | 0.053 ± 0.228 | 0.7315 | 9 | 1 | not_detected |
| soft-bass | 42.649 ± 0.328 | 42.515 ± 0.160 | -0.134 ± 0.261 | -1.628 | 9 | 1 | not_detected |
| hard-lead | 28.809 ± 0.173 | 28.990 ± 0.154 | 0.181 ± 0.196 | 2.914 | 9 | 0.4815 | not_detected |
| compressor-bass | 44.907 ± 3.359 | 43.874 ± 0.211 | -1.033 ± 3.340 | -0.9785 | 9 | 1 | not_detected |
| compressor-chords | 151.071 ± 0.584 | 154.413 ± 0.515 | 3.342 ± 0.716 | 14.75 | 9 | 5.215e-06 | slower |
| delay-lead | 30.016 ± 0.225 | 30.095 ± 0.279 | 0.079 ± 0.355 | 0.7015 | 9 | 1 | not_detected |
| ping-pong-keys | 72.730 ± 0.294 | 72.527 ± 0.349 | -0.203 ± 0.442 | -1.454 | 9 | 1 | not_detected |
| reverb-pad | 220.902 ± 0.823 | 223.924 ± 3.074 | 3.022 ± 2.447 | 3.906 | 9 | 0.1219 | not_detected |
| chorus-pad | 217.001 ± 0.626 | 219.213 ± 0.410 | 2.212 ± 0.732 | 9.554 | 9 | 0.0001985 | slower |
| flanger-lead | 32.876 ± 0.170 | 32.946 ± 0.243 | 0.070 ± 0.324 | 0.6844 | 9 | 1 | not_detected |
| phaser-keys | 152.453 ± 0.462 | 157.326 ± 4.722 | 4.873 ± 4.806 | 3.206 | 9 | 0.3325 | not_detected |
| eq-keys | 146.284 ± 0.300 | 149.679 ± 0.689 | 3.394 ± 0.674 | 15.92 | 9 | 2.762e-06 | slower |
| limiter-chords | 140.295 ± 2.132 | 143.399 ± 2.218 | 3.104 ± 3.200 | 3.067 | 9 | 0.4023 | not_detected |
| chain-pad | 237.087 ± 0.640 | 240.345 ± 2.719 | 3.257 ± 2.864 | 3.596 | 9 | 0.1909 | not_detected |
| chain-lead | 62.956 ± 0.327 | 62.746 ± 0.287 | -0.210 ± 0.488 | -1.362 | 9 | 1 | not_detected |
| release-tail | 61.854 ± 0.773 | 61.893 ± 0.261 | 0.039 ± 0.863 | 0.1427 | 9 | 1 | not_detected |
| idle-pad | 3.410 ± 0.151 | 3.373 ± 0.108 | -0.037 ± 0.144 | -0.803 | 9 | 1 | not_detected |
| auto-cutoff | 174.912 ± 1.343 | 174.648 ± 1.373 | -0.264 ± 2.072 | -0.4031 | 9 | 1 | not_detected |
| auto-resonance | 194.487 ± 1.219 | 195.909 ± 5.067 | 1.422 ± 5.523 | 0.8142 | 9 | 1 | not_detected |
| auto-cutoff-amount | 237.376 ± 1.063 | 237.045 ± 0.461 | -0.331 ± 1.305 | -0.8021 | 9 | 1 | not_detected |
| auto-drive | 211.816 ± 2.366 | 212.108 ± 2.049 | 0.291 ± 3.534 | 0.2604 | 9 | 1 | not_detected |
| auto-mix | 204.538 ± 0.334 | 204.542 ± 0.257 | 0.004 ± 0.359 | 0.03733 | 9 | 1 | not_detected |
| auto-pan | 200.037 ± 22.934 | 192.839 ± 0.450 | -7.198 ± 23.054 | -0.9874 | 9 | 1 | not_detected |
| auto-volume | 176.499 ± 0.445 | 178.384 ± 3.245 | 1.885 ± 3.219 | 1.852 | 9 | 1 | not_detected |
| auto-width | 186.955 ± 1.197 | 189.226 ± 7.041 | 2.272 ± 7.124 | 1.008 | 9 | 1 | not_detected |
| auto-phase-mod | 148.324 ± 0.655 | 149.593 ± 1.924 | 1.269 ± 2.028 | 1.979 | 9 | 1 | not_detected |
| auto-pitch-bend | 77.358 ± 0.465 | 77.847 ± 0.598 | 0.489 ± 0.599 | 2.582 | 9 | 0.7988 | not_detected |
| auto-eq-frequency | 208.705 ± 1.431 | 211.764 ± 5.969 | 3.059 ± 6.077 | 1.592 | 9 | 1 | not_detected |
| auto-delay-feedback | 69.895 ± 0.376 | 70.361 ± 0.341 | 0.466 ± 0.486 | 3.031 | 9 | 0.4122 | not_detected |
| auto-reverb-mix | 264.088 ± 0.862 | 263.862 ± 1.000 | -0.226 ± 0.709 | -1.006 | 9 | 1 | not_detected |
| auto-chorus-depth | 258.617 ± 0.487 | 260.060 ± 1.445 | 1.444 ± 1.298 | 3.517 | 9 | 0.2096 | not_detected |
| auto-phaser-center | 196.745 ± 1.412 | 195.725 ± 1.031 | -1.020 ± 2.018 | -1.598 | 9 | 1 | not_detected |
| auto-compressor-threshold | 213.486 ± 1.352 | 213.486 ± 1.179 | 0.000 ± 1.835 | 0.0001362 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o23-unmixed/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o23-unmixed/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
