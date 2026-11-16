# Filterの共用係数cacheと積分器の分離

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：4段分のうち3つが未使用の係数cacheを除き、各VoiceのFilter作業領域を小さくする。

比較：`a01-avx2-fma` → `afx22-filter-compact`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：cache縮小だけの構成は3短縮・36差未検出・2悪化で採用しない。Stereo配置とループ形を整えた後続AFX24を現C09へ採用した。

有意短縮 3、差未検出 36、有意悪化 2。
変更後の最大ケース平均：281.584 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-filter-compact/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.327 ± 0.188 | 18.347 ± 0.128 | 0.020 ± 0.212 | 0.2972 | 9 | 1 | not_detected |
| saw-bass | 35.710 ± 0.176 | 35.738 ± 0.216 | 0.028 ± 0.207 | 0.4218 | 9 | 1 | not_detected |
| triangle-pluck | 51.997 ± 0.236 | 51.830 ± 0.232 | -0.167 ± 0.311 | -1.701 | 9 | 1 | not_detected |
| square-lead | 27.828 ± 0.204 | 27.862 ± 0.248 | 0.034 ± 0.349 | 0.3125 | 9 | 1 | not_detected |
| saw-chords | 149.489 ± 0.303 | 149.936 ± 0.566 | 0.446 ± 0.608 | 2.319 | 9 | 1 | not_detected |
| slow-pad | 228.720 ± 0.708 | 229.413 ± 0.820 | 0.693 ± 1.125 | 1.948 | 9 | 1 | not_detected |
| three-osc-keys | 139.567 ± 0.243 | 139.178 ± 0.315 | -0.389 ± 0.431 | -2.854 | 9 | 0.6453 | not_detected |
| phase-mod-bell | 141.375 ± 0.350 | 141.131 ± 0.316 | -0.244 ± 0.328 | -2.358 | 9 | 1 | not_detected |
| portamento-lead | 37.039 ± 0.416 | 36.811 ± 0.179 | -0.228 ± 0.316 | -2.285 | 9 | 1 | not_detected |
| soft-bass | 43.705 ± 0.270 | 43.605 ± 0.198 | -0.100 ± 0.247 | -1.276 | 9 | 1 | not_detected |
| hard-lead | 29.906 ± 0.140 | 29.903 ± 0.163 | -0.004 ± 0.188 | -0.06039 | 9 | 1 | not_detected |
| compressor-bass | 44.948 ± 0.276 | 44.891 ± 0.171 | -0.058 ± 0.287 | -0.6375 | 9 | 1 | not_detected |
| compressor-chords | 161.580 ± 1.539 | 161.098 ± 0.377 | -0.482 ± 1.410 | -1.082 | 9 | 1 | not_detected |
| delay-lead | 31.077 ± 0.572 | 31.230 ± 0.344 | 0.153 ± 0.771 | 0.6284 | 9 | 1 | not_detected |
| ping-pong-keys | 145.369 ± 0.554 | 145.140 ± 0.387 | -0.228 ± 0.579 | -1.248 | 9 | 1 | not_detected |
| reverb-pad | 238.261 ± 0.336 | 238.897 ± 0.319 | 0.636 ± 0.445 | 4.516 | 9 | 0.05239 | not_detected |
| chorus-pad | 234.844 ± 1.107 | 235.731 ± 1.585 | 0.887 ± 0.551 | 5.092 | 9 | 0.02543 | slower |
| flanger-lead | 33.951 ± 0.169 | 34.068 ± 0.273 | 0.116 ± 0.362 | 1.017 | 9 | 1 | not_detected |
| phaser-keys | 162.535 ± 0.254 | 162.509 ± 0.588 | -0.026 ± 0.662 | -0.1223 | 9 | 1 | not_detected |
| eq-keys | 156.304 ± 0.332 | 156.331 ± 0.403 | 0.027 ± 0.381 | 0.2247 | 9 | 1 | not_detected |
| limiter-chords | 149.367 ± 0.270 | 149.383 ± 0.246 | 0.016 ± 0.322 | 0.1575 | 9 | 1 | not_detected |
| chain-pad | 254.452 ± 0.320 | 255.447 ± 0.381 | 0.996 ± 0.461 | 6.827 | 9 | 0.003143 | slower |
| chain-lead | 64.168 ± 0.786 | 63.903 ± 0.276 | -0.265 ± 0.767 | -1.091 | 9 | 1 | not_detected |
| release-tail | 63.383 ± 0.195 | 63.614 ± 0.303 | 0.231 ± 0.394 | 1.853 | 9 | 1 | not_detected |
| idle-pad | 3.371 ± 0.128 | 3.342 ± 0.102 | -0.029 ± 0.154 | -0.5953 | 9 | 1 | not_detected |
| auto-cutoff | 185.095 ± 2.330 | 183.635 ± 0.371 | -1.460 ± 2.454 | -1.882 | 9 | 1 | not_detected |
| auto-resonance | 205.561 ± 0.838 | 204.582 ± 0.736 | -0.979 ± 1.340 | -2.309 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.140 ± 1.184 | 247.633 ± 0.300 | -1.507 ± 1.015 | -4.697 | 9 | 0.04165 | faster |
| auto-drive | 223.098 ± 0.348 | 221.705 ± 0.655 | -1.392 ± 0.761 | -5.787 | 9 | 0.01056 | faster |
| auto-mix | 217.440 ± 0.751 | 216.139 ± 2.061 | -1.300 ± 2.096 | -1.962 | 9 | 1 | not_detected |
| auto-pan | 203.217 ± 1.770 | 201.795 ± 0.494 | -1.422 ± 1.875 | -2.399 | 9 | 1 | not_detected |
| auto-volume | 186.492 ± 0.545 | 186.820 ± 2.590 | 0.328 ± 2.857 | 0.363 | 9 | 1 | not_detected |
| auto-width | 197.358 ± 0.750 | 195.946 ± 0.441 | -1.412 ± 0.913 | -4.892 | 9 | 0.03256 | faster |
| auto-phase-mod | 152.014 ± 0.328 | 152.314 ± 0.610 | 0.300 ± 0.855 | 1.11 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.410 ± 0.373 | 79.468 ± 0.425 | 0.059 ± 0.702 | 0.2637 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.330 ± 0.373 | 217.322 ± 0.575 | -0.008 ± 0.623 | -0.04184 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.080 ± 1.288 | 72.095 ± 1.801 | 1.015 ± 2.180 | 1.472 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.470 ± 0.766 | 281.584 ± 0.392 | -0.886 ± 0.850 | -3.298 | 9 | 0.324 | not_detected |
| auto-chorus-depth | 277.251 ± 0.559 | 278.002 ± 2.512 | 0.751 ± 2.812 | 0.8448 | 9 | 1 | not_detected |
| auto-phaser-center | 206.419 ± 1.602 | 205.301 ± 0.452 | -1.119 ± 1.537 | -2.301 | 9 | 1 | not_detected |
| auto-compressor-threshold | 222.832 ± 0.624 | 224.309 ± 3.262 | 1.477 ± 3.547 | 1.317 | 9 | 1 | not_detected |

演算するSvfStageと係数を準備するSvfCoefficientCacheがそれぞれStateを所有する。単体Svfは両者を所有し従来の係数cacheを維持する。

Filter256→112B（−144B/Voice、32Voiceで−4.5KiB）、Svf64Bは同じ。

Filter270条件16,929,000frame、Svf45条件2,821,500sampleでbit一致。10単体テスト合格。

cgu1静的命令数はFilter360→360、Svf157→157。数学式と評価順は移動前と同じ。

本体と既存テスト内参照の調整を含め+68/−21行、依存0。

Chorus Pad +0.89ns、Chain Pad +1.00nsの有意悪化。AutoAmount−1.51ns、AutoDrive−1.39ns、AutoWidth−1.41nsは有意短縮。左右積分器をlane単位に並べる別案AFX23で、pack/scatter削減との組合せを比較する。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-filter-compact/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx22-filter-compact/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
