# o19-f64-table-bounds

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：既に範囲が決まる内部値の検証または型変換を省略できるか調べる。

比較：`o09-f64-tables` → `o19-f64-table-bounds`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：短縮幅が小さく、意図した処理の改善を十分に裏付けられないため統合しない。

有意短縮 2、差未検出 39、有意悪化 0。
変更後の最大ケース平均：267.681 ns／ステレオサンプル。200 ns以下は30/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o19-f64-table-bounds/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.228 ± 0.087 | 18.244 ± 0.114 | 0.016 ± 0.161 | 0.3212 | 9 | 1 | not_detected |
| saw-bass | 35.548 ± 1.382 | 35.052 ± 0.222 | -0.496 ± 1.476 | -1.063 | 9 | 1 | not_detected |
| triangle-pluck | 50.573 ± 0.230 | 51.096 ± 1.358 | 0.523 ± 1.349 | 1.226 | 9 | 1 | not_detected |
| square-lead | 26.994 ± 0.240 | 26.994 ± 0.223 | -0.001 ± 0.286 | -0.006587 | 9 | 1 | not_detected |
| saw-chords | 140.896 ± 0.805 | 145.053 ± 10.049 | 4.157 ± 10.088 | 1.303 | 9 | 1 | not_detected |
| slow-pad | 213.300 ± 0.304 | 212.767 ± 0.397 | -0.533 ± 0.227 | -7.422 | 9 | 0.001644 | faster |
| three-osc-keys | 131.898 ± 0.468 | 131.441 ± 1.057 | -0.456 ± 1.098 | -1.314 | 9 | 1 | not_detected |
| phase-mod-bell | 141.640 ± 0.626 | 141.584 ± 0.212 | -0.057 ± 0.587 | -0.305 | 9 | 1 | not_detected |
| portamento-lead | 35.557 ± 0.134 | 35.484 ± 0.159 | -0.073 ± 0.173 | -1.333 | 9 | 1 | not_detected |
| soft-bass | 43.062 ± 0.309 | 43.086 ± 0.355 | 0.024 ± 0.518 | 0.1486 | 9 | 1 | not_detected |
| hard-lead | 28.981 ± 0.147 | 29.110 ± 0.297 | 0.129 ± 0.293 | 1.388 | 9 | 1 | not_detected |
| compressor-bass | 44.286 ± 0.205 | 44.354 ± 0.192 | 0.068 ± 0.257 | 0.838 | 9 | 1 | not_detected |
| compressor-chords | 152.207 ± 0.401 | 155.707 ± 10.094 | 3.500 ± 10.036 | 1.103 | 9 | 1 | not_detected |
| delay-lead | 30.136 ± 0.176 | 30.096 ± 0.200 | -0.040 ± 0.276 | -0.4531 | 9 | 1 | not_detected |
| ping-pong-keys | 145.589 ± 0.295 | 145.395 ± 0.231 | -0.194 ± 0.482 | -1.274 | 9 | 1 | not_detected |
| reverb-pad | 222.958 ± 0.503 | 224.091 ± 4.757 | 1.134 ± 4.881 | 0.7347 | 9 | 1 | not_detected |
| chorus-pad | 219.259 ± 0.371 | 218.499 ± 0.193 | -0.761 ± 0.404 | -5.957 | 9 | 0.008544 | faster |
| flanger-lead | 33.217 ± 0.282 | 33.163 ± 0.282 | -0.054 ± 0.341 | -0.4995 | 9 | 1 | not_detected |
| phaser-keys | 153.646 ± 0.456 | 154.033 ± 0.810 | 0.387 ± 1.106 | 1.106 | 9 | 1 | not_detected |
| eq-keys | 147.921 ± 1.540 | 147.740 ± 0.408 | -0.181 ± 1.552 | -0.3697 | 9 | 1 | not_detected |
| limiter-chords | 140.937 ± 0.848 | 141.145 ± 0.687 | 0.208 ± 1.186 | 0.5543 | 9 | 1 | not_detected |
| chain-pad | 239.340 ± 0.708 | 238.855 ± 1.092 | -0.484 ± 0.805 | -1.903 | 9 | 1 | not_detected |
| chain-lead | 63.058 ± 0.183 | 64.839 ± 5.648 | 1.781 ± 5.689 | 0.9901 | 9 | 1 | not_detected |
| release-tail | 62.114 ± 0.452 | 62.002 ± 0.356 | -0.113 ± 0.642 | -0.5544 | 9 | 1 | not_detected |
| idle-pad | 3.394 ± 0.066 | 3.414 ± 0.114 | 0.020 ± 0.147 | 0.4335 | 9 | 1 | not_detected |
| auto-cutoff | 175.683 ± 0.423 | 176.324 ± 2.293 | 0.641 ± 2.163 | 0.9377 | 9 | 1 | not_detected |
| auto-resonance | 197.721 ± 3.984 | 195.735 ± 0.665 | -1.986 ± 3.759 | -1.671 | 9 | 1 | not_detected |
| auto-cutoff-amount | 238.495 ± 1.154 | 237.396 ± 0.394 | -1.099 ± 1.436 | -2.419 | 9 | 1 | not_detected |
| auto-drive | 212.727 ± 0.382 | 211.453 ± 0.620 | -1.274 ± 0.877 | -4.594 | 9 | 0.05074 | not_detected |
| auto-mix | 206.326 ± 1.280 | 205.534 ± 1.003 | -0.792 ± 1.374 | -1.822 | 9 | 1 | not_detected |
| auto-pan | 194.914 ± 1.175 | 194.462 ± 2.329 | -0.452 ± 2.974 | -0.4809 | 9 | 1 | not_detected |
| auto-volume | 178.116 ± 0.500 | 181.398 ± 12.843 | 3.281 ± 12.975 | 0.7997 | 9 | 1 | not_detected |
| auto-width | 188.940 ± 1.304 | 188.618 ± 1.497 | -0.322 ± 2.313 | -0.4403 | 9 | 1 | not_detected |
| auto-phase-mod | 153.543 ± 2.027 | 152.469 ± 1.156 | -1.074 ± 1.507 | -2.253 | 9 | 1 | not_detected |
| auto-pitch-bend | 77.772 ± 0.421 | 77.495 ± 0.944 | -0.276 ± 0.979 | -0.8931 | 9 | 1 | not_detected |
| auto-eq-frequency | 209.913 ± 0.749 | 209.469 ± 0.482 | -0.444 ± 0.843 | -1.664 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.391 ± 1.122 | 70.763 ± 0.266 | -0.628 ± 1.208 | -1.643 | 9 | 1 | not_detected |
| auto-reverb-mix | 266.701 ± 3.347 | 267.681 ± 7.458 | 0.980 ± 8.389 | 0.3693 | 9 | 1 | not_detected |
| auto-chorus-depth | 260.727 ± 0.626 | 261.705 ± 2.721 | 0.978 ± 2.762 | 1.119 | 9 | 1 | not_detected |
| auto-phaser-center | 198.202 ± 2.299 | 197.423 ± 1.690 | -0.779 ± 2.802 | -0.8787 | 9 | 1 | not_detected |
| auto-compressor-threshold | 216.099 ± 4.467 | 214.129 ± 0.712 | -1.970 ± 4.338 | -1.436 | 9 | 1 | not_detected |

全41ケースの波形fingerprintは一致。変更量と安全性根拠を要する実装の追加に対して、速度効果を比較する。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o19-f64-table-bounds/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o19-f64-table-bounds/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
