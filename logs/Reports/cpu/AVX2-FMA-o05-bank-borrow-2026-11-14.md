# O05：ADAA Bankの参照渡し

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：32byteのBankコピーを避け、呼出し間のレジスター操作を減らす。

比較：`a01-avx2-fma` → `o05-bank-borrow`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：2短縮・39差未検出・悪化0。対象のPMケースでは短縮を検出せず、採用しない。

有意短縮 2、差未検出 39、有意悪化 0。
変更後の最大ケース平均：281.360 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o05-bank-borrow/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.315 ± 0.121 | 18.379 ± 0.167 | 0.064 ± 0.209 | 0.9613 | 9 | 1 | not_detected |
| saw-bass | 35.989 ± 1.114 | 35.745 ± 0.179 | -0.244 ± 1.161 | -0.6632 | 9 | 1 | not_detected |
| triangle-pluck | 51.909 ± 0.331 | 51.877 ± 0.268 | -0.031 ± 0.397 | -0.2496 | 9 | 1 | not_detected |
| square-lead | 27.721 ± 0.246 | 28.041 ± 0.595 | 0.321 ± 0.700 | 1.449 | 9 | 1 | not_detected |
| saw-chords | 149.757 ± 0.599 | 150.628 ± 4.119 | 0.871 ± 3.811 | 0.7224 | 9 | 1 | not_detected |
| slow-pad | 228.625 ± 0.531 | 228.731 ± 0.305 | 0.106 ± 0.585 | 0.5711 | 9 | 1 | not_detected |
| three-osc-keys | 139.598 ± 0.387 | 139.343 ± 0.315 | -0.255 ± 0.355 | -2.269 | 9 | 1 | not_detected |
| phase-mod-bell | 141.351 ± 0.566 | 141.255 ± 0.418 | -0.097 ± 0.678 | -0.4506 | 9 | 1 | not_detected |
| portamento-lead | 36.797 ± 0.225 | 36.691 ± 0.168 | -0.105 ± 0.257 | -1.293 | 9 | 1 | not_detected |
| soft-bass | 43.596 ± 0.179 | 43.514 ± 0.258 | -0.082 ± 0.363 | -0.715 | 9 | 1 | not_detected |
| hard-lead | 29.991 ± 0.193 | 29.758 ± 0.212 | -0.232 ± 0.310 | -2.365 | 9 | 1 | not_detected |
| compressor-bass | 45.025 ± 0.214 | 44.916 ± 0.264 | -0.109 ± 0.205 | -1.682 | 9 | 1 | not_detected |
| compressor-chords | 161.761 ± 3.162 | 160.820 ± 0.458 | -0.941 ± 3.277 | -0.908 | 9 | 1 | not_detected |
| delay-lead | 30.865 ± 0.093 | 31.042 ± 0.593 | 0.178 ± 0.638 | 0.8811 | 9 | 1 | not_detected |
| ping-pong-keys | 145.319 ± 0.433 | 144.922 ± 0.440 | -0.397 ± 0.436 | -2.879 | 9 | 0.7104 | not_detected |
| reverb-pad | 238.117 ± 0.279 | 238.541 ± 0.326 | 0.424 ± 0.473 | 2.834 | 9 | 0.7443 | not_detected |
| chorus-pad | 234.452 ± 0.316 | 234.547 ± 0.280 | 0.095 ± 0.511 | 0.5882 | 9 | 1 | not_detected |
| flanger-lead | 33.996 ± 0.164 | 34.157 ± 0.796 | 0.161 ± 0.794 | 0.642 | 9 | 1 | not_detected |
| phaser-keys | 162.238 ± 0.279 | 163.465 ± 4.373 | 1.226 ± 4.453 | 0.8708 | 9 | 1 | not_detected |
| eq-keys | 156.032 ± 0.228 | 157.396 ± 2.985 | 1.364 ± 2.994 | 1.441 | 9 | 1 | not_detected |
| limiter-chords | 149.250 ± 0.224 | 149.248 ± 0.364 | -0.001 ± 0.495 | -0.007238 | 9 | 1 | not_detected |
| chain-pad | 255.058 ± 2.330 | 255.063 ± 1.677 | 0.005 ± 3.152 | 0.005428 | 9 | 1 | not_detected |
| chain-lead | 64.410 ± 1.946 | 63.598 ± 0.253 | -0.813 ± 2.042 | -1.259 | 9 | 1 | not_detected |
| release-tail | 63.440 ± 0.157 | 63.947 ± 0.836 | 0.507 ± 0.851 | 1.884 | 9 | 1 | not_detected |
| idle-pad | 3.292 ± 0.105 | 3.274 ± 0.111 | -0.018 ± 0.159 | -0.361 | 9 | 1 | not_detected |
| auto-cutoff | 184.831 ± 1.402 | 184.521 ± 1.313 | -0.310 ± 1.993 | -0.4919 | 9 | 1 | not_detected |
| auto-resonance | 205.079 ± 0.444 | 205.122 ± 0.916 | 0.043 ± 1.111 | 0.1234 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.496 ± 1.541 | 248.912 ± 1.146 | -0.583 ± 1.124 | -1.642 | 9 | 1 | not_detected |
| auto-drive | 223.534 ± 1.107 | 221.361 ± 0.974 | -2.173 ± 1.126 | -6.104 | 9 | 0.007133 | faster |
| auto-mix | 216.947 ± 0.435 | 215.171 ± 0.275 | -1.777 ± 0.391 | -14.36 | 9 | 6.741e-06 | faster |
| auto-pan | 203.656 ± 1.331 | 202.652 ± 1.504 | -1.004 ± 2.153 | -1.475 | 9 | 1 | not_detected |
| auto-volume | 188.686 ± 6.235 | 187.279 ± 1.554 | -1.407 ± 6.784 | -0.6558 | 9 | 1 | not_detected |
| auto-width | 197.519 ± 1.738 | 199.445 ± 7.128 | 1.926 ± 6.910 | 0.8815 | 9 | 1 | not_detected |
| auto-phase-mod | 152.298 ± 0.891 | 152.167 ± 1.292 | -0.130 ± 1.787 | -0.2309 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.326 ± 0.385 | 79.426 ± 0.293 | 0.101 ± 0.585 | 0.5438 | 9 | 1 | not_detected |
| auto-eq-frequency | 219.096 ± 2.685 | 218.753 ± 4.976 | -0.344 ± 6.197 | -0.1754 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.540 ± 0.437 | 71.164 ± 1.245 | 0.624 ± 1.286 | 1.533 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.803 ± 1.036 | 281.360 ± 1.155 | -1.443 ± 1.668 | -2.735 | 9 | 0.852 | not_detected |
| auto-chorus-depth | 277.993 ± 1.611 | 276.777 ± 1.284 | -1.215 ± 2.405 | -1.598 | 9 | 1 | not_detected |
| auto-phaser-center | 206.239 ± 2.560 | 205.538 ± 1.546 | -0.701 ± 3.240 | -0.6837 | 9 | 1 | not_detected |
| auto-compressor-threshold | 222.928 ± 0.578 | 222.419 ± 0.453 | -0.509 ± 0.900 | -1.787 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o05-bank-borrow/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o05-bank-borrow/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
