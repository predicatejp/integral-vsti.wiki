# EQ設定の既知index換算

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：EQの各パラメーターが既知でも、index配列のループから汎用のcontrol_kind/control_to_plain呼出しが残る。

比較：`a01-avx2-fma` → `d02-eq-typed`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：全41ケースで差未検出。換算を固定化する追加変更の効果が得られず、不採用。

有意短縮 0、差未検出 41、有意悪化 0。
変更後の最大ケース平均：282.278 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d02-eq-typed/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.364 ± 0.235 | 18.395 ± 0.322 | 0.031 ± 0.382 | 0.2566 | 9 | 1 | not_detected |
| saw-bass | 36.363 ± 1.634 | 35.768 ± 0.162 | -0.595 ± 1.617 | -1.164 | 9 | 1 | not_detected |
| triangle-pluck | 52.049 ± 0.248 | 52.834 ± 2.274 | 0.785 ± 2.362 | 1.052 | 9 | 1 | not_detected |
| square-lead | 27.856 ± 0.155 | 27.818 ± 0.168 | -0.038 ± 0.187 | -0.6491 | 9 | 1 | not_detected |
| saw-chords | 149.663 ± 0.352 | 150.053 ± 0.796 | 0.390 ± 0.947 | 1.302 | 9 | 1 | not_detected |
| slow-pad | 228.936 ± 0.666 | 228.894 ± 0.361 | -0.042 ± 0.516 | -0.2557 | 9 | 1 | not_detected |
| three-osc-keys | 139.650 ± 0.297 | 139.804 ± 0.551 | 0.154 ± 0.665 | 0.7314 | 9 | 1 | not_detected |
| phase-mod-bell | 141.544 ± 0.502 | 143.644 ± 4.899 | 2.100 ± 4.553 | 1.459 | 9 | 1 | not_detected |
| portamento-lead | 36.908 ± 0.207 | 37.631 ± 1.992 | 0.723 ± 2.106 | 1.086 | 9 | 1 | not_detected |
| soft-bass | 43.734 ± 0.370 | 44.074 ± 0.276 | 0.340 ± 0.482 | 2.233 | 9 | 1 | not_detected |
| hard-lead | 29.886 ± 0.240 | 30.009 ± 0.308 | 0.123 ± 0.339 | 1.149 | 9 | 1 | not_detected |
| compressor-bass | 46.267 ± 3.594 | 46.551 ± 3.801 | 0.284 ± 4.691 | 0.1914 | 9 | 1 | not_detected |
| compressor-chords | 163.036 ± 4.489 | 162.572 ± 4.243 | -0.464 ± 6.635 | -0.2213 | 9 | 1 | not_detected |
| delay-lead | 31.062 ± 0.216 | 31.104 ± 0.183 | 0.042 ± 0.221 | 0.6026 | 9 | 1 | not_detected |
| ping-pong-keys | 145.470 ± 0.338 | 145.654 ± 0.604 | 0.184 ± 0.472 | 1.232 | 9 | 1 | not_detected |
| reverb-pad | 241.031 ± 5.098 | 239.141 ± 2.334 | -1.890 ± 5.857 | -1.021 | 9 | 1 | not_detected |
| chorus-pad | 236.420 ± 3.331 | 234.920 ± 0.341 | -1.501 ± 3.338 | -1.422 | 9 | 1 | not_detected |
| flanger-lead | 33.881 ± 0.170 | 33.932 ± 0.270 | 0.051 ± 0.306 | 0.5288 | 9 | 1 | not_detected |
| phaser-keys | 164.075 ± 4.391 | 162.707 ± 0.498 | -1.368 ± 4.292 | -1.008 | 9 | 1 | not_detected |
| eq-keys | 156.335 ± 0.211 | 156.446 ± 0.468 | 0.111 ± 0.593 | 0.5895 | 9 | 1 | not_detected |
| limiter-chords | 149.810 ± 0.453 | 149.656 ± 0.350 | -0.154 ± 0.384 | -1.264 | 9 | 1 | not_detected |
| chain-pad | 254.784 ± 0.317 | 255.757 ± 2.296 | 0.973 ± 2.210 | 1.392 | 9 | 1 | not_detected |
| chain-lead | 64.205 ± 1.455 | 64.007 ± 0.441 | -0.199 ± 1.467 | -0.4282 | 9 | 1 | not_detected |
| release-tail | 63.850 ± 0.386 | 63.659 ± 0.318 | -0.191 ± 0.432 | -1.399 | 9 | 1 | not_detected |
| idle-pad | 3.356 ± 0.056 | 3.380 ± 0.078 | 0.024 ± 0.104 | 0.7187 | 9 | 1 | not_detected |
| auto-cutoff | 184.192 ± 0.417 | 184.267 ± 0.478 | 0.075 ± 0.674 | 0.3521 | 9 | 1 | not_detected |
| auto-resonance | 206.674 ± 2.625 | 205.174 ± 0.409 | -1.500 ± 2.823 | -1.68 | 9 | 1 | not_detected |
| auto-cutoff-amount | 250.049 ± 3.526 | 251.684 ± 4.176 | 1.635 ± 1.809 | 2.858 | 9 | 0.7729 | not_detected |
| auto-drive | 223.598 ± 1.097 | 222.832 ± 0.339 | -0.766 ± 1.236 | -1.96 | 9 | 1 | not_detected |
| auto-mix | 217.463 ± 0.796 | 217.013 ± 0.849 | -0.450 ± 1.442 | -0.9879 | 9 | 1 | not_detected |
| auto-pan | 203.693 ± 2.462 | 202.666 ± 0.353 | -1.027 ± 2.565 | -1.266 | 9 | 1 | not_detected |
| auto-volume | 187.955 ± 2.833 | 186.905 ± 1.354 | -1.050 ± 3.250 | -1.022 | 9 | 1 | not_detected |
| auto-width | 199.838 ± 6.519 | 197.308 ± 0.943 | -2.530 ± 6.772 | -1.181 | 9 | 1 | not_detected |
| auto-phase-mod | 152.976 ± 1.468 | 154.735 ± 2.209 | 1.759 ± 3.104 | 1.792 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.682 ± 0.335 | 79.282 ± 0.431 | -0.400 ± 0.612 | -2.069 | 9 | 1 | not_detected |
| auto-eq-frequency | 219.118 ± 4.705 | 216.733 ± 1.063 | -2.384 ± 5.181 | -1.455 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.861 ± 0.330 | 71.272 ± 1.022 | 0.411 ± 0.991 | 1.311 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.432 ± 0.407 | 282.278 ± 0.886 | -0.154 ± 0.902 | -0.5383 | 9 | 1 | not_detected |
| auto-chorus-depth | 278.697 ± 4.603 | 277.545 ± 0.878 | -1.152 ± 4.855 | -0.7503 | 9 | 1 | not_detected |
| auto-phaser-center | 205.998 ± 1.408 | 206.434 ± 2.559 | 0.436 ± 3.026 | 0.4552 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.987 ± 1.960 | 222.990 ± 0.371 | -0.997 ± 2.003 | -1.575 | 9 | 1 | not_detected |

各fieldの本来のindexをplain_for<const INDEX>へ渡す。周波数・Gain・Qの数式と演算順序を維持し、他のcontrol範囲へ依存しない。

setter内のcontrol_kind call位置6→0、control_to_plain call位置47→40、静的命令1852→1836、stack参照238→220。Gain換算では呼出しを消し、周波数/Qでは既存powfを保つ。

Synth 21・Parameters 17・EQ 3のローカルテストが成功した。静的命令数は関数全体の合計であり、実行命令数・時間短縮を意味しない。

[ASM集計・テスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d02-eq-typed/preflight.json)、[変更差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d02-eq-typed/after.patch)。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d02-eq-typed/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d02-eq-typed/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
