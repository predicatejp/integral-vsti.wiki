# O08：ADAA closureの値捕捉

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：ソート済み3点を参照でなく値で捕捉し、ロードを短縮できるか調べる。

比較：`a01-avx2-fma` → `o08-bank-move`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：3短縮・36差未検出・2悪化。固定PMが141.75→146.28 nsへ悪化するため採用しない。

有意短縮 3、差未検出 36、有意悪化 2。
変更後の最大ケース平均：280.474 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o08-bank-move/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.371 ± 0.155 | 18.318 ± 0.216 | -0.054 ± 0.286 | -0.5943 | 9 | 1 | not_detected |
| saw-bass | 35.700 ± 0.200 | 35.628 ± 0.156 | -0.072 ± 0.113 | -2.016 | 9 | 1 | not_detected |
| triangle-pluck | 52.347 ± 1.690 | 52.051 ± 0.294 | -0.296 ± 1.585 | -0.5903 | 9 | 1 | not_detected |
| square-lead | 27.686 ± 0.260 | 27.624 ± 0.117 | -0.062 ± 0.333 | -0.5844 | 9 | 1 | not_detected |
| saw-chords | 149.736 ± 0.474 | 149.429 ± 0.960 | -0.307 ± 0.892 | -1.088 | 9 | 1 | not_detected |
| slow-pad | 230.017 ± 4.021 | 228.744 ± 0.385 | -1.273 ± 4.175 | -0.964 | 9 | 1 | not_detected |
| three-osc-keys | 139.630 ± 0.278 | 139.824 ± 0.675 | 0.194 ± 0.769 | 0.7983 | 9 | 1 | not_detected |
| phase-mod-bell | 141.747 ± 0.688 | 146.282 ± 0.400 | 4.535 ± 0.754 | 19.03 | 9 | 5.775e-07 | slower |
| portamento-lead | 36.869 ± 0.251 | 36.926 ± 0.533 | 0.057 ± 0.624 | 0.2867 | 9 | 1 | not_detected |
| soft-bass | 43.582 ± 0.224 | 43.759 ± 0.304 | 0.177 ± 0.414 | 1.349 | 9 | 1 | not_detected |
| hard-lead | 30.128 ± 0.963 | 29.967 ± 0.225 | -0.160 ± 1.007 | -0.5025 | 9 | 1 | not_detected |
| compressor-bass | 45.035 ± 0.209 | 45.222 ± 1.157 | 0.186 ± 1.095 | 0.5384 | 9 | 1 | not_detected |
| compressor-chords | 160.869 ± 0.486 | 160.955 ± 0.699 | 0.086 ± 0.917 | 0.2977 | 9 | 1 | not_detected |
| delay-lead | 30.958 ± 0.254 | 30.923 ± 0.224 | -0.035 ± 0.300 | -0.3714 | 9 | 1 | not_detected |
| ping-pong-keys | 147.770 ± 7.617 | 149.985 ± 0.211 | 2.215 ± 7.656 | 0.9149 | 9 | 1 | not_detected |
| reverb-pad | 239.470 ± 2.655 | 238.846 ± 1.526 | -0.624 ± 3.243 | -0.6083 | 9 | 1 | not_detected |
| chorus-pad | 240.006 ± 11.714 | 234.635 ± 0.399 | -5.370 ± 11.772 | -1.443 | 9 | 1 | not_detected |
| flanger-lead | 33.886 ± 0.137 | 33.847 ± 0.181 | -0.039 ± 0.249 | -0.494 | 9 | 1 | not_detected |
| phaser-keys | 163.183 ± 1.858 | 161.999 ± 0.175 | -1.184 ± 1.841 | -2.033 | 9 | 1 | not_detected |
| eq-keys | 157.742 ± 4.628 | 157.499 ± 5.692 | -0.243 ± 1.120 | -0.6865 | 9 | 1 | not_detected |
| limiter-chords | 150.103 ± 1.733 | 149.078 ± 0.419 | -1.025 ± 1.870 | -1.733 | 9 | 1 | not_detected |
| chain-pad | 255.351 ± 3.539 | 255.321 ± 2.554 | -0.029 ± 4.556 | -0.02044 | 9 | 1 | not_detected |
| chain-lead | 64.527 ± 1.470 | 63.819 ± 0.199 | -0.709 ± 1.388 | -1.614 | 9 | 1 | not_detected |
| release-tail | 63.455 ± 0.258 | 63.559 ± 0.575 | 0.105 ± 0.600 | 0.5526 | 9 | 1 | not_detected |
| idle-pad | 3.377 ± 0.069 | 3.391 ± 0.083 | 0.014 ± 0.096 | 0.4544 | 9 | 1 | not_detected |
| auto-cutoff | 189.811 ± 9.263 | 184.793 ± 2.795 | -5.018 ± 10.222 | -1.552 | 9 | 1 | not_detected |
| auto-resonance | 205.136 ± 0.336 | 204.414 ± 0.366 | -0.722 ± 0.587 | -3.887 | 9 | 0.1329 | not_detected |
| auto-cutoff-amount | 249.478 ± 1.625 | 247.148 ± 1.306 | -2.330 ± 2.106 | -3.499 | 9 | 0.2358 | not_detected |
| auto-drive | 224.307 ± 3.062 | 219.868 ± 0.344 | -4.439 ± 3.050 | -4.603 | 9 | 0.04755 | faster |
| auto-mix | 217.621 ± 1.200 | 213.931 ± 1.025 | -3.691 ± 1.649 | -7.076 | 9 | 0.002268 | faster |
| auto-pan | 203.902 ± 2.515 | 202.301 ± 0.492 | -1.601 ± 2.212 | -2.289 | 9 | 1 | not_detected |
| auto-volume | 186.540 ± 0.367 | 186.736 ± 2.747 | 0.196 ± 2.670 | 0.2323 | 9 | 1 | not_detected |
| auto-width | 197.002 ± 0.492 | 196.795 ± 2.186 | -0.207 ± 1.874 | -0.3493 | 9 | 1 | not_detected |
| auto-phase-mod | 152.523 ± 1.260 | 159.897 ± 0.633 | 7.374 ± 1.460 | 15.98 | 9 | 2.605e-06 | slower |
| auto-pitch-bend | 79.922 ± 1.022 | 80.330 ± 2.948 | 0.408 ± 3.255 | 0.3964 | 9 | 1 | not_detected |
| auto-eq-frequency | 219.537 ± 5.614 | 216.982 ± 1.140 | -2.554 ± 5.769 | -1.4 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.661 ± 0.272 | 70.561 ± 0.492 | -0.101 ± 0.582 | -0.5466 | 9 | 1 | not_detected |
| auto-reverb-mix | 284.499 ± 4.650 | 280.474 ± 1.121 | -4.025 ± 4.873 | -2.611 | 9 | 0.9589 | not_detected |
| auto-chorus-depth | 277.754 ± 1.892 | 277.072 ± 2.972 | -0.682 ± 3.889 | -0.5546 | 9 | 1 | not_detected |
| auto-phaser-center | 208.496 ± 5.573 | 204.886 ± 1.062 | -3.610 ± 5.735 | -1.991 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.249 ± 0.991 | 222.224 ± 0.566 | -1.025 ± 0.513 | -6.32 | 9 | 0.005234 | faster |

03:08:44 UTCの測定末尾にWindows検証環境のPython importが重なった可能性がある。全ブロックを保存した予備比較であり、最終採用は隔離条件で別に検証する。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o08-bank-move/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o08-bank-move/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
