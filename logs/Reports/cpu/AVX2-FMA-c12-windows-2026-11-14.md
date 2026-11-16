# C12：Envelope系列処理の統合比較（Windows）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：PM系列だけの4値一括生成が、Filter状態整理・設定配送・発振器最適化との組合せでも有益か。

比較：`c11-windows-filter-envelope-inline` → `c12-windows-envelope-series`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Windows MSVC / Wine 11 on Linux、CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：系列処理は不採用。C12対C11ではLinuxが1改善・39差未検出・1悪化、Windowsが2改善・29差未検出・10悪化。単独のPM短縮に対して追加規模の利益が限られ、最終版はFilter状態整理とLinuxだけのEnvelope更新inline指定に絞る。

有意短縮 2、差未検出 29、有意悪化 10。
変更後の最大ケース平均：239.567 ns／ステレオサンプル。200 ns以下は34/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/c12-windows/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 23.083 ± 3.622 | 23.036 ± 3.874 | -0.047 ± 4.881 | -0.0304 | 9 | 1 | not_detected |
| saw-bass | 64.610 ± 0.354 | 64.627 ± 0.434 | 0.016 ± 0.559 | 0.09277 | 9 | 1 | not_detected |
| triangle-pluck | 45.695 ± 0.437 | 51.390 ± 0.283 | 5.695 ± 0.514 | 35.06 | 9 | 2.53e-09 | slower |
| square-lead | 39.165 ± 2.903 | 39.534 ± 3.191 | 0.369 ± 4.663 | 0.2504 | 9 | 1 | not_detected |
| saw-chords | 137.847 ± 2.172 | 138.153 ± 0.238 | 0.306 ± 2.249 | 0.4303 | 9 | 1 | not_detected |
| slow-pad | 206.706 ± 0.707 | 206.541 ± 0.666 | -0.165 ± 1.007 | -0.518 | 9 | 1 | not_detected |
| three-osc-keys | 123.165 ± 0.599 | 126.748 ± 0.386 | 3.583 ± 0.521 | 21.73 | 9 | 1.699e-07 | slower |
| phase-mod-bell | 71.048 ± 0.449 | 68.263 ± 0.569 | -2.785 ± 0.666 | -13.22 | 9 | 1.275e-05 | faster |
| portamento-lead | 35.775 ± 0.142 | 35.709 ± 0.308 | -0.066 ± 0.286 | -0.7323 | 9 | 1 | not_detected |
| soft-bass | 72.895 ± 0.311 | 73.424 ± 0.453 | 0.529 ± 0.499 | 3.353 | 9 | 0.2207 | not_detected |
| hard-lead | 38.114 ± 3.779 | 36.425 ± 2.336 | -1.689 ± 2.633 | -2.029 | 9 | 1 | not_detected |
| compressor-bass | 95.162 ± 0.245 | 95.536 ± 0.507 | 0.373 ± 0.596 | 1.981 | 9 | 1 | not_detected |
| compressor-chords | 169.356 ± 0.273 | 171.955 ± 6.310 | 2.599 ± 6.153 | 1.336 | 9 | 1 | not_detected |
| delay-lead | 36.955 ± 4.830 | 34.954 ± 2.624 | -2.001 ± 6.213 | -1.019 | 9 | 1 | not_detected |
| ping-pong-keys | 74.981 ± 0.373 | 72.093 ± 0.417 | -2.888 ± 0.377 | -24.2 | 9 | 6.73e-08 | faster |
| reverb-pad | 216.518 ± 0.412 | 216.121 ± 0.310 | -0.397 ± 0.444 | -2.828 | 9 | 0.4948 | not_detected |
| chorus-pad | 212.940 ± 0.216 | 212.779 ± 0.399 | -0.161 ± 0.358 | -1.42 | 9 | 1 | not_detected |
| flanger-lead | 33.670 ± 0.451 | 33.570 ± 0.129 | -0.099 ± 0.395 | -0.7945 | 9 | 1 | not_detected |
| phaser-keys | 151.732 ± 1.911 | 152.641 ± 2.309 | 0.909 ± 2.980 | 0.9644 | 9 | 1 | not_detected |
| eq-keys | 143.829 ± 0.350 | 145.340 ± 0.627 | 1.511 ± 0.862 | 5.546 | 9 | 0.01182 | slower |
| limiter-chords | 137.611 ± 0.414 | 139.031 ± 2.651 | 1.420 ± 2.285 | 1.965 | 9 | 1 | not_detected |
| chain-pad | 233.359 ± 0.448 | 233.167 ± 0.240 | -0.192 ± 0.457 | -1.331 | 9 | 1 | not_detected |
| chain-lead | 86.147 ± 0.406 | 86.311 ± 0.442 | 0.164 ± 0.366 | 1.416 | 9 | 1 | not_detected |
| release-tail | 59.549 ± 0.361 | 59.926 ± 0.981 | 0.378 ± 1.091 | 1.094 | 9 | 1 | not_detected |
| idle-pad | 5.288 ± 2.362 | 6.347 ± 2.111 | 1.059 ± 3.162 | 1.059 | 9 | 1 | not_detected |
| auto-cutoff | 148.480 ± 0.305 | 150.029 ± 0.307 | 1.549 ± 0.469 | 10.43 | 9 | 9.307e-05 | slower |
| auto-resonance | 164.367 ± 0.691 | 165.702 ± 0.219 | 1.335 ± 0.742 | 5.691 | 9 | 0.01012 | slower |
| auto-cutoff-amount | 192.777 ± 0.197 | 193.581 ± 0.562 | 0.803 ± 0.667 | 3.807 | 9 | 0.1211 | not_detected |
| auto-drive | 196.512 ± 0.390 | 197.108 ± 0.422 | 0.595 ± 0.533 | 3.534 | 9 | 0.172 | not_detected |
| auto-mix | 186.000 ± 1.069 | 186.938 ± 0.331 | 0.938 ± 1.133 | 2.618 | 9 | 0.6693 | not_detected |
| auto-pan | 169.519 ± 1.688 | 171.985 ± 4.109 | 2.466 ± 4.744 | 1.644 | 9 | 1 | not_detected |
| auto-volume | 152.667 ± 0.214 | 154.363 ± 0.891 | 1.696 ± 0.973 | 5.513 | 9 | 0.01197 | slower |
| auto-width | 163.589 ± 0.674 | 165.115 ± 0.819 | 1.526 ± 1.010 | 4.78 | 9 | 0.03106 | slower |
| auto-phase-mod | 119.347 ± 0.260 | 119.476 ± 0.361 | 0.129 ± 0.400 | 1.02 | 9 | 1 | not_detected |
| auto-pitch-bend | 107.153 ± 2.912 | 106.440 ± 0.560 | -0.713 ± 2.482 | -0.9087 | 9 | 1 | not_detected |
| auto-eq-frequency | 194.677 ± 0.545 | 195.238 ± 0.415 | 0.561 ± 0.838 | 2.116 | 9 | 1 | not_detected |
| auto-delay-feedback | 55.700 ± 0.537 | 55.860 ± 0.363 | 0.160 ± 0.734 | 0.6891 | 9 | 1 | not_detected |
| auto-reverb-mix | 237.379 ± 0.450 | 239.567 ± 0.906 | 2.188 ± 1.055 | 6.562 | 9 | 0.00363 | slower |
| auto-chorus-depth | 232.880 ± 0.687 | 235.384 ± 1.251 | 2.504 ± 1.028 | 7.701 | 9 | 0.001079 | slower |
| auto-phaser-center | 175.839 ± 0.334 | 176.502 ± 0.371 | 0.663 ± 0.562 | 3.732 | 9 | 0.1311 | not_detected |
| auto-compressor-threshold | 213.362 ± 0.568 | 215.338 ± 1.031 | 1.976 ± 1.339 | 4.668 | 9 | 0.03515 | slower |

C12はC11へV12を追加。C13はC12のupdate_sample inline指定だけをLinuxに限定する。

C13のLinux標準CGU16 binaryはC12と完全byte一致（SHA256 bdad50bac376e8479268f9cbdc1c14782ed29858ef2631bd850886b2b9da6857）。

V12の単独比較は3改善・38差未検出・悪化0。これは統合版の改善率を表さない。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/c12-windows/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/c12-windows/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
