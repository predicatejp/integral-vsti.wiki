# o24-sine-sign

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：命令セットと処理変更による生成時間の変化を測定する。

比較：`c01-oscillator` → `o24-sine-sign`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：不採用。0短縮37差未検出4悪化。1行の置換でもSine、Compressor Chords、Limiter Chords、Release Tailで悪化した。

有意短縮 0、差未検出 37、有意悪化 4。
変更後の最大ケース平均：266.086 ns／ステレオサンプル。200 ns以下は30/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o24-sine-sign/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 11.225 ± 0.158 | 11.862 ± 0.224 | 0.638 ± 0.324 | 6.225 | 9 | 0.006322 | slower |
| saw-bass | 34.712 ± 0.277 | 34.849 ± 0.222 | 0.137 ± 0.339 | 1.276 | 9 | 1 | not_detected |
| triangle-pluck | 49.521 ± 2.074 | 50.295 ± 6.485 | 0.773 ± 6.820 | 0.3586 | 9 | 1 | not_detected |
| square-lead | 26.690 ± 0.184 | 26.632 ± 0.255 | -0.058 ± 0.392 | -0.4695 | 9 | 1 | not_detected |
| saw-chords | 141.174 ± 4.898 | 142.020 ± 4.819 | 0.846 ± 7.156 | 0.374 | 9 | 1 | not_detected |
| slow-pad | 211.114 ± 0.574 | 211.280 ± 0.950 | 0.166 ± 1.249 | 0.4211 | 9 | 1 | not_detected |
| three-osc-keys | 127.265 ± 0.394 | 127.474 ± 1.414 | 0.209 ± 1.528 | 0.4323 | 9 | 1 | not_detected |
| phase-mod-bell | 69.280 ± 1.434 | 69.015 ± 0.460 | -0.265 ± 1.350 | -0.6212 | 9 | 1 | not_detected |
| portamento-lead | 34.922 ± 0.178 | 35.074 ± 0.305 | 0.153 ± 0.383 | 1.261 | 9 | 1 | not_detected |
| soft-bass | 42.723 ± 0.230 | 43.564 ± 3.333 | 0.841 ± 3.388 | 0.7846 | 9 | 1 | not_detected |
| hard-lead | 28.932 ± 0.525 | 28.773 ± 0.273 | -0.160 ± 0.578 | -0.8736 | 9 | 1 | not_detected |
| compressor-bass | 43.892 ± 0.274 | 45.077 ± 3.454 | 1.185 ± 3.255 | 1.151 | 9 | 1 | not_detected |
| compressor-chords | 150.940 ± 0.253 | 151.916 ± 0.597 | 0.976 ± 0.580 | 5.324 | 9 | 0.01865 | slower |
| delay-lead | 29.936 ± 0.218 | 30.076 ± 0.644 | 0.140 ± 0.607 | 0.7309 | 9 | 1 | not_detected |
| ping-pong-keys | 72.913 ± 0.456 | 73.249 ± 1.853 | 0.336 ± 1.918 | 0.5543 | 9 | 1 | not_detected |
| reverb-pad | 220.720 ± 0.869 | 220.766 ± 0.750 | 0.046 ± 1.316 | 0.1101 | 9 | 1 | not_detected |
| chorus-pad | 217.492 ± 1.378 | 216.944 ± 0.300 | -0.548 ± 1.334 | -1.3 | 9 | 1 | not_detected |
| flanger-lead | 32.787 ± 0.158 | 33.035 ± 0.238 | 0.248 ± 0.301 | 2.606 | 9 | 1 | not_detected |
| phaser-keys | 152.339 ± 0.319 | 155.021 ± 5.149 | 2.682 ± 5.166 | 1.642 | 9 | 1 | not_detected |
| eq-keys | 146.996 ± 1.519 | 148.636 ± 4.978 | 1.640 ± 5.226 | 0.9923 | 9 | 1 | not_detected |
| limiter-chords | 139.463 ± 0.195 | 140.240 ± 0.434 | 0.776 ± 0.443 | 5.546 | 9 | 0.01434 | slower |
| chain-pad | 236.944 ± 0.571 | 237.305 ± 0.941 | 0.360 ± 1.076 | 1.058 | 9 | 1 | not_detected |
| chain-lead | 62.793 ± 0.311 | 62.816 ± 0.296 | 0.023 ± 0.378 | 0.1916 | 9 | 1 | not_detected |
| release-tail | 61.587 ± 0.211 | 61.930 ± 0.228 | 0.343 ± 0.237 | 4.588 | 9 | 0.04988 | slower |
| idle-pad | 3.449 ± 0.101 | 3.462 ± 0.182 | 0.013 ± 0.250 | 0.1632 | 9 | 1 | not_detected |
| auto-cutoff | 176.880 ± 7.347 | 175.145 ± 1.678 | -1.735 ± 7.986 | -0.6871 | 9 | 1 | not_detected |
| auto-resonance | 193.996 ± 0.188 | 194.172 ± 0.749 | 0.176 ± 0.644 | 0.8637 | 9 | 1 | not_detected |
| auto-cutoff-amount | 238.006 ± 2.334 | 241.084 ± 11.203 | 3.079 ± 11.986 | 0.8122 | 9 | 1 | not_detected |
| auto-drive | 211.182 ± 0.731 | 210.863 ± 1.027 | -0.318 ± 1.261 | -0.7975 | 9 | 1 | not_detected |
| auto-mix | 206.661 ± 4.987 | 205.281 ± 1.810 | -1.381 ± 5.722 | -0.7631 | 9 | 1 | not_detected |
| auto-pan | 196.187 ± 8.232 | 193.358 ± 2.778 | -2.829 ± 9.210 | -0.9712 | 9 | 1 | not_detected |
| auto-volume | 177.094 ± 1.731 | 178.150 ± 6.488 | 1.056 ± 7.068 | 0.4724 | 9 | 1 | not_detected |
| auto-width | 186.919 ± 0.887 | 186.623 ± 0.693 | -0.296 ± 1.036 | -0.9051 | 9 | 1 | not_detected |
| auto-phase-mod | 148.862 ± 1.379 | 151.311 ± 10.174 | 2.449 ± 10.708 | 0.7231 | 9 | 1 | not_detected |
| auto-pitch-bend | 77.071 ± 0.326 | 77.700 ± 0.492 | 0.629 ± 0.675 | 2.949 | 9 | 0.6013 | not_detected |
| auto-eq-frequency | 211.529 ± 6.922 | 208.771 ± 1.391 | -2.758 ± 7.260 | -1.201 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.005 ± 0.372 | 70.018 ± 0.520 | 0.013 ± 0.692 | 0.06119 | 9 | 1 | not_detected |
| auto-reverb-mix | 263.355 ± 0.303 | 266.086 ± 5.008 | 2.731 ± 5.123 | 1.686 | 9 | 1 | not_detected |
| auto-chorus-depth | 259.221 ± 1.227 | 258.486 ± 0.382 | -0.735 ± 1.226 | -1.896 | 9 | 1 | not_detected |
| auto-phaser-center | 197.934 ± 4.125 | 195.613 ± 0.701 | -2.321 ± 4.355 | -1.685 | 9 | 1 | not_detected |
| auto-compressor-threshold | 213.264 ± 0.698 | 213.356 ± 0.786 | 0.092 ± 0.930 | 0.3125 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o24-sine-sign/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o24-sine-sign/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
