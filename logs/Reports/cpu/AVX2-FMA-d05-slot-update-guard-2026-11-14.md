# 開始済みFXの同じ末尾設定を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：開始済みのReverb/Chorus等の設定だけを変えた場合にも、末尾で同じkind/DistortionParametersを渡して再代入・初期化判定している。

比較：`a01-avx2-fma` → `d05-slot-update-guard`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：短縮0・38差未検出・3悪化。対象setterの省略が全体の速度改善に結び付かず、不採用。

有意短縮 0、差未検出 38、有意悪化 3。
変更後の最大ケース平均：283.999 ns／ステレオサンプル。200 ns以下は26/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d05-slot-update-guard/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.432 ± 0.164 | 18.386 ± 0.247 | -0.047 ± 0.342 | -0.4305 | 9 | 1 | not_detected |
| saw-bass | 35.681 ± 0.242 | 35.667 ± 0.147 | -0.013 ± 0.248 | -0.1685 | 9 | 1 | not_detected |
| triangle-pluck | 52.209 ± 1.204 | 51.956 ± 0.407 | -0.253 ± 1.277 | -0.6259 | 9 | 1 | not_detected |
| square-lead | 27.797 ± 0.253 | 27.660 ± 0.217 | -0.137 ± 0.352 | -1.229 | 9 | 1 | not_detected |
| saw-chords | 150.044 ± 1.233 | 150.098 ± 2.343 | 0.054 ± 2.526 | 0.06705 | 9 | 1 | not_detected |
| slow-pad | 230.051 ± 4.062 | 228.706 ± 0.438 | -1.345 ± 4.145 | -1.026 | 9 | 1 | not_detected |
| three-osc-keys | 139.437 ± 0.178 | 139.564 ± 0.450 | 0.127 ± 0.540 | 0.7407 | 9 | 1 | not_detected |
| phase-mod-bell | 141.272 ± 0.366 | 141.235 ± 0.233 | -0.037 ± 0.484 | -0.2424 | 9 | 1 | not_detected |
| portamento-lead | 36.774 ± 0.149 | 36.942 ± 0.581 | 0.168 ± 0.485 | 1.096 | 9 | 1 | not_detected |
| soft-bass | 43.654 ± 0.220 | 45.051 ± 4.085 | 1.397 ± 4.134 | 1.069 | 9 | 1 | not_detected |
| hard-lead | 29.905 ± 0.220 | 29.735 ± 0.131 | -0.170 ± 0.223 | -2.412 | 9 | 1 | not_detected |
| compressor-bass | 44.990 ± 0.271 | 44.930 ± 0.362 | -0.060 ± 0.372 | -0.5073 | 9 | 1 | not_detected |
| compressor-chords | 161.273 ± 0.603 | 161.132 ± 0.417 | -0.141 ± 0.909 | -0.4914 | 9 | 1 | not_detected |
| delay-lead | 31.083 ± 0.235 | 30.920 ± 0.178 | -0.164 ± 0.302 | -1.715 | 9 | 1 | not_detected |
| ping-pong-keys | 145.420 ± 0.565 | 145.434 ± 0.628 | 0.014 ± 0.935 | 0.04834 | 9 | 1 | not_detected |
| reverb-pad | 238.752 ± 1.040 | 238.426 ± 0.472 | -0.326 ± 0.925 | -1.115 | 9 | 1 | not_detected |
| chorus-pad | 234.690 ± 0.274 | 234.515 ± 0.561 | -0.176 ± 0.720 | -0.7728 | 9 | 1 | not_detected |
| flanger-lead | 33.884 ± 0.144 | 34.704 ± 2.688 | 0.820 ± 2.718 | 0.9536 | 9 | 1 | not_detected |
| phaser-keys | 162.397 ± 0.454 | 165.139 ± 5.969 | 2.742 ± 6.115 | 1.418 | 9 | 1 | not_detected |
| eq-keys | 156.352 ± 0.437 | 156.503 ± 0.961 | 0.151 ± 1.177 | 0.4069 | 9 | 1 | not_detected |
| limiter-chords | 149.608 ± 0.440 | 149.458 ± 0.249 | -0.150 ± 0.482 | -0.9836 | 9 | 1 | not_detected |
| chain-pad | 255.251 ± 1.965 | 255.161 ± 1.401 | -0.089 ± 2.578 | -0.1097 | 9 | 1 | not_detected |
| chain-lead | 63.882 ± 0.641 | 63.690 ± 0.289 | -0.192 ± 0.731 | -0.8321 | 9 | 1 | not_detected |
| release-tail | 63.713 ± 0.306 | 63.349 ± 0.260 | -0.364 ± 0.270 | -4.258 | 9 | 0.0805 | not_detected |
| idle-pad | 3.349 ± 0.160 | 3.360 ± 0.086 | 0.011 ± 0.155 | 0.2272 | 9 | 1 | not_detected |
| auto-cutoff | 184.257 ± 0.637 | 185.138 ± 0.554 | 0.881 ± 0.531 | 5.244 | 9 | 0.02075 | slower |
| auto-resonance | 205.304 ± 0.875 | 207.548 ± 7.122 | 2.243 ± 7.317 | 0.9696 | 9 | 1 | not_detected |
| auto-cutoff-amount | 250.698 ± 4.762 | 250.283 ± 2.146 | -0.415 ± 5.369 | -0.2445 | 9 | 1 | not_detected |
| auto-drive | 223.522 ± 1.228 | 222.783 ± 1.168 | -0.740 ± 1.348 | -1.734 | 9 | 1 | not_detected |
| auto-mix | 217.163 ± 0.557 | 218.318 ± 4.191 | 1.155 ± 4.244 | 0.8606 | 9 | 1 | not_detected |
| auto-pan | 203.124 ± 0.663 | 204.827 ± 3.470 | 1.703 ± 3.780 | 1.425 | 9 | 1 | not_detected |
| auto-volume | 186.660 ± 0.527 | 187.942 ± 0.468 | 1.281 ± 0.540 | 7.502 | 9 | 0.001511 | slower |
| auto-width | 196.924 ± 0.489 | 200.085 ± 3.110 | 3.161 ± 3.120 | 3.204 | 9 | 0.3982 | not_detected |
| auto-phase-mod | 152.549 ± 1.286 | 155.486 ± 1.671 | 2.937 ± 1.679 | 5.532 | 9 | 0.01459 | slower |
| auto-pitch-bend | 79.424 ± 0.241 | 79.567 ± 0.651 | 0.143 ± 0.836 | 0.5406 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.570 ± 0.918 | 220.426 ± 6.152 | 2.857 ± 6.399 | 1.412 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.798 ± 0.454 | 75.015 ± 8.928 | 4.217 ± 8.892 | 1.5 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.286 ± 0.303 | 283.999 ± 4.756 | 1.713 ± 4.842 | 1.118 | 9 | 1 | not_detected |
| auto-chorus-depth | 279.148 ± 4.556 | 277.649 ± 1.649 | -1.499 ± 5.185 | -0.9144 | 9 | 1 | not_detected |
| auto-phaser-center | 205.977 ± 1.464 | 206.012 ± 2.095 | 0.035 ± 2.969 | 0.03745 | 9 | 1 | not_detected |
| auto-compressor-threshold | 222.943 ± 0.331 | 224.433 ± 3.338 | 1.490 ± 3.052 | 1.544 | 9 | 1 | not_detected |

kind変更、Distortion設定変更、または開始前の場合だけ既存の末尾setterを呼ぶ。開始前のresetと種類変更時の初期化を維持し、各FX設定の更新順序も保つ。差分は+4/−1行、追加Stateなし。

Effects 10・Synth 21のローカルテストを通過。独立履歴、3サンプル遅延、0/短いブロック、スロット交換、種類・Clipper・テンポ・Mixの変更を検証する。

[ASM集計・テスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d05-slot-update-guard/preflight.json)、[変更差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d05-slot-update-guard/after.patch)。

生成ASMでは、開始済みでkind/Distortion設定が不変の場合、Gain・Mix・Clipper・padding・kindの6個のstoreとkind再比較を飛ばす。関数全体の静的命令は1633→1641、分岐168→174、stack200→216Bであり、経路の削減と追加guard費を実測で比較する。

auto Cutoff +0.881ns、Volume +1.281ns、Mod +2.937nsが有意悪化し、全音声は一致した。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d05-slot-update-guard/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d05-slot-update-guard/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
