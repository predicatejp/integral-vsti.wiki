# D09：Limiter Enableの同値更新を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：Limiter以外のオートメーションでも、Enableの数値比較と同じboolの書込みが毎sample発生している。

比較：`d08-known-automation-mask` → `d09-limiter-update-guard`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：短縮0・39差未検出・2悪化。効果が得られず不採用。

有意短縮 0、差未検出 39、有意悪化 2。
変更後の最大ケース平均：263.172 ns／ステレオサンプル。200 ns以下は32/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d09-limiter-update-guard/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.301 ± 0.136 | 18.330 ± 0.129 | 0.029 ± 0.181 | 0.5051 | 9 | 1 | not_detected |
| saw-bass | 35.779 ± 0.253 | 35.809 ± 0.135 | 0.030 ± 0.214 | 0.4397 | 9 | 1 | not_detected |
| triangle-pluck | 52.019 ± 0.390 | 51.854 ± 0.225 | -0.165 ± 0.307 | -1.703 | 9 | 1 | not_detected |
| square-lead | 27.847 ± 0.248 | 27.565 ± 0.090 | -0.281 ± 0.212 | -4.199 | 9 | 0.09009 | not_detected |
| saw-chords | 149.709 ± 0.549 | 150.155 ± 0.268 | 0.446 ± 0.704 | 2.003 | 9 | 1 | not_detected |
| slow-pad | 229.475 ± 1.351 | 229.375 ± 0.553 | -0.100 ± 1.481 | -0.2144 | 9 | 1 | not_detected |
| three-osc-keys | 139.786 ± 0.713 | 139.807 ± 0.279 | 0.021 ± 0.808 | 0.08232 | 9 | 1 | not_detected |
| phase-mod-bell | 141.325 ± 0.276 | 141.425 ± 0.227 | 0.100 ± 0.276 | 1.151 | 9 | 1 | not_detected |
| portamento-lead | 36.986 ± 0.633 | 36.925 ± 0.572 | -0.062 ± 0.918 | -0.2119 | 9 | 1 | not_detected |
| soft-bass | 43.787 ± 0.266 | 43.579 ± 0.171 | -0.208 ± 0.295 | -2.226 | 9 | 1 | not_detected |
| hard-lead | 29.847 ± 0.103 | 29.851 ± 0.257 | 0.005 ± 0.309 | 0.04883 | 9 | 1 | not_detected |
| compressor-bass | 45.036 ± 0.367 | 44.935 ± 0.238 | -0.101 ± 0.466 | -0.6881 | 9 | 1 | not_detected |
| compressor-chords | 162.404 ± 4.088 | 161.855 ± 0.535 | -0.549 ± 4.111 | -0.4227 | 9 | 1 | not_detected |
| delay-lead | 31.047 ± 0.134 | 31.153 ± 0.208 | 0.107 ± 0.266 | 1.266 | 9 | 1 | not_detected |
| ping-pong-keys | 145.527 ± 0.505 | 145.477 ± 0.564 | -0.050 ± 0.776 | -0.2036 | 9 | 1 | not_detected |
| reverb-pad | 239.071 ± 1.129 | 238.964 ± 0.486 | -0.107 ± 1.424 | -0.2379 | 9 | 1 | not_detected |
| chorus-pad | 235.231 ± 1.497 | 236.220 ± 3.569 | 0.988 ± 3.933 | 0.7947 | 9 | 1 | not_detected |
| flanger-lead | 33.928 ± 0.193 | 34.344 ± 1.238 | 0.416 ± 1.280 | 1.026 | 9 | 1 | not_detected |
| phaser-keys | 162.401 ± 0.309 | 162.955 ± 0.309 | 0.554 ± 0.357 | 4.914 | 9 | 0.03325 | slower |
| eq-keys | 156.442 ± 0.375 | 158.133 ± 4.327 | 1.690 ± 4.548 | 1.175 | 9 | 1 | not_detected |
| limiter-chords | 149.504 ± 0.291 | 150.027 ± 0.282 | 0.522 ± 0.465 | 3.55 | 9 | 0.2363 | not_detected |
| chain-pad | 254.868 ± 0.419 | 255.181 ± 0.344 | 0.313 ± 0.545 | 1.815 | 9 | 1 | not_detected |
| chain-lead | 64.089 ± 0.967 | 63.790 ± 0.358 | -0.299 ± 1.016 | -0.93 | 9 | 1 | not_detected |
| release-tail | 64.182 ± 1.182 | 63.521 ± 0.276 | -0.661 ± 1.193 | -1.752 | 9 | 1 | not_detected |
| idle-pad | 3.409 ± 0.102 | 3.401 ± 0.105 | -0.008 ± 0.183 | -0.1322 | 9 | 1 | not_detected |
| auto-cutoff | 162.106 ± 0.767 | 162.608 ± 1.212 | 0.502 ± 1.402 | 1.132 | 9 | 1 | not_detected |
| auto-resonance | 182.197 ± 0.249 | 182.355 ± 0.588 | 0.157 ± 0.532 | 0.9338 | 9 | 1 | not_detected |
| auto-cutoff-amount | 230.050 ± 0.668 | 231.810 ± 3.944 | 1.760 ± 4.268 | 1.304 | 9 | 1 | not_detected |
| auto-drive | 203.998 ± 1.096 | 204.063 ± 0.601 | 0.065 ± 0.802 | 0.2551 | 9 | 1 | not_detected |
| auto-mix | 198.579 ± 0.960 | 198.240 ± 0.337 | -0.340 ± 1.097 | -0.9789 | 9 | 1 | not_detected |
| auto-pan | 182.368 ± 1.001 | 183.926 ± 1.978 | 1.558 ± 2.375 | 2.075 | 9 | 1 | not_detected |
| auto-volume | 166.032 ± 2.091 | 165.405 ± 1.014 | -0.627 ± 2.349 | -0.8436 | 9 | 1 | not_detected |
| auto-width | 176.563 ± 0.347 | 177.578 ± 0.312 | 1.014 ± 0.426 | 7.523 | 9 | 0.001478 | slower |
| auto-phase-mod | 132.655 ± 0.341 | 132.514 ± 0.391 | -0.141 ± 0.663 | -0.6727 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.250 ± 0.274 | 79.266 ± 0.468 | 0.016 ± 0.609 | 0.08297 | 9 | 1 | not_detected |
| auto-eq-frequency | 201.855 ± 2.413 | 199.279 ± 1.170 | -2.576 ± 2.776 | -2.934 | 9 | 0.616 | not_detected |
| auto-delay-feedback | 52.641 ± 0.330 | 53.638 ± 3.903 | 0.997 ± 3.943 | 0.7992 | 9 | 1 | not_detected |
| auto-reverb-mix | 263.189 ± 1.396 | 263.172 ± 0.996 | -0.017 ± 1.887 | -0.02815 | 9 | 1 | not_detected |
| auto-chorus-depth | 259.912 ± 3.658 | 258.243 ± 0.498 | -1.669 ± 3.661 | -1.442 | 9 | 1 | not_detected |
| auto-phaser-center | 184.586 ± 1.060 | 186.782 ± 5.100 | 2.197 ± 5.384 | 1.29 | 9 | 1 | not_detected |
| auto-compressor-threshold | 202.173 ± 0.281 | 203.078 ± 1.820 | 0.905 ± 1.890 | 1.514 | 9 | 1 | not_detected |

既存の数値変更maskでLimiter Enableを確認し、その値が変更されたときだけset_enabledを呼ぶ。本体の差分はguard2行（+3/−1行）。初期値はfalseでGUI初期値と一致し、prepare/resetはenabledを保持する。新しい状態は追加しない。

D08の既知候補mask版に対し、同じハーネス・AVX2/FMA設定で標準41ケース・10ブロックを比較する。既存のSynth/Limiterテストでレート変更、リセット、無関係設定変更、Limiter切替と遅延を検証した。

[検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d09-limiter-update-guard/preflight.json)、[実装差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d09-limiter-update-guard/after.patch)。

Phaser固定ケース +0.554ns、Width automation +1.014nsが有意悪化。音声は全41ケース一致した。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d09-limiter-update-guard/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d09-limiter-update-guard/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
