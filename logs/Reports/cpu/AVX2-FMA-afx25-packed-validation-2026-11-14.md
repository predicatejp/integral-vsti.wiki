# AFX25: フィルタ入力の4値並列検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：左右入力・Hz・レートの有限性判定を4lane比較へまとめる。

比較：`a01-avx2-fma` → `afx25-packed-validation`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：不採用。2短縮33差未検出6悪化。SNaN入力では浮動比較がinvalid flagを立てることも実測した。

有意短縮 2、差未検出 33、有意悪化 6。
変更後の最大ケース平均：286.635 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx25-packed-validation/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.368 ± 0.116 | 18.406 ± 0.231 | 0.038 ± 0.300 | 0.4041 | 9 | 1 | not_detected |
| saw-bass | 35.778 ± 0.227 | 35.285 ± 0.328 | -0.493 ± 0.292 | -5.344 | 9 | 0.0163 | faster |
| triangle-pluck | 51.868 ± 0.212 | 52.684 ± 0.192 | 0.815 ± 0.249 | 10.37 | 9 | 0.0001053 | slower |
| square-lead | 27.830 ± 0.316 | 28.034 ± 0.286 | 0.204 ± 0.418 | 1.543 | 9 | 1 | not_detected |
| saw-chords | 149.646 ± 0.482 | 150.364 ± 0.331 | 0.718 ± 0.681 | 3.336 | 9 | 0.2703 | not_detected |
| slow-pad | 229.225 ± 1.539 | 231.189 ± 4.747 | 1.964 ± 5.161 | 1.204 | 9 | 1 | not_detected |
| three-osc-keys | 139.618 ± 0.514 | 138.159 ± 0.513 | -1.458 ± 0.822 | -5.612 | 9 | 0.01185 | faster |
| phase-mod-bell | 141.692 ± 0.557 | 143.172 ± 0.535 | 1.481 ± 0.760 | 6.158 | 9 | 0.006182 | slower |
| portamento-lead | 36.976 ± 0.345 | 36.964 ± 0.161 | -0.012 ± 0.363 | -0.1086 | 9 | 1 | not_detected |
| soft-bass | 43.515 ± 0.177 | 43.187 ± 0.856 | -0.327 ± 0.912 | -1.134 | 9 | 1 | not_detected |
| hard-lead | 29.801 ± 0.161 | 30.106 ± 0.152 | 0.305 ± 0.182 | 5.312 | 9 | 0.01652 | slower |
| compressor-bass | 44.931 ± 0.253 | 44.400 ± 0.392 | -0.531 ± 0.560 | -3 | 9 | 0.4225 | not_detected |
| compressor-chords | 161.414 ± 0.925 | 162.574 ± 1.595 | 1.160 ± 1.883 | 1.949 | 9 | 1 | not_detected |
| delay-lead | 31.037 ± 0.152 | 31.296 ± 0.234 | 0.260 ± 0.296 | 2.771 | 9 | 0.5859 | not_detected |
| ping-pong-keys | 145.283 ± 0.326 | 146.983 ± 0.510 | 1.700 ± 0.701 | 7.666 | 9 | 0.001212 | slower |
| reverb-pad | 238.389 ± 0.224 | 239.586 ± 1.581 | 1.198 ± 1.698 | 2.23 | 9 | 1 | not_detected |
| chorus-pad | 235.102 ± 1.348 | 236.112 ± 1.821 | 1.010 ± 1.959 | 1.63 | 9 | 1 | not_detected |
| flanger-lead | 33.973 ± 0.201 | 34.332 ± 0.669 | 0.359 ± 0.631 | 1.801 | 9 | 1 | not_detected |
| phaser-keys | 162.600 ± 0.431 | 164.790 ± 4.104 | 2.190 ± 4.134 | 1.675 | 9 | 1 | not_detected |
| eq-keys | 156.581 ± 0.639 | 158.064 ± 1.941 | 1.483 ± 2.111 | 2.222 | 9 | 1 | not_detected |
| limiter-chords | 149.678 ± 0.268 | 150.716 ± 0.568 | 1.039 ± 0.475 | 6.918 | 9 | 0.002632 | slower |
| chain-pad | 254.877 ± 1.015 | 255.690 ± 1.164 | 0.813 ± 1.594 | 1.612 | 9 | 1 | not_detected |
| chain-lead | 63.830 ± 0.155 | 63.947 ± 0.216 | 0.118 ± 0.267 | 1.394 | 9 | 1 | not_detected |
| release-tail | 63.661 ± 0.285 | 63.739 ± 0.263 | 0.077 ± 0.400 | 0.6125 | 9 | 1 | not_detected |
| idle-pad | 3.425 ± 0.124 | 3.408 ± 0.082 | -0.017 ± 0.189 | -0.28 | 9 | 1 | not_detected |
| auto-cutoff | 184.113 ± 0.315 | 184.831 ± 0.962 | 0.718 ± 1.176 | 1.93 | 9 | 1 | not_detected |
| auto-resonance | 205.200 ± 0.678 | 204.692 ± 0.330 | -0.508 ± 0.890 | -1.807 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.957 ± 3.851 | 251.389 ± 1.156 | 1.432 ± 4.203 | 1.078 | 9 | 1 | not_detected |
| auto-drive | 223.375 ± 1.733 | 221.751 ± 0.618 | -1.624 ± 1.951 | -2.633 | 9 | 0.7079 | not_detected |
| auto-mix | 217.909 ± 1.854 | 216.775 ± 4.612 | -1.134 ± 5.296 | -0.6773 | 9 | 1 | not_detected |
| auto-pan | 203.344 ± 1.314 | 205.553 ± 2.677 | 2.209 ± 1.872 | 3.731 | 9 | 0.15 | not_detected |
| auto-volume | 188.732 ± 6.789 | 189.015 ± 1.599 | 0.283 ± 7.413 | 0.1207 | 9 | 1 | not_detected |
| auto-width | 197.190 ± 0.786 | 198.046 ± 0.379 | 0.857 ± 0.625 | 4.337 | 9 | 0.06223 | not_detected |
| auto-phase-mod | 153.016 ± 1.717 | 155.315 ± 1.242 | 2.299 ± 2.195 | 3.312 | 9 | 0.2714 | not_detected |
| auto-pitch-bend | 80.620 ± 2.985 | 79.167 ± 0.309 | -1.453 ± 3.073 | -1.495 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.536 ± 0.865 | 218.161 ± 0.855 | 0.625 ± 1.547 | 1.278 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.045 ± 0.483 | 71.518 ± 0.203 | 0.473 ± 0.496 | 3.016 | 9 | 0.4225 | not_detected |
| auto-reverb-mix | 283.118 ± 1.414 | 286.635 ± 4.999 | 3.517 ± 5.427 | 2.049 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.130 ± 0.442 | 280.764 ± 0.997 | 3.634 ± 0.989 | 11.61 | 9 | 4.168e-05 | slower |
| auto-phaser-center | 205.481 ± 0.330 | 205.793 ± 0.852 | 0.312 ± 0.774 | 1.276 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.331 ± 1.076 | 223.963 ± 0.828 | 0.632 ± 1.361 | 1.468 | 9 | 1 | not_detected |

[境界・乱数bit・FTZ/DAZの検証](AVX2-FMA-validation-precision-2026-11-14)。全11テスト成功。入力4値の並列化だけの差分で、通常のフィルタ数式は変更しない。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx25-packed-validation/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx25-packed-validation/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
