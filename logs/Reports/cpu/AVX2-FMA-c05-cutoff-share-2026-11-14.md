# C05：Linuxのカットオフ倍率をVoice間で共用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：同一時刻に同じcentとなるVoiceのpowfを共用して単サンプル経路を短縮する。

比較：`c03-dispatch` → `c05-cutoff-share`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：5短縮、23差未検出、13悪化。Auto Cutoff Amountは22.41ns短縮するが、固定Padと他の自動化で悪化するため、この構成は採用しない。

有意短縮 5、差未検出 23、有意悪化 13。
変更後の最大ケース平均：242.479 ns／ステレオサンプル。200 ns以下は35/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/c05-cutoff-share/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 11.530 ± 0.150 | 11.536 ± 0.711 | 0.006 ± 0.744 | 0.02755 | 9 | 1 | not_detected |
| saw-bass | 34.788 ± 0.493 | 34.587 ± 0.118 | -0.200 ± 0.435 | -1.458 | 9 | 1 | not_detected |
| triangle-pluck | 48.773 ± 0.668 | 48.403 ± 0.352 | -0.370 ± 0.871 | -1.343 | 9 | 1 | not_detected |
| square-lead | 26.895 ± 0.131 | 27.331 ± 0.243 | 0.435 ± 0.305 | 4.509 | 9 | 0.03675 | slower |
| saw-chords | 141.652 ± 3.330 | 143.633 ± 0.152 | 1.981 ± 3.242 | 1.932 | 9 | 1 | not_detected |
| slow-pad | 212.606 ± 3.819 | 216.210 ± 3.612 | 3.604 ± 5.495 | 2.074 | 9 | 1 | not_detected |
| three-osc-keys | 128.505 ± 4.365 | 126.855 ± 0.397 | -1.651 ± 4.514 | -1.156 | 9 | 1 | not_detected |
| phase-mod-bell | 69.281 ± 0.399 | 69.379 ± 0.917 | 0.098 ± 0.929 | 0.3345 | 9 | 1 | not_detected |
| portamento-lead | 35.246 ± 0.309 | 35.573 ± 0.205 | 0.326 ± 0.399 | 2.582 | 9 | 0.5029 | not_detected |
| soft-bass | 42.625 ± 0.298 | 42.625 ± 0.255 | 0.000 ± 0.180 | 0.0008556 | 9 | 1 | not_detected |
| hard-lead | 29.062 ± 0.255 | 29.495 ± 0.127 | 0.433 ± 0.223 | 6.132 | 9 | 0.005174 | slower |
| compressor-bass | 43.857 ± 0.143 | 43.898 ± 0.176 | 0.041 ± 0.231 | 0.5597 | 9 | 1 | not_detected |
| compressor-chords | 152.145 ± 0.797 | 155.371 ± 0.574 | 3.226 ± 0.894 | 11.41 | 9 | 4.143e-05 | slower |
| delay-lead | 30.413 ± 0.677 | 30.578 ± 0.208 | 0.165 ± 0.792 | 0.6588 | 9 | 1 | not_detected |
| ping-pong-keys | 72.648 ± 0.284 | 72.832 ± 0.647 | 0.184 ± 0.770 | 0.7558 | 9 | 1 | not_detected |
| reverb-pad | 220.779 ± 0.322 | 225.930 ± 3.841 | 5.152 ± 3.782 | 4.308 | 9 | 0.04722 | slower |
| chorus-pad | 216.987 ± 0.354 | 221.119 ± 0.571 | 4.133 ± 0.480 | 27.23 | 9 | 2.411e-08 | slower |
| flanger-lead | 33.090 ± 0.180 | 33.492 ± 0.175 | 0.402 ± 0.215 | 5.926 | 9 | 0.006213 | slower |
| phaser-keys | 155.205 ± 4.951 | 156.417 ± 0.256 | 1.212 ± 5.090 | 0.7527 | 9 | 1 | not_detected |
| eq-keys | 147.193 ± 0.171 | 150.483 ± 0.558 | 3.290 ± 0.673 | 15.47 | 9 | 3.285e-06 | slower |
| limiter-chords | 142.029 ± 5.111 | 144.008 ± 0.515 | 1.979 ± 5.121 | 1.222 | 9 | 1 | not_detected |
| chain-pad | 237.767 ± 1.374 | 242.479 ± 3.389 | 4.712 ± 3.723 | 4.003 | 9 | 0.06817 | not_detected |
| chain-lead | 62.795 ± 0.208 | 63.571 ± 0.361 | 0.777 ± 0.269 | 9.126 | 9 | 0.000259 | slower |
| release-tail | 61.820 ± 0.281 | 62.427 ± 0.266 | 0.607 ± 0.243 | 7.889 | 9 | 0.0007918 | slower |
| idle-pad | 3.353 ± 0.035 | 3.366 ± 0.152 | 0.013 ± 0.158 | 0.2497 | 9 | 1 | not_detected |
| auto-cutoff | 151.734 ± 0.231 | 153.732 ± 0.474 | 1.999 ± 0.470 | 13.44 | 9 | 1.078e-05 | slower |
| auto-resonance | 171.725 ± 0.465 | 167.930 ± 0.718 | -3.795 ± 0.618 | -19.42 | 9 | 4.71e-07 | faster |
| auto-cutoff-amount | 220.070 ± 5.750 | 197.657 ± 0.728 | -22.412 ± 5.994 | -11.82 | 9 | 3.141e-05 | faster |
| auto-drive | 192.876 ± 1.450 | 196.413 ± 0.653 | 3.537 ± 1.638 | 6.828 | 9 | 0.002376 | slower |
| auto-mix | 186.569 ± 0.829 | 190.276 ± 0.664 | 3.707 ± 0.685 | 17.12 | 9 | 1.389e-06 | slower |
| auto-pan | 172.479 ± 1.349 | 175.500 ± 1.758 | 3.021 ± 2.253 | 4.24 | 9 | 0.05001 | not_detected |
| auto-volume | 155.677 ± 1.583 | 157.139 ± 0.657 | 1.462 ± 1.742 | 2.654 | 9 | 0.4738 | not_detected |
| auto-width | 166.399 ± 1.276 | 170.921 ± 5.145 | 4.522 ± 5.259 | 2.719 | 9 | 0.4493 | not_detected |
| auto-phase-mod | 128.690 ± 0.370 | 124.576 ± 2.364 | -4.114 ± 2.131 | -6.106 | 9 | 0.005174 | faster |
| auto-pitch-bend | 77.705 ± 0.408 | 78.504 ± 0.818 | 0.800 ± 0.823 | 3.072 | 9 | 0.2661 | not_detected |
| auto-eq-frequency | 189.193 ± 1.252 | 191.927 ± 1.564 | 2.734 ± 2.203 | 3.923 | 9 | 0.07335 | not_detected |
| auto-delay-feedback | 52.194 ± 1.425 | 52.289 ± 0.153 | 0.095 ± 1.493 | 0.201 | 9 | 1 | not_detected |
| auto-reverb-mix | 245.770 ± 2.423 | 241.760 ± 0.691 | -4.010 ± 2.575 | -4.924 | 9 | 0.02213 | faster |
| auto-chorus-depth | 241.134 ± 1.592 | 237.017 ± 0.267 | -4.118 ± 1.614 | -8.069 | 9 | 0.000682 | faster |
| auto-phaser-center | 175.389 ± 1.642 | 178.633 ± 7.033 | 3.244 ± 7.243 | 1.417 | 9 | 1 | not_detected |
| auto-compressor-threshold | 191.295 ± 0.362 | 196.728 ± 3.576 | 5.433 ± 3.654 | 4.701 | 9 | 0.02908 | slower |

C03 + V07。Reverb Pad +5.15ns、Chorus Pad +4.13ns、Auto Compressor +5.43ns。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/c05-cutoff-share/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/c05-cutoff-share/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
