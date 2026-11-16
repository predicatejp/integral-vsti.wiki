# R05：エンベロープの区間長の除算削減

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：R02の時刻換算に加え、各線形区間の時間の逆数を保持してramp計算の除算を省く。

比較：`a01-avx2-fma` → `r05-envelope-segment-reciprocal`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：4短縮・37差未検出・0悪化。追加の音声条件で−80dBFSを超えるため、誤差条件を緩めた場合の候補として記録する。

有意短縮 4、差未検出 37、有意悪化 0。
変更後の最大ケース平均：282.628 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r05-envelope-segment-reciprocal/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.390 ± 0.232 | 18.213 ± 0.125 | -0.177 ± 0.217 | -2.581 | 9 | 0.9486 | not_detected |
| saw-bass | 35.682 ± 0.144 | 35.358 ± 0.903 | -0.324 ± 0.892 | -1.148 | 9 | 1 | not_detected |
| triangle-pluck | 52.524 ± 2.240 | 51.949 ± 0.235 | -0.576 ± 2.251 | -0.8087 | 9 | 1 | not_detected |
| square-lead | 27.894 ± 0.234 | 27.751 ± 0.262 | -0.143 ± 0.363 | -1.242 | 9 | 1 | not_detected |
| saw-chords | 149.769 ± 0.736 | 149.124 ± 0.238 | -0.645 ± 0.792 | -2.575 | 9 | 0.9486 | not_detected |
| slow-pad | 229.719 ± 2.172 | 228.500 ± 0.275 | -1.219 ± 2.176 | -1.771 | 9 | 1 | not_detected |
| three-osc-keys | 139.528 ± 0.261 | 139.556 ± 0.342 | 0.028 ± 0.438 | 0.2037 | 9 | 1 | not_detected |
| phase-mod-bell | 141.444 ± 0.386 | 140.777 ± 0.322 | -0.667 ± 0.627 | -3.365 | 9 | 0.308 | not_detected |
| portamento-lead | 36.920 ± 0.573 | 36.656 ± 0.142 | -0.264 ± 0.580 | -1.439 | 9 | 1 | not_detected |
| soft-bass | 43.438 ± 0.197 | 42.936 ± 0.216 | -0.502 ± 0.310 | -5.127 | 9 | 0.02428 | faster |
| hard-lead | 29.863 ± 0.194 | 30.059 ± 0.262 | 0.196 ± 0.323 | 1.923 | 9 | 1 | not_detected |
| compressor-bass | 44.949 ± 0.245 | 44.405 ± 0.232 | -0.544 ± 0.316 | -5.44 | 9 | 0.01644 | faster |
| compressor-chords | 161.746 ± 1.844 | 161.358 ± 1.851 | -0.388 ± 2.684 | -0.4575 | 9 | 1 | not_detected |
| delay-lead | 31.145 ± 0.390 | 31.032 ± 0.241 | -0.113 ± 0.289 | -1.23 | 9 | 1 | not_detected |
| ping-pong-keys | 145.268 ± 0.263 | 144.839 ± 0.277 | -0.429 ± 0.459 | -2.955 | 9 | 0.5628 | not_detected |
| reverb-pad | 238.455 ± 0.377 | 238.924 ± 2.147 | 0.468 ± 1.992 | 0.7437 | 9 | 1 | not_detected |
| chorus-pad | 234.796 ± 0.397 | 235.010 ± 1.411 | 0.214 ± 1.424 | 0.475 | 9 | 1 | not_detected |
| flanger-lead | 34.121 ± 0.593 | 34.255 ± 0.557 | 0.134 ± 0.328 | 1.29 | 9 | 1 | not_detected |
| phaser-keys | 162.556 ± 0.361 | 162.464 ± 0.890 | -0.093 ± 0.995 | -0.294 | 9 | 1 | not_detected |
| eq-keys | 156.708 ± 1.165 | 155.807 ± 0.342 | -0.900 ± 1.304 | -2.183 | 9 | 1 | not_detected |
| limiter-chords | 150.620 ± 2.292 | 148.994 ± 0.220 | -1.625 ± 2.241 | -2.294 | 9 | 1 | not_detected |
| chain-pad | 254.909 ± 1.473 | 255.673 ± 4.096 | 0.764 ± 2.678 | 0.9023 | 9 | 1 | not_detected |
| chain-lead | 64.057 ± 1.125 | 63.494 ± 0.171 | -0.563 ± 1.201 | -1.483 | 9 | 1 | not_detected |
| release-tail | 63.705 ± 0.422 | 63.645 ± 0.299 | -0.059 ± 0.617 | -0.3028 | 9 | 1 | not_detected |
| idle-pad | 3.402 ± 0.113 | 3.306 ± 0.081 | -0.096 ± 0.066 | -4.624 | 9 | 0.04738 | faster |
| auto-cutoff | 184.156 ± 0.477 | 184.019 ± 0.749 | -0.137 ± 0.975 | -0.4426 | 9 | 1 | not_detected |
| auto-resonance | 205.517 ± 0.851 | 204.854 ± 0.894 | -0.662 ± 1.346 | -1.556 | 9 | 1 | not_detected |
| auto-cutoff-amount | 248.935 ± 0.611 | 250.457 ± 1.428 | 1.523 ± 1.740 | 2.767 | 9 | 0.7437 | not_detected |
| auto-drive | 222.982 ± 0.509 | 220.163 ± 0.522 | -2.819 ± 0.760 | -11.73 | 9 | 3.83e-05 | faster |
| auto-mix | 217.285 ± 0.810 | 215.482 ± 2.179 | -1.804 ± 2.175 | -2.623 | 9 | 0.9137 | not_detected |
| auto-pan | 204.053 ± 2.628 | 203.700 ± 2.862 | -0.353 ± 0.770 | -1.448 | 9 | 1 | not_detected |
| auto-volume | 187.134 ± 1.725 | 186.861 ± 3.135 | -0.273 ± 3.814 | -0.2266 | 9 | 1 | not_detected |
| auto-width | 197.465 ± 0.817 | 196.541 ± 0.347 | -0.924 ± 0.892 | -3.274 | 9 | 0.3462 | not_detected |
| auto-phase-mod | 153.006 ± 1.888 | 154.655 ± 3.515 | 1.649 ± 4.290 | 1.216 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.408 ± 0.289 | 79.195 ± 0.269 | -0.213 ± 0.399 | -1.687 | 9 | 1 | not_detected |
| auto-eq-frequency | 218.549 ± 1.893 | 217.151 ± 0.810 | -1.398 ± 2.150 | -2.056 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.287 ± 1.032 | 71.300 ± 1.036 | 0.012 ± 1.512 | 0.02613 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.554 ± 0.452 | 282.628 ± 2.585 | 0.074 ± 2.641 | 0.08817 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.416 ± 0.401 | 276.748 ± 1.136 | -0.668 ± 1.333 | -1.586 | 9 | 1 | not_detected |
| auto-phaser-center | 205.897 ± 2.024 | 205.277 ± 0.757 | -0.620 ± 2.245 | -0.8739 | 9 | 1 | not_detected |
| auto-compressor-threshold | 224.335 ± 3.406 | 222.917 ± 0.765 | -1.417 ± 3.514 | -1.276 | 9 | 1 | not_detected |

全ケースを事前に固定し、10ブロックを完走してから判定する。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r05-envelope-segment-reciprocal/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r05-envelope-segment-reciprocal/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
