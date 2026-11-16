# V02：エンベロープ時刻の条件付き整数変換

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：通常の経過サンプル数を符号付きの範囲で変換し、u64からf64への変換コストを抑える。

比較：`a01-avx2-fma` → `v02-envelope-fast-cast`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：0短縮、34差未検出、7悪化。追加分岐・命令を持つ方式は採用しない。

有意短縮 0、差未検出 34、有意悪化 7。
変更後の最大ケース平均：285.122 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v02-envelope-fast-cast/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.363 ± 0.146 | 18.577 ± 0.131 | 0.214 ± 0.186 | 3.634 | 9 | 0.1745 | not_detected |
| saw-bass | 35.832 ± 0.297 | 36.542 ± 3.674 | 0.710 ± 3.794 | 0.5919 | 9 | 1 | not_detected |
| triangle-pluck | 52.073 ± 0.191 | 51.730 ± 0.196 | -0.343 ± 0.328 | -3.304 | 9 | 0.275 | not_detected |
| square-lead | 28.053 ± 0.853 | 28.025 ± 0.254 | -0.028 ± 0.947 | -0.0919 | 9 | 1 | not_detected |
| saw-chords | 149.855 ± 0.554 | 150.579 ± 0.318 | 0.725 ± 0.770 | 2.976 | 9 | 0.4202 | not_detected |
| slow-pad | 229.022 ± 0.489 | 231.227 ± 0.315 | 2.205 ± 0.617 | 11.3 | 9 | 5.017e-05 | slower |
| three-osc-keys | 139.576 ± 0.363 | 139.668 ± 0.485 | 0.092 ± 0.710 | 0.4091 | 9 | 1 | not_detected |
| phase-mod-bell | 141.324 ± 0.217 | 141.497 ± 0.272 | 0.173 ± 0.231 | 2.367 | 9 | 0.9271 | not_detected |
| portamento-lead | 36.914 ± 0.156 | 37.050 ± 0.229 | 0.136 ± 0.340 | 1.263 | 9 | 1 | not_detected |
| soft-bass | 43.710 ± 0.475 | 43.158 ± 0.207 | -0.553 ± 0.525 | -3.328 | 9 | 0.2736 | not_detected |
| hard-lead | 30.025 ± 0.229 | 30.214 ± 0.300 | 0.189 ± 0.337 | 1.776 | 9 | 1 | not_detected |
| compressor-bass | 44.951 ± 0.193 | 44.454 ± 0.314 | -0.497 ± 0.402 | -3.909 | 9 | 0.1214 | not_detected |
| compressor-chords | 162.014 ± 2.508 | 163.411 ± 4.256 | 1.397 ± 5.295 | 0.8345 | 9 | 1 | not_detected |
| delay-lead | 31.130 ± 0.242 | 31.376 ± 0.262 | 0.246 ± 0.310 | 2.504 | 9 | 0.808 | not_detected |
| ping-pong-keys | 145.609 ± 0.573 | 145.574 ± 0.369 | -0.035 ± 0.599 | -0.186 | 9 | 1 | not_detected |
| reverb-pad | 239.824 ± 4.194 | 241.146 ± 0.731 | 1.322 ± 4.467 | 0.9358 | 9 | 1 | not_detected |
| chorus-pad | 234.792 ± 0.401 | 237.353 ± 0.578 | 2.561 ± 0.701 | 11.55 | 9 | 4.277e-05 | slower |
| flanger-lead | 34.085 ± 0.241 | 34.225 ± 0.295 | 0.140 ± 0.359 | 1.236 | 9 | 1 | not_detected |
| phaser-keys | 163.136 ± 0.884 | 163.435 ± 0.560 | 0.300 ± 1.123 | 0.8437 | 9 | 1 | not_detected |
| eq-keys | 156.306 ± 0.317 | 157.401 ± 0.318 | 1.095 ± 0.401 | 8.63 | 9 | 0.000457 | slower |
| limiter-chords | 149.653 ± 0.302 | 150.537 ± 0.223 | 0.884 ± 0.404 | 6.92 | 9 | 0.002489 | slower |
| chain-pad | 254.494 ± 0.391 | 257.325 ± 0.339 | 2.831 ± 0.500 | 17.91 | 9 | 9.841e-07 | slower |
| chain-lead | 63.760 ± 0.306 | 64.306 ± 0.308 | 0.546 ± 0.472 | 3.655 | 9 | 0.174 | not_detected |
| release-tail | 63.693 ± 0.364 | 64.054 ± 0.219 | 0.361 ± 0.386 | 2.957 | 9 | 0.4202 | not_detected |
| idle-pad | 3.423 ± 0.097 | 3.389 ± 0.114 | -0.034 ± 0.161 | -0.6768 | 9 | 1 | not_detected |
| auto-cutoff | 184.057 ± 0.448 | 186.743 ± 3.344 | 2.687 ± 3.414 | 2.489 | 9 | 0.808 | not_detected |
| auto-resonance | 205.487 ± 1.040 | 206.495 ± 1.179 | 1.008 ± 1.628 | 1.957 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.295 ± 1.194 | 258.191 ± 17.670 | 8.896 ± 16.623 | 1.692 | 9 | 1 | not_detected |
| auto-drive | 224.019 ± 2.764 | 223.127 ± 0.575 | -0.891 ± 2.959 | -0.9527 | 9 | 1 | not_detected |
| auto-mix | 217.593 ± 1.289 | 219.684 ± 5.563 | 2.092 ± 4.688 | 1.411 | 9 | 1 | not_detected |
| auto-pan | 203.756 ± 2.003 | 204.504 ± 1.028 | 0.748 ± 2.419 | 0.9784 | 9 | 1 | not_detected |
| auto-volume | 186.687 ± 0.570 | 188.138 ± 1.191 | 1.451 ± 1.460 | 3.142 | 9 | 0.3329 | not_detected |
| auto-width | 197.389 ± 1.072 | 198.894 ± 0.820 | 1.505 ± 1.453 | 3.275 | 9 | 0.2784 | not_detected |
| auto-phase-mod | 152.709 ± 1.284 | 153.377 ± 0.850 | 0.668 ± 1.415 | 1.492 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.881 ± 0.618 | 79.769 ± 0.299 | -0.112 ± 0.734 | -0.4825 | 9 | 1 | not_detected |
| auto-eq-frequency | 218.951 ± 2.811 | 219.218 ± 2.148 | 0.267 ± 3.160 | 0.267 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.138 ± 0.776 | 71.767 ± 0.339 | 0.629 ± 0.958 | 2.076 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.618 ± 0.450 | 285.122 ± 1.462 | 2.505 ± 1.571 | 5.042 | 9 | 0.02443 | slower |
| auto-chorus-depth | 278.019 ± 1.902 | 279.500 ± 0.748 | 1.481 ± 1.693 | 2.765 | 9 | 0.5479 | not_detected |
| auto-phaser-center | 207.216 ± 3.096 | 207.983 ± 2.422 | 0.767 ± 3.432 | 0.7067 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.329 ± 0.624 | 224.969 ± 0.526 | 1.640 ± 0.611 | 8.491 | 9 | 0.0005074 | slower |

範囲外は既存の変換を使い、数値を同じに保つ試作。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v02-envelope-fast-cast/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v02-envelope-fast-cast/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
