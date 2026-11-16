# V05：Envelope更新と発振器生成の順序

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：サンプル値を取得した後のEnvelope更新を発振器処理より前へ移し、依存関係とレジスタ使用を変える。

比較：`a01-avx2-fma` → `v05-envelope-update-order`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：4短縮、34差未検出、3悪化。Bassは約4〜5ns短縮したが、3種の自動化は約2〜3ns悪化するため統合しない。

有意短縮 4、差未検出 34、有意悪化 3。
変更後の最大ケース平均：284.923 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v05-envelope-update-order/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.399 ± 0.195 | 18.608 ± 0.213 | 0.209 ± 0.340 | 1.939 | 9 | 1 | not_detected |
| saw-bass | 35.730 ± 0.178 | 31.210 ± 0.429 | -4.520 ± 0.445 | -32.13 | 9 | 5.393e-09 | faster |
| triangle-pluck | 51.982 ± 0.277 | 51.944 ± 0.287 | -0.038 ± 0.432 | -0.277 | 9 | 1 | not_detected |
| square-lead | 27.711 ± 0.162 | 27.436 ± 0.163 | -0.275 ± 0.221 | -3.929 | 9 | 0.1178 | not_detected |
| saw-chords | 151.213 ± 3.026 | 149.270 ± 0.339 | -1.943 ± 3.087 | -1.99 | 9 | 1 | not_detected |
| slow-pad | 229.619 ± 2.107 | 227.850 ± 0.527 | -1.768 ± 2.168 | -2.58 | 9 | 0.8018 | not_detected |
| three-osc-keys | 139.773 ± 0.409 | 139.436 ± 1.505 | -0.337 ± 1.585 | -0.6732 | 9 | 1 | not_detected |
| phase-mod-bell | 141.515 ± 0.338 | 141.760 ± 0.318 | 0.245 ± 0.533 | 1.456 | 9 | 1 | not_detected |
| portamento-lead | 36.739 ± 0.261 | 36.922 ± 0.691 | 0.183 ± 0.850 | 0.6818 | 9 | 1 | not_detected |
| soft-bass | 43.743 ± 0.202 | 38.782 ± 0.294 | -4.960 ± 0.374 | -41.94 | 9 | 5.095e-10 | faster |
| hard-lead | 29.747 ± 0.150 | 29.534 ± 0.224 | -0.213 ± 0.304 | -2.208 | 9 | 1 | not_detected |
| compressor-bass | 44.913 ± 0.212 | 40.565 ± 1.302 | -4.348 ± 1.343 | -10.24 | 9 | 0.0001118 | faster |
| compressor-chords | 161.202 ± 0.279 | 160.895 ± 0.299 | -0.306 ± 0.386 | -2.51 | 9 | 0.8656 | not_detected |
| delay-lead | 30.978 ± 0.206 | 31.139 ± 0.844 | 0.161 ± 0.874 | 0.5829 | 9 | 1 | not_detected |
| ping-pong-keys | 145.316 ± 0.340 | 145.834 ± 0.431 | 0.519 ± 0.544 | 3.013 | 9 | 0.4689 | not_detected |
| reverb-pad | 238.651 ± 0.573 | 237.756 ± 1.526 | -0.895 ± 1.746 | -1.621 | 9 | 1 | not_detected |
| chorus-pad | 234.928 ± 0.788 | 233.716 ± 0.298 | -1.212 ± 0.812 | -4.72 | 9 | 0.03812 | faster |
| flanger-lead | 33.976 ± 0.204 | 33.791 ± 0.251 | -0.185 ± 0.291 | -2.012 | 9 | 1 | not_detected |
| phaser-keys | 164.460 ± 4.458 | 162.339 ± 1.049 | -2.121 ± 4.205 | -1.596 | 9 | 1 | not_detected |
| eq-keys | 156.597 ± 1.119 | 155.961 ± 0.445 | -0.637 ± 1.280 | -1.573 | 9 | 1 | not_detected |
| limiter-chords | 149.963 ± 1.015 | 149.344 ± 0.232 | -0.619 ± 1.168 | -1.676 | 9 | 1 | not_detected |
| chain-pad | 254.992 ± 1.359 | 253.896 ± 0.733 | -1.096 ± 1.384 | -2.504 | 9 | 0.8656 | not_detected |
| chain-lead | 63.900 ± 0.478 | 63.516 ± 0.275 | -0.384 ± 0.451 | -2.689 | 9 | 0.696 | not_detected |
| release-tail | 63.718 ± 0.405 | 63.518 ± 0.375 | -0.200 ± 0.622 | -1.017 | 9 | 1 | not_detected |
| idle-pad | 3.454 ± 0.089 | 3.353 ± 0.034 | -0.102 ± 0.102 | -3.169 | 9 | 0.3755 | not_detected |
| auto-cutoff | 185.420 ± 2.948 | 185.297 ± 1.323 | -0.123 ± 3.191 | -0.1215 | 9 | 1 | not_detected |
| auto-resonance | 205.285 ± 0.645 | 205.924 ± 0.326 | 0.638 ± 0.678 | 2.98 | 9 | 0.4792 | not_detected |
| auto-cutoff-amount | 249.116 ± 1.220 | 250.037 ± 1.549 | 0.921 ± 2.136 | 1.364 | 9 | 1 | not_detected |
| auto-drive | 222.999 ± 0.562 | 224.207 ± 1.029 | 1.208 ± 1.293 | 2.953 | 9 | 0.4842 | not_detected |
| auto-mix | 217.387 ± 0.641 | 218.998 ± 2.506 | 1.611 ± 2.769 | 1.84 | 9 | 1 | not_detected |
| auto-pan | 205.244 ± 6.873 | 204.530 ± 1.902 | -0.713 ± 6.187 | -0.3645 | 9 | 1 | not_detected |
| auto-volume | 186.971 ± 1.082 | 187.576 ± 1.177 | 0.605 ± 1.667 | 1.148 | 9 | 1 | not_detected |
| auto-width | 198.943 ± 5.619 | 197.983 ± 0.455 | -0.960 ± 5.623 | -0.5398 | 9 | 1 | not_detected |
| auto-phase-mod | 153.083 ± 1.857 | 156.051 ± 0.786 | 2.969 ± 1.655 | 5.674 | 9 | 0.01095 | slower |
| auto-pitch-bend | 79.887 ± 0.680 | 80.363 ± 0.375 | 0.476 ± 0.703 | 2.14 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.581 ± 0.736 | 221.358 ± 6.472 | 3.777 ± 6.161 | 1.939 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.934 ± 0.406 | 74.215 ± 1.448 | 3.281 ± 1.386 | 7.484 | 9 | 0.001389 | slower |
| auto-reverb-mix | 285.252 ± 4.876 | 284.923 ± 1.439 | -0.328 ± 5.400 | -0.1923 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.794 ± 1.838 | 280.450 ± 2.100 | 2.656 ± 3.001 | 2.799 | 9 | 0.6016 | not_detected |
| auto-phaser-center | 205.795 ± 1.065 | 209.114 ± 6.362 | 3.318 ± 6.387 | 1.643 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.076 ± 0.583 | 225.164 ± 0.407 | 2.088 ± 0.622 | 10.62 | 9 | 8.426e-05 | slower |

activeと現在振幅を取得してから更新するため、同じサンプルに適用する値は維持する。Envelope/Voice/Synth/Filter試験成功。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v05-envelope-update-order/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v05-envelope-update-order/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
