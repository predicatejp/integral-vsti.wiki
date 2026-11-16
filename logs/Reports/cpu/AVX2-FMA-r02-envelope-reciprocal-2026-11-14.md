# R02：エンベロープ時刻の除算削減

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：サンプル数からmsへの換算を、保持した1000/sample_rateとの乗算へ変える。

比較：`a01-avx2-fma` → `r02-envelope-reciprocal`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：6短縮・35差未検出・0悪化。追加の音声条件で−80dBFSを超えるため、誤差条件を緩めた場合の候補として記録する。

有意短縮 6、差未検出 35、有意悪化 0。
変更後の最大ケース平均：282.769 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r02-envelope-reciprocal/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.310 ± 0.125 | 18.295 ± 0.225 | -0.016 ± 0.292 | -0.1702 | 9 | 1 | not_detected |
| saw-bass | 35.685 ± 0.225 | 34.329 ± 0.195 | -1.356 ± 0.330 | -13.02 | 9 | 1.576e-05 | faster |
| triangle-pluck | 51.917 ± 0.133 | 52.072 ± 1.110 | 0.155 ± 1.126 | 0.4346 | 9 | 1 | not_detected |
| square-lead | 27.699 ± 0.147 | 27.550 ± 0.159 | -0.149 ± 0.223 | -2.106 | 9 | 1 | not_detected |
| saw-chords | 149.480 ± 0.399 | 149.248 ± 0.421 | -0.232 ± 0.474 | -1.544 | 9 | 1 | not_detected |
| slow-pad | 228.960 ± 0.895 | 228.331 ± 1.832 | -0.629 ± 2.032 | -0.9797 | 9 | 1 | not_detected |
| three-osc-keys | 140.411 ± 1.469 | 139.107 ± 0.343 | -1.304 ± 1.491 | -2.767 | 9 | 0.7654 | not_detected |
| phase-mod-bell | 141.266 ± 0.349 | 140.381 ± 0.298 | -0.885 ± 0.327 | -8.56 | 9 | 0.0004878 | faster |
| portamento-lead | 36.860 ± 0.282 | 36.824 ± 0.246 | -0.036 ± 0.365 | -0.3118 | 9 | 1 | not_detected |
| soft-bass | 43.492 ± 0.203 | 42.528 ± 0.433 | -0.964 ± 0.364 | -8.373 | 9 | 0.0005683 | faster |
| hard-lead | 29.863 ± 0.202 | 29.738 ± 0.235 | -0.125 ± 0.303 | -1.306 | 9 | 1 | not_detected |
| compressor-bass | 44.944 ± 0.225 | 43.690 ± 0.277 | -1.254 ± 0.364 | -10.91 | 9 | 6.732e-05 | faster |
| compressor-chords | 161.895 ± 2.081 | 161.189 ± 1.921 | -0.706 ± 2.925 | -0.7635 | 9 | 1 | not_detected |
| delay-lead | 30.976 ± 0.262 | 30.950 ± 0.308 | -0.026 ± 0.360 | -0.2309 | 9 | 1 | not_detected |
| ping-pong-keys | 145.571 ± 0.732 | 144.756 ± 0.578 | -0.815 ± 1.147 | -2.247 | 9 | 1 | not_detected |
| reverb-pad | 238.397 ± 0.455 | 237.418 ± 0.588 | -0.979 ± 0.666 | -4.653 | 9 | 0.04309 | faster |
| chorus-pad | 234.542 ± 0.142 | 233.575 ± 0.300 | -0.967 ± 0.270 | -11.32 | 9 | 5.062e-05 | faster |
| flanger-lead | 34.067 ± 0.340 | 33.771 ± 0.263 | -0.296 ± 0.454 | -2.061 | 9 | 1 | not_detected |
| phaser-keys | 162.631 ± 0.918 | 162.341 ± 0.632 | -0.290 ± 0.494 | -1.856 | 9 | 1 | not_detected |
| eq-keys | 156.255 ± 0.308 | 157.192 ± 2.538 | 0.936 ± 2.439 | 1.214 | 9 | 1 | not_detected |
| limiter-chords | 150.072 ± 0.965 | 149.203 ± 0.229 | -0.869 ± 1.002 | -2.742 | 9 | 0.7654 | not_detected |
| chain-pad | 260.592 ± 18.210 | 253.753 ± 0.552 | -6.838 ± 18.336 | -1.179 | 9 | 1 | not_detected |
| chain-lead | 64.082 ± 1.017 | 63.627 ± 0.345 | -0.455 ± 0.983 | -1.463 | 9 | 1 | not_detected |
| release-tail | 63.849 ± 0.482 | 63.455 ± 0.307 | -0.394 ± 0.607 | -2.056 | 9 | 1 | not_detected |
| idle-pad | 3.410 ± 0.156 | 3.377 ± 0.139 | -0.033 ± 0.203 | -0.5175 | 9 | 1 | not_detected |
| auto-cutoff | 184.106 ± 0.421 | 184.092 ± 0.392 | -0.015 ± 0.551 | -0.08526 | 9 | 1 | not_detected |
| auto-resonance | 206.267 ± 2.486 | 204.931 ± 0.659 | -1.336 ± 2.558 | -1.652 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.217 ± 1.270 | 248.464 ± 0.850 | -0.754 ± 1.552 | -1.536 | 9 | 1 | not_detected |
| auto-drive | 223.329 ± 0.700 | 222.058 ± 1.044 | -1.272 ± 1.495 | -2.69 | 9 | 0.7932 | not_detected |
| auto-mix | 217.338 ± 0.816 | 216.087 ± 1.113 | -1.251 ± 1.438 | -2.751 | 9 | 0.7654 | not_detected |
| auto-pan | 205.463 ± 5.830 | 204.609 ± 5.154 | -0.854 ± 8.512 | -0.3172 | 9 | 1 | not_detected |
| auto-volume | 186.639 ± 0.345 | 186.759 ± 0.385 | 0.120 ± 0.432 | 0.8778 | 9 | 1 | not_detected |
| auto-width | 198.395 ± 2.885 | 197.032 ± 1.118 | -1.363 ± 2.544 | -1.695 | 9 | 1 | not_detected |
| auto-phase-mod | 152.856 ± 1.433 | 152.733 ± 0.813 | -0.123 ± 1.817 | -0.2148 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.348 ± 0.559 | 79.435 ± 0.437 | 0.087 ± 0.554 | 0.4946 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.519 ± 0.370 | 217.417 ± 0.503 | -0.102 ± 0.593 | -0.5458 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.657 ± 0.272 | 71.409 ± 0.887 | 0.753 ± 0.892 | 2.667 | 9 | 0.7982 | not_detected |
| auto-reverb-mix | 284.478 ± 4.722 | 282.769 ± 1.707 | -1.709 ± 3.799 | -1.423 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.202 ± 0.325 | 278.289 ± 4.695 | 1.086 ± 4.714 | 0.7286 | 9 | 1 | not_detected |
| auto-phaser-center | 205.783 ± 1.076 | 205.494 ± 1.683 | -0.289 ± 1.988 | -0.4596 | 9 | 1 | not_detected |
| auto-compressor-threshold | 222.987 ± 0.562 | 222.868 ± 0.328 | -0.119 ± 0.684 | -0.549 | 9 | 1 | not_detected |

全ケースを事前に固定し、10ブロックを完走してから判定する。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r02-envelope-reciprocal/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r02-envelope-reciprocal/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
