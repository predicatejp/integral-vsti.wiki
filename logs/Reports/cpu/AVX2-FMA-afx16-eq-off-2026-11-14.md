# AFX16: Off EQの単sample呼出しを省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：AVX2/FMAビルドでも残るOff EQへの無条件callを、Synthのenabled判定で省略する。

比較：`a01-avx2-fma` → `afx16-eq-off`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：1短縮・40差未検出・悪化0。短縮はAuto Mixの約1.13nsだけで、EQ Offの系列全体への効果を裏付けられないため採用しない。

有意短縮 1、差未検出 40、有意悪化 0。
変更後の最大ケース平均：282.569 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx16-eq-off/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.430 ± 0.231 | 18.396 ± 0.184 | -0.033 ± 0.286 | -0.3696 | 9 | 1 | not_detected |
| saw-bass | 35.857 ± 0.298 | 35.847 ± 0.290 | -0.010 ± 0.284 | -0.1117 | 9 | 1 | not_detected |
| triangle-pluck | 53.129 ± 2.287 | 52.018 ± 0.227 | -1.111 ± 2.303 | -1.525 | 9 | 1 | not_detected |
| square-lead | 27.851 ± 0.248 | 27.755 ± 0.264 | -0.096 ± 0.404 | -0.7531 | 9 | 1 | not_detected |
| saw-chords | 149.621 ± 0.293 | 149.781 ± 0.724 | 0.160 ± 0.745 | 0.6789 | 9 | 1 | not_detected |
| slow-pad | 230.153 ± 4.099 | 228.925 ± 0.361 | -1.228 ± 4.251 | -0.9135 | 9 | 1 | not_detected |
| three-osc-keys | 139.620 ± 0.244 | 139.609 ± 0.471 | -0.011 ± 0.571 | -0.06109 | 9 | 1 | not_detected |
| phase-mod-bell | 141.349 ± 0.302 | 141.509 ± 0.378 | 0.161 ± 0.457 | 1.113 | 9 | 1 | not_detected |
| portamento-lead | 36.700 ± 0.166 | 36.885 ± 0.366 | 0.185 ± 0.379 | 1.546 | 9 | 1 | not_detected |
| soft-bass | 43.685 ± 0.276 | 43.681 ± 0.342 | -0.005 ± 0.378 | -0.03979 | 9 | 1 | not_detected |
| hard-lead | 29.940 ± 0.237 | 30.011 ± 0.370 | 0.071 ± 0.534 | 0.4189 | 9 | 1 | not_detected |
| compressor-bass | 44.823 ± 0.185 | 44.909 ± 0.304 | 0.086 ± 0.328 | 0.8253 | 9 | 1 | not_detected |
| compressor-chords | 161.130 ± 0.897 | 161.731 ± 2.123 | 0.601 ± 2.475 | 0.7681 | 9 | 1 | not_detected |
| delay-lead | 31.138 ± 0.414 | 31.017 ± 0.261 | -0.121 ± 0.502 | -0.7646 | 9 | 1 | not_detected |
| ping-pong-keys | 145.529 ± 0.420 | 145.553 ± 0.329 | 0.024 ± 0.331 | 0.2277 | 9 | 1 | not_detected |
| reverb-pad | 238.593 ± 0.493 | 238.558 ± 0.399 | -0.035 ± 0.684 | -0.1616 | 9 | 1 | not_detected |
| chorus-pad | 235.342 ± 2.510 | 234.700 ± 0.397 | -0.642 ± 2.594 | -0.7827 | 9 | 1 | not_detected |
| flanger-lead | 33.927 ± 0.252 | 33.968 ± 0.206 | 0.041 ± 0.169 | 0.7652 | 9 | 1 | not_detected |
| phaser-keys | 162.386 ± 0.277 | 162.986 ± 2.068 | 0.600 ± 2.005 | 0.9466 | 9 | 1 | not_detected |
| eq-keys | 157.061 ± 1.660 | 156.378 ± 0.281 | -0.683 ± 1.560 | -1.385 | 9 | 1 | not_detected |
| limiter-chords | 149.539 ± 0.313 | 150.268 ± 2.537 | 0.729 ± 2.446 | 0.9418 | 9 | 1 | not_detected |
| chain-pad | 254.939 ± 0.706 | 254.708 ± 0.449 | -0.232 ± 1.024 | -0.715 | 9 | 1 | not_detected |
| chain-lead | 63.879 ± 0.271 | 64.170 ± 1.606 | 0.291 ± 1.804 | 0.5096 | 9 | 1 | not_detected |
| release-tail | 64.097 ± 0.849 | 63.568 ± 0.228 | -0.529 ± 0.843 | -1.984 | 9 | 1 | not_detected |
| idle-pad | 3.411 ± 0.088 | 3.361 ± 0.103 | -0.050 ± 0.132 | -1.193 | 9 | 1 | not_detected |
| auto-cutoff | 184.085 ± 0.310 | 183.876 ± 0.351 | -0.209 ± 0.497 | -1.329 | 9 | 1 | not_detected |
| auto-resonance | 205.914 ± 0.982 | 205.003 ± 1.080 | -0.912 ± 0.833 | -3.462 | 9 | 0.2853 | not_detected |
| auto-cutoff-amount | 250.718 ± 4.297 | 248.626 ± 1.310 | -2.092 ± 4.538 | -1.458 | 9 | 1 | not_detected |
| auto-drive | 223.798 ± 1.153 | 222.423 ± 1.395 | -1.375 ± 1.435 | -3.029 | 9 | 0.5282 | not_detected |
| auto-mix | 217.052 ± 0.218 | 215.920 ± 0.390 | -1.132 ± 0.438 | -8.165 | 9 | 0.0007707 | faster |
| auto-pan | 203.386 ± 1.462 | 202.905 ± 1.360 | -0.481 ± 2.174 | -0.7003 | 9 | 1 | not_detected |
| auto-volume | 186.871 ± 1.387 | 186.093 ± 0.275 | -0.779 ± 1.447 | -1.703 | 9 | 1 | not_detected |
| auto-width | 197.218 ± 0.878 | 197.756 ± 2.550 | 0.538 ± 1.947 | 0.8735 | 9 | 1 | not_detected |
| auto-phase-mod | 152.412 ± 1.181 | 151.996 ± 1.089 | -0.416 ± 1.659 | -0.7927 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.634 ± 0.436 | 79.081 ± 0.402 | -0.553 ± 0.543 | -3.222 | 9 | 0.4081 | not_detected |
| auto-eq-frequency | 217.967 ± 1.460 | 216.849 ± 0.361 | -1.118 ± 1.615 | -2.188 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.680 ± 0.337 | 70.743 ± 1.030 | 0.063 ± 1.049 | 0.1914 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.510 ± 0.379 | 282.569 ± 2.092 | 0.059 ± 2.126 | 0.08811 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.466 ± 0.493 | 276.435 ± 0.912 | -1.032 ± 1.048 | -3.114 | 9 | 0.4725 | not_detected |
| auto-phaser-center | 205.835 ± 1.371 | 205.318 ± 1.994 | -0.516 ± 2.552 | -0.64 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.481 ± 1.521 | 223.066 ± 0.678 | -0.415 ± 1.906 | -0.6884 | 9 | 1 | not_detected |

synth.rs +5/−1行。追加State/依存なし。現binaryで無条件callとsret領域を確認。以前の12h調査D2では差未検出だった案を、ISAを変えた現構成で再評価する。DSP/標準ハーネス167test合格。Off時のEQ stateは元の入口と同様に更新しない。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx16-eq-off/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx16-eq-off/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
