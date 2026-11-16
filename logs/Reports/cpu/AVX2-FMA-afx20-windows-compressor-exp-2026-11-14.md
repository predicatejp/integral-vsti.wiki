# CompressorのWindows exp換算（誤差目標外）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：Windowsのexp2呼出しを自然指数expへ変更した場合の処理時間と誤差を比較する。

比較：`a01-windows-avx2-fma` → `afx20-windows-compressor-exp`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Windows MSVC / Wine 11 on Linux、CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：誤差目標を満たさない別枠の速度比較。採用候補とは分離する。

有意短縮 4、差未検出 37、有意悪化 0。
変更後の最大ケース平均：285.430 ns／ステレオサンプル。200 ns以下は26/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx20-windows-compressor-exp/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 35.412 ± 2.799 | 37.129 ± 3.138 | 1.717 ± 4.521 | 1.201 | 9 | 1 | not_detected |
| saw-bass | 66.056 ± 0.395 | 65.922 ± 0.357 | -0.134 ± 0.530 | -0.7991 | 9 | 1 | not_detected |
| triangle-pluck | 53.008 ± 0.319 | 52.711 ± 0.374 | -0.296 ± 0.398 | -2.353 | 9 | 1 | not_detected |
| square-lead | 29.903 ± 1.434 | 31.187 ± 1.637 | 1.284 ± 2.424 | 1.674 | 9 | 1 | not_detected |
| saw-chords | 152.183 ± 0.282 | 152.211 ± 0.484 | 0.028 ± 0.687 | 0.1281 | 9 | 1 | not_detected |
| slow-pad | 232.399 ± 0.191 | 232.785 ± 0.394 | 0.386 ± 0.418 | 2.919 | 9 | 0.5969 | not_detected |
| three-osc-keys | 143.631 ± 2.635 | 145.829 ± 0.613 | 2.198 ± 2.686 | 2.587 | 9 | 0.9681 | not_detected |
| phase-mod-bell | 140.537 ± 0.246 | 140.412 ± 0.264 | -0.124 ± 0.310 | -1.265 | 9 | 1 | not_detected |
| portamento-lead | 37.156 ± 0.176 | 37.249 ± 0.262 | 0.093 ± 0.224 | 1.304 | 9 | 1 | not_detected |
| soft-bass | 74.353 ± 0.420 | 74.440 ± 0.332 | 0.087 ± 0.330 | 0.834 | 9 | 1 | not_detected |
| hard-lead | 30.733 ± 0.945 | 30.401 ± 0.223 | -0.332 ± 0.868 | -1.211 | 9 | 1 | not_detected |
| compressor-bass | 96.847 ± 0.312 | 76.797 ± 4.173 | -20.049 ± 4.275 | -14.83 | 9 | 4.73e-06 | faster |
| compressor-chords | 183.933 ± 0.573 | 163.512 ± 0.573 | -20.421 ± 0.564 | -114.4 | 9 | 6.195e-14 | faster |
| delay-lead | 31.900 ± 0.273 | 31.796 ± 0.207 | -0.104 ± 0.327 | -1.01 | 9 | 1 | not_detected |
| ping-pong-keys | 144.655 ± 0.367 | 144.619 ± 0.336 | -0.036 ± 0.507 | -0.2223 | 9 | 1 | not_detected |
| reverb-pad | 242.357 ± 0.173 | 242.549 ± 0.460 | 0.192 ± 0.521 | 1.164 | 9 | 1 | not_detected |
| chorus-pad | 239.056 ± 0.582 | 239.044 ± 0.776 | -0.012 ± 0.646 | -0.05734 | 9 | 1 | not_detected |
| flanger-lead | 36.502 ± 4.188 | 35.100 ± 0.166 | -1.402 ± 4.175 | -1.062 | 9 | 1 | not_detected |
| phaser-keys | 165.881 ± 0.394 | 165.453 ± 0.243 | -0.428 ± 0.389 | -3.476 | 9 | 0.2513 | not_detected |
| eq-keys | 159.141 ± 0.534 | 159.053 ± 0.832 | -0.088 ± 0.791 | -0.3506 | 9 | 1 | not_detected |
| limiter-chords | 152.065 ± 0.420 | 154.899 ± 1.892 | 2.834 ± 2.079 | 4.31 | 9 | 0.07254 | not_detected |
| chain-pad | 259.542 ± 0.999 | 259.717 ± 1.212 | 0.175 ± 1.641 | 0.3379 | 9 | 1 | not_detected |
| chain-lead | 87.303 ± 0.536 | 65.774 ± 0.348 | -21.530 ± 0.761 | -89.49 | 9 | 5.368e-13 | faster |
| release-tail | 64.674 ± 0.333 | 64.680 ± 0.206 | 0.006 ± 0.426 | 0.04408 | 9 | 1 | not_detected |
| idle-pad | 8.659 ± 2.153 | 7.943 ± 2.849 | -0.716 ± 4.042 | -0.5599 | 9 | 1 | not_detected |
| auto-cutoff | 188.887 ± 0.196 | 189.163 ± 0.272 | 0.277 ± 0.308 | 2.842 | 9 | 0.6575 | not_detected |
| auto-resonance | 202.962 ± 0.447 | 203.972 ± 2.525 | 1.011 ± 2.580 | 1.239 | 9 | 1 | not_detected |
| auto-cutoff-amount | 231.873 ± 0.670 | 231.680 ± 0.415 | -0.192 ± 0.885 | -0.6878 | 9 | 1 | not_detected |
| auto-drive | 240.294 ± 2.753 | 241.713 ± 5.101 | 1.419 ± 4.729 | 0.949 | 9 | 1 | not_detected |
| auto-mix | 224.660 ± 0.261 | 226.945 ± 5.024 | 2.286 ± 5.022 | 1.439 | 9 | 1 | not_detected |
| auto-pan | 210.750 ± 2.991 | 209.346 ± 0.365 | -1.404 ± 3.061 | -1.451 | 9 | 1 | not_detected |
| auto-volume | 192.973 ± 1.701 | 193.093 ± 0.909 | 0.120 ± 2.047 | 0.1856 | 9 | 1 | not_detected |
| auto-width | 203.282 ± 0.375 | 204.327 ± 2.097 | 1.045 ± 1.969 | 1.679 | 9 | 1 | not_detected |
| auto-phase-mod | 154.663 ± 5.249 | 153.094 ± 0.316 | -1.569 ± 5.198 | -0.9547 | 9 | 1 | not_detected |
| auto-pitch-bend | 105.767 ± 0.502 | 105.605 ± 0.347 | -0.162 ± 0.595 | -0.8597 | 9 | 1 | not_detected |
| auto-eq-frequency | 232.038 ± 0.152 | 232.931 ± 2.477 | 0.893 ± 2.400 | 1.177 | 9 | 1 | not_detected |
| auto-delay-feedback | 75.358 ± 0.431 | 75.138 ± 0.361 | -0.220 ± 0.621 | -1.117 | 9 | 1 | not_detected |
| auto-reverb-mix | 285.532 ± 1.445 | 285.430 ± 1.459 | -0.102 ± 2.255 | -0.1435 | 9 | 1 | not_detected |
| auto-chorus-depth | 279.180 ± 0.818 | 278.781 ± 0.980 | -0.398 ± 1.093 | -1.153 | 9 | 1 | not_detected |
| auto-phaser-center | 219.676 ± 0.474 | 219.894 ± 2.407 | 0.218 ± 2.633 | 0.2623 | 9 | 1 | not_detected |
| auto-compressor-threshold | 257.791 ± 0.479 | 238.662 ± 0.295 | -19.129 ± 0.621 | -97.42 | 9 | 2.567e-13 | faster |

同じ数学関数の基底変換でも丸め差が発生する。

128sampleの矩形波を2段Compressorへ通す反例では、1段目の最大差8.67e-18から2段目の絶対RMS差0.00642759（約−43.84dBFS）へ増幅した。

2段目の極小正Kneeで増幅される既存挙動は変更しない。

精度の詳細はAVX2-FMA-afx20-precision-2026-11-14を参照。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx20-windows-compressor-exp/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx20-windows-compressor-exp/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
