# O13：音量処理の先頭加算

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：ユニゾン音の加算を最初の積で初期化し、ゼロへの初回加算を省く。

比較：`a01-avx2-fma` → `o13-volume-first`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：1短縮・40差未検出・悪化0。Three Osc Keysは約3.07ns短縮した。先頭のゼロ加算を省く比較資料として保持し、現C09の音量合成は既存の順序を維持する。

有意短縮 1、差未検出 40、有意悪化 0。
変更後の最大ケース平均：283.744 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o13-volume-first/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.407 ± 0.245 | 18.342 ± 0.164 | -0.065 ± 0.330 | -0.6202 | 9 | 1 | not_detected |
| saw-bass | 37.170 ± 3.652 | 35.395 ± 0.176 | -1.775 ± 3.680 | -1.525 | 9 | 1 | not_detected |
| triangle-pluck | 52.018 ± 0.344 | 51.627 ± 0.282 | -0.391 ± 0.487 | -2.536 | 9 | 1 | not_detected |
| square-lead | 27.698 ± 0.152 | 27.551 ± 0.216 | -0.146 ± 0.253 | -1.826 | 9 | 1 | not_detected |
| saw-chords | 149.635 ± 0.265 | 149.711 ± 0.316 | 0.075 ± 0.366 | 0.6494 | 9 | 1 | not_detected |
| slow-pad | 228.882 ± 0.323 | 229.334 ± 0.749 | 0.452 ± 0.902 | 1.584 | 9 | 1 | not_detected |
| three-osc-keys | 140.405 ± 1.571 | 137.331 ± 0.325 | -3.074 ± 1.481 | -6.565 | 9 | 0.00424 | faster |
| phase-mod-bell | 142.530 ± 3.820 | 141.584 ± 0.448 | -0.946 ± 3.977 | -0.7526 | 9 | 1 | not_detected |
| portamento-lead | 36.877 ± 0.360 | 36.666 ± 0.223 | -0.211 ± 0.488 | -1.368 | 9 | 1 | not_detected |
| soft-bass | 44.098 ± 1.103 | 43.235 ± 0.159 | -0.863 ± 1.074 | -2.542 | 9 | 1 | not_detected |
| hard-lead | 29.916 ± 0.308 | 29.605 ± 0.180 | -0.311 ± 0.389 | -2.53 | 9 | 1 | not_detected |
| compressor-bass | 45.111 ± 0.198 | 44.989 ± 0.286 | -0.122 ± 0.328 | -1.176 | 9 | 1 | not_detected |
| compressor-chords | 161.657 ± 1.200 | 161.383 ± 0.722 | -0.273 ± 1.284 | -0.6734 | 9 | 1 | not_detected |
| delay-lead | 31.178 ± 0.534 | 30.804 ± 0.173 | -0.373 ± 0.444 | -2.661 | 9 | 0.9101 | not_detected |
| ping-pong-keys | 145.354 ± 0.323 | 145.654 ± 0.353 | 0.300 ± 0.549 | 1.732 | 9 | 1 | not_detected |
| reverb-pad | 238.402 ± 0.315 | 240.094 ± 4.067 | 1.692 ± 4.150 | 1.289 | 9 | 1 | not_detected |
| chorus-pad | 236.495 ± 5.152 | 234.767 ± 0.285 | -1.727 ± 5.213 | -1.048 | 9 | 1 | not_detected |
| flanger-lead | 34.050 ± 0.235 | 33.748 ± 0.271 | -0.302 ± 0.384 | -2.487 | 9 | 1 | not_detected |
| phaser-keys | 162.400 ± 0.254 | 162.928 ± 0.456 | 0.529 ± 0.433 | 3.862 | 9 | 0.1496 | not_detected |
| eq-keys | 156.288 ± 0.277 | 156.444 ± 0.206 | 0.156 ± 0.282 | 1.746 | 9 | 1 | not_detected |
| limiter-chords | 149.673 ± 0.623 | 149.907 ± 0.715 | 0.234 ± 0.948 | 0.7821 | 9 | 1 | not_detected |
| chain-pad | 255.483 ± 1.704 | 254.943 ± 0.410 | -0.540 ± 1.743 | -0.9803 | 9 | 1 | not_detected |
| chain-lead | 63.763 ± 0.276 | 63.568 ± 0.300 | -0.194 ± 0.301 | -2.036 | 9 | 1 | not_detected |
| release-tail | 63.621 ± 0.326 | 63.457 ± 0.175 | -0.164 ± 0.295 | -1.758 | 9 | 1 | not_detected |
| idle-pad | 3.414 ± 0.099 | 3.414 ± 0.038 | 0.000 ± 0.108 | 0.005516 | 9 | 1 | not_detected |
| auto-cutoff | 184.271 ± 0.417 | 186.021 ± 3.175 | 1.751 ± 3.339 | 1.658 | 9 | 1 | not_detected |
| auto-resonance | 207.488 ± 5.028 | 206.107 ± 0.797 | -1.381 ± 5.224 | -0.836 | 9 | 1 | not_detected |
| auto-cutoff-amount | 250.376 ± 2.664 | 253.176 ± 1.400 | 2.800 ± 3.159 | 2.803 | 9 | 0.7629 | not_detected |
| auto-drive | 224.441 ± 4.870 | 224.472 ± 6.445 | 0.032 ± 5.470 | 0.01825 | 9 | 1 | not_detected |
| auto-mix | 217.550 ± 1.236 | 215.655 ± 0.260 | -1.894 ± 1.307 | -4.584 | 9 | 0.05282 | not_detected |
| auto-pan | 203.407 ± 1.165 | 203.982 ± 0.343 | 0.575 ± 1.251 | 1.454 | 9 | 1 | not_detected |
| auto-volume | 189.159 ± 5.720 | 188.935 ± 5.350 | -0.224 ± 8.471 | -0.08367 | 9 | 1 | not_detected |
| auto-width | 197.067 ± 0.302 | 198.299 ± 1.363 | 1.232 ± 1.430 | 2.725 | 9 | 0.8434 | not_detected |
| auto-phase-mod | 152.946 ± 1.083 | 154.686 ± 3.004 | 1.740 ± 3.401 | 1.617 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.632 ± 0.522 | 78.955 ± 0.519 | -0.678 ± 0.731 | -2.93 | 9 | 0.6369 | not_detected |
| auto-eq-frequency | 219.598 ± 6.400 | 218.015 ± 1.611 | -1.583 ± 6.916 | -0.724 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.166 ± 1.009 | 70.739 ± 0.617 | -0.427 ± 1.216 | -1.109 | 9 | 1 | not_detected |
| auto-reverb-mix | 283.308 ± 3.038 | 283.744 ± 5.522 | 0.436 ± 5.855 | 0.2355 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.623 ± 0.544 | 277.948 ± 1.030 | 0.325 ± 1.357 | 0.757 | 9 | 1 | not_detected |
| auto-phaser-center | 206.357 ± 2.057 | 206.316 ± 0.915 | -0.041 ± 2.605 | -0.05036 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.197 ± 0.688 | 224.528 ± 5.455 | 1.331 ± 5.089 | 0.8272 | 9 | 1 | not_detected |

全ケースを事前に固定し、10ブロックの全結果で判定した。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o13-volume-first/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o13-volume-first/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
