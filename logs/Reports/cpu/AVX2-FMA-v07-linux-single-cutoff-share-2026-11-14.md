# V07：単サンプル経路だけでCutoff倍率を共有

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：Linuxのオートメーション中に、同時刻・同じcent値のpowfを共有する。

比較：`a01-avx2-fma` → `v07-linux-single-cutoff-share`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：単独8短縮・32差未検出・1悪化。最大約20ns短縮するが、統合C05では5短縮・23差未検出・13悪化となったため、採用しない。

有意短縮 8、差未検出 32、有意悪化 1。
変更後の最大ケース平均：275.615 ns／ステレオサンプル。200 ns以下は28/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v07-linux-single-cutoff-share/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.307 ± 0.108 | 18.505 ± 0.359 | 0.199 ± 0.390 | 1.61 | 9 | 1 | not_detected |
| saw-bass | 35.803 ± 0.168 | 35.744 ± 0.226 | -0.060 ± 0.289 | -0.6519 | 9 | 1 | not_detected |
| triangle-pluck | 52.490 ± 1.002 | 51.908 ± 0.233 | -0.582 ± 0.994 | -1.851 | 9 | 1 | not_detected |
| square-lead | 27.768 ± 0.155 | 28.091 ± 0.651 | 0.322 ± 0.711 | 1.434 | 9 | 1 | not_detected |
| saw-chords | 149.578 ± 0.348 | 149.770 ± 0.689 | 0.193 ± 0.896 | 0.6804 | 9 | 1 | not_detected |
| slow-pad | 230.172 ± 4.162 | 228.928 ± 0.530 | -1.244 ± 3.758 | -1.047 | 9 | 1 | not_detected |
| three-osc-keys | 139.553 ± 0.322 | 139.899 ± 0.497 | 0.346 ± 0.698 | 1.566 | 9 | 1 | not_detected |
| phase-mod-bell | 141.458 ± 0.264 | 141.840 ± 0.748 | 0.382 ± 0.653 | 1.848 | 9 | 1 | not_detected |
| portamento-lead | 36.891 ± 0.341 | 36.790 ± 0.193 | -0.101 ± 0.351 | -0.9136 | 9 | 1 | not_detected |
| soft-bass | 43.667 ± 0.328 | 43.750 ± 0.285 | 0.082 ± 0.323 | 0.8074 | 9 | 1 | not_detected |
| hard-lead | 29.932 ± 0.286 | 30.335 ± 0.953 | 0.403 ± 0.822 | 1.552 | 9 | 1 | not_detected |
| compressor-bass | 45.272 ± 0.396 | 45.070 ± 0.323 | -0.203 ± 0.600 | -1.068 | 9 | 1 | not_detected |
| compressor-chords | 161.533 ± 1.916 | 160.839 ± 0.325 | -0.694 ± 1.987 | -1.104 | 9 | 1 | not_detected |
| delay-lead | 31.686 ± 2.231 | 31.135 ± 0.259 | -0.551 ± 2.248 | -0.7753 | 9 | 1 | not_detected |
| ping-pong-keys | 145.734 ± 0.415 | 145.757 ± 0.487 | 0.023 ± 0.507 | 0.1422 | 9 | 1 | not_detected |
| reverb-pad | 238.748 ± 0.683 | 238.518 ± 0.393 | -0.230 ± 0.831 | -0.8762 | 9 | 1 | not_detected |
| chorus-pad | 234.862 ± 0.493 | 234.538 ± 0.455 | -0.325 ± 0.836 | -1.229 | 9 | 1 | not_detected |
| flanger-lead | 34.243 ± 0.573 | 34.004 ± 0.197 | -0.239 ± 0.656 | -1.152 | 9 | 1 | not_detected |
| phaser-keys | 162.565 ± 0.198 | 162.788 ± 0.792 | 0.223 ± 0.888 | 0.7942 | 9 | 1 | not_detected |
| eq-keys | 156.920 ± 1.176 | 159.702 ± 10.274 | 2.782 ± 9.341 | 0.9418 | 9 | 1 | not_detected |
| limiter-chords | 149.749 ± 0.501 | 149.918 ± 0.991 | 0.169 ± 1.284 | 0.4167 | 9 | 1 | not_detected |
| chain-pad | 256.449 ± 5.069 | 254.712 ± 0.668 | -1.738 ± 5.249 | -1.047 | 9 | 1 | not_detected |
| chain-lead | 64.111 ± 1.463 | 63.589 ± 0.307 | -0.522 ± 1.285 | -1.285 | 9 | 1 | not_detected |
| release-tail | 63.668 ± 0.860 | 63.736 ± 0.357 | 0.068 ± 0.876 | 0.246 | 9 | 1 | not_detected |
| idle-pad | 3.452 ± 0.072 | 3.344 ± 0.059 | -0.108 ± 0.080 | -4.231 | 9 | 0.06834 | not_detected |
| auto-cutoff | 184.295 ± 0.957 | 182.005 ± 0.974 | -2.289 ± 1.432 | -5.055 | 9 | 0.0233 | faster |
| auto-resonance | 206.081 ± 2.530 | 196.807 ± 1.210 | -9.274 ± 2.880 | -10.18 | 9 | 0.0001201 | faster |
| auto-cutoff-amount | 248.765 ± 0.301 | 229.083 ± 0.659 | -19.682 ± 0.869 | -71.6 | 9 | 4.189e-12 | faster |
| auto-drive | 222.832 ± 0.404 | 220.691 ± 1.328 | -2.140 ± 1.250 | -5.415 | 9 | 0.01529 | faster |
| auto-mix | 217.330 ± 0.999 | 214.937 ± 1.333 | -2.393 ± 1.755 | -4.311 | 9 | 0.06265 | not_detected |
| auto-pan | 203.888 ± 2.783 | 202.890 ± 6.059 | -0.999 ± 6.422 | -0.4918 | 9 | 1 | not_detected |
| auto-volume | 188.496 ± 6.150 | 184.178 ± 0.472 | -4.318 ± 5.965 | -2.289 | 9 | 1 | not_detected |
| auto-width | 197.158 ± 0.694 | 196.072 ± 2.675 | -1.086 ± 2.858 | -1.202 | 9 | 1 | not_detected |
| auto-phase-mod | 152.588 ± 1.325 | 146.360 ± 0.984 | -6.229 ± 1.596 | -12.34 | 9 | 2.425e-05 | faster |
| auto-pitch-bend | 79.795 ± 0.453 | 79.542 ± 0.858 | -0.253 ± 1.124 | -0.7114 | 9 | 1 | not_detected |
| auto-eq-frequency | 218.603 ± 1.923 | 215.657 ± 0.562 | -2.945 ± 2.030 | -4.589 | 9 | 0.04324 | faster |
| auto-delay-feedback | 70.997 ± 0.402 | 71.278 ± 0.540 | 0.281 ± 0.594 | 1.495 | 9 | 1 | not_detected |
| auto-reverb-mix | 283.189 ± 2.017 | 275.615 ± 1.417 | -7.574 ± 2.653 | -9.027 | 9 | 0.0003082 | faster |
| auto-chorus-depth | 278.501 ± 2.368 | 271.585 ± 1.834 | -6.916 ± 2.374 | -9.213 | 9 | 0.0002677 | faster |
| auto-phaser-center | 208.718 ± 6.579 | 203.238 ± 0.634 | -5.480 ± 6.847 | -2.531 | 9 | 0.9653 | not_detected |
| auto-compressor-threshold | 223.494 ± 1.383 | 226.191 ± 0.645 | 2.696 ± 1.595 | 5.346 | 9 | 0.01626 | slower |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v07-linux-single-cutoff-share/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v07-linux-single-cutoff-share/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
