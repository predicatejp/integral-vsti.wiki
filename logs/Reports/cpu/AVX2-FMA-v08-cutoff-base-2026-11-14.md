# V08: ノート基準Cutoff積の設定時キャッシュ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：ノート周波数とCutoff倍率の積を毎サンプル再計算せず、設定変更時に保持して乗算1回を省く。

比較：`c03-dispatch` → `v08-cutoff-base`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：不採用。41ケース全てで有意差を検出せず、Voiceごとの状態追加に見合う短縮が得られなかった。

有意短縮 0、差未検出 41、有意悪化 0。
変更後の最大ケース平均：244.612 ns／ステレオサンプル。200 ns以下は34/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v08-cutoff-base/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 11.518 ± 0.151 | 12.151 ± 0.761 | 0.633 ± 0.824 | 2.431 | 9 | 1 | not_detected |
| saw-bass | 34.757 ± 0.197 | 34.697 ± 0.239 | -0.061 ± 0.300 | -0.6399 | 9 | 1 | not_detected |
| triangle-pluck | 48.678 ± 0.306 | 48.739 ± 0.259 | 0.061 ± 0.312 | 0.6165 | 9 | 1 | not_detected |
| square-lead | 26.819 ± 0.170 | 26.842 ± 0.236 | 0.022 ± 0.300 | 0.2365 | 9 | 1 | not_detected |
| saw-chords | 141.099 ± 1.670 | 139.999 ± 0.343 | -1.100 ± 1.740 | -1.999 | 9 | 1 | not_detected |
| slow-pad | 211.150 ± 0.283 | 211.722 ± 5.297 | 0.572 ± 5.357 | 0.3378 | 9 | 1 | not_detected |
| three-osc-keys | 127.231 ± 0.335 | 127.441 ± 0.632 | 0.211 ± 0.660 | 1.009 | 9 | 1 | not_detected |
| phase-mod-bell | 68.972 ± 0.319 | 68.931 ± 0.411 | -0.040 ± 0.552 | -0.2311 | 9 | 1 | not_detected |
| portamento-lead | 35.083 ± 0.208 | 35.186 ± 0.629 | 0.103 ± 0.760 | 0.4274 | 9 | 1 | not_detected |
| soft-bass | 43.802 ± 3.301 | 42.538 ± 0.275 | -1.264 ± 3.197 | -1.25 | 9 | 1 | not_detected |
| hard-lead | 28.936 ± 0.177 | 29.117 ± 0.769 | 0.181 ± 0.664 | 0.8625 | 9 | 1 | not_detected |
| compressor-bass | 43.794 ± 0.206 | 43.832 ± 0.246 | 0.038 ± 0.302 | 0.4033 | 9 | 1 | not_detected |
| compressor-chords | 152.050 ± 0.570 | 151.513 ± 0.469 | -0.537 ± 0.865 | -1.963 | 9 | 1 | not_detected |
| delay-lead | 30.125 ± 0.169 | 30.055 ± 0.324 | -0.070 ± 0.288 | -0.7668 | 9 | 1 | not_detected |
| ping-pong-keys | 72.619 ± 0.582 | 72.570 ± 0.345 | -0.049 ± 0.478 | -0.3271 | 9 | 1 | not_detected |
| reverb-pad | 221.454 ± 2.019 | 219.698 ± 0.608 | -1.756 ± 2.085 | -2.663 | 9 | 0.9852 | not_detected |
| chorus-pad | 217.304 ± 0.423 | 217.778 ± 5.455 | 0.474 ± 5.604 | 0.2674 | 9 | 1 | not_detected |
| flanger-lead | 33.095 ± 0.208 | 33.010 ± 0.255 | -0.086 ± 0.365 | -0.7405 | 9 | 1 | not_detected |
| phaser-keys | 153.482 ± 0.643 | 155.385 ± 7.293 | 1.904 ± 7.427 | 0.8106 | 9 | 1 | not_detected |
| eq-keys | 147.114 ± 0.175 | 149.131 ± 7.335 | 2.017 ± 7.360 | 0.8665 | 9 | 1 | not_detected |
| limiter-chords | 140.978 ± 1.090 | 139.961 ± 0.299 | -1.017 ± 1.191 | -2.7 | 9 | 0.951 | not_detected |
| chain-pad | 237.510 ± 1.395 | 235.730 ± 0.314 | -1.780 ± 1.513 | -3.721 | 9 | 0.1951 | not_detected |
| chain-lead | 62.957 ± 0.256 | 62.938 ± 0.311 | -0.019 ± 0.437 | -0.1368 | 9 | 1 | not_detected |
| release-tail | 62.924 ± 4.378 | 61.893 ± 0.338 | -1.031 ± 4.392 | -0.7425 | 9 | 1 | not_detected |
| idle-pad | 3.354 ± 0.195 | 3.344 ± 0.124 | -0.010 ± 0.192 | -0.1625 | 9 | 1 | not_detected |
| auto-cutoff | 151.628 ± 0.417 | 152.318 ± 2.654 | 0.690 ± 2.765 | 0.7893 | 9 | 1 | not_detected |
| auto-resonance | 171.750 ± 0.738 | 172.503 ± 2.119 | 0.753 ± 2.290 | 1.041 | 9 | 1 | not_detected |
| auto-cutoff-amount | 218.544 ± 1.997 | 217.844 ± 1.749 | -0.699 ± 2.889 | -0.7655 | 9 | 1 | not_detected |
| auto-drive | 192.726 ± 1.019 | 193.137 ± 0.561 | 0.411 ± 1.271 | 1.022 | 9 | 1 | not_detected |
| auto-mix | 186.331 ± 0.747 | 188.875 ± 4.838 | 2.544 ± 4.858 | 1.656 | 9 | 1 | not_detected |
| auto-pan | 173.443 ± 3.413 | 172.322 ± 0.652 | -1.121 ± 3.529 | -1.004 | 9 | 1 | not_detected |
| auto-volume | 157.255 ± 4.467 | 163.519 ± 29.023 | 6.265 ± 30.321 | 0.6534 | 9 | 1 | not_detected |
| auto-width | 166.534 ± 1.688 | 166.157 ± 0.646 | -0.377 ± 1.422 | -0.8381 | 9 | 1 | not_detected |
| auto-phase-mod | 128.593 ± 0.224 | 129.053 ± 0.347 | 0.460 ± 0.453 | 3.209 | 9 | 0.4268 | not_detected |
| auto-pitch-bend | 77.503 ± 0.326 | 77.617 ± 0.703 | 0.114 ± 0.755 | 0.4791 | 9 | 1 | not_detected |
| auto-eq-frequency | 189.611 ± 1.626 | 189.697 ± 0.886 | 0.086 ± 2.001 | 0.1365 | 9 | 1 | not_detected |
| auto-delay-feedback | 51.670 ± 0.334 | 51.602 ± 0.396 | -0.067 ± 0.364 | -0.5863 | 9 | 1 | not_detected |
| auto-reverb-mix | 246.552 ± 1.791 | 244.612 ± 2.775 | -1.940 ± 3.892 | -1.576 | 9 | 1 | not_detected |
| auto-chorus-depth | 242.259 ± 5.605 | 239.387 ± 0.702 | -2.872 ± 5.578 | -1.628 | 9 | 1 | not_detected |
| auto-phaser-center | 175.125 ± 0.942 | 180.293 ± 19.324 | 5.168 ± 18.471 | 0.8849 | 9 | 1 | not_detected |
| auto-compressor-threshold | 191.709 ± 0.714 | 191.287 ± 0.379 | -0.422 ± 0.909 | -1.468 | 9 | 1 | not_detected |

元の (frequency * ratio) * modulation と同じ演算順序を維持する。168件の単体試験に合格。C03との10ブロック対応比較。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v08-cutoff-base/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v08-cutoff-base/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
