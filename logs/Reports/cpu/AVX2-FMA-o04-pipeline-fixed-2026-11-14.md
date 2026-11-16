# O04：固定設定の発振器を個別に呼び出す

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：固定設定のOsc2/3にも汎用7枠経路を使っているため、単発振器用の経路を使う。

比較：`a01-avx2-fma` → `o04-pipeline-fixed`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：2短縮・39差未検出・悪化0、固定PMは約141→93ns。製品には同じ退行をより小さい変更で解消するO14を採用し、この案は比較資料とする。

有意短縮 2、差未検出 39、有意悪化 0。
変更後の最大ケース平均：280.981 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o04-pipeline-fixed/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.387 ± 0.159 | 18.340 ± 0.156 | -0.047 ± 0.273 | -0.5387 | 9 | 1 | not_detected |
| saw-bass | 35.971 ± 0.390 | 35.830 ± 0.269 | -0.140 ± 0.536 | -0.828 | 9 | 1 | not_detected |
| triangle-pluck | 51.908 ± 0.207 | 52.327 ± 1.098 | 0.419 ± 1.148 | 1.154 | 9 | 1 | not_detected |
| square-lead | 27.673 ± 0.156 | 27.720 ± 0.304 | 0.047 ± 0.275 | 0.5409 | 9 | 1 | not_detected |
| saw-chords | 149.973 ± 1.070 | 151.243 ± 4.329 | 1.270 ± 3.952 | 1.016 | 9 | 1 | not_detected |
| slow-pad | 230.044 ± 4.208 | 228.720 ± 0.240 | -1.324 ± 4.208 | -0.9949 | 9 | 1 | not_detected |
| three-osc-keys | 139.708 ± 0.519 | 139.557 ± 0.332 | -0.151 ± 0.612 | -0.7791 | 9 | 1 | not_detected |
| phase-mod-bell | 141.491 ± 0.581 | 92.578 ± 0.652 | -48.912 ± 0.937 | -165.1 | 9 | 2.233e-15 | faster |
| portamento-lead | 36.722 ± 0.148 | 36.760 ± 0.233 | 0.038 ± 0.268 | 0.4528 | 9 | 1 | not_detected |
| soft-bass | 44.179 ± 1.999 | 43.694 ± 0.307 | -0.485 ± 1.991 | -0.77 | 9 | 1 | not_detected |
| hard-lead | 29.895 ± 0.245 | 29.881 ± 0.632 | -0.014 ± 0.725 | -0.06067 | 9 | 1 | not_detected |
| compressor-bass | 44.966 ± 0.277 | 44.946 ± 0.300 | -0.020 ± 0.366 | -0.1712 | 9 | 1 | not_detected |
| compressor-chords | 161.711 ± 2.316 | 160.964 ± 0.313 | -0.747 ± 2.366 | -0.9984 | 9 | 1 | not_detected |
| delay-lead | 31.085 ± 0.355 | 32.653 ± 5.140 | 1.568 ± 5.240 | 0.9466 | 9 | 1 | not_detected |
| ping-pong-keys | 145.277 ± 0.360 | 96.217 ± 0.346 | -49.060 ± 0.378 | -410.8 | 9 | 6.262e-19 | faster |
| reverb-pad | 238.225 ± 0.216 | 238.459 ± 0.277 | 0.235 ± 0.362 | 2.051 | 9 | 1 | not_detected |
| chorus-pad | 234.428 ± 0.144 | 234.932 ± 0.823 | 0.504 ± 0.896 | 1.78 | 9 | 1 | not_detected |
| flanger-lead | 34.285 ± 0.672 | 34.078 ± 0.524 | -0.207 ± 0.508 | -1.287 | 9 | 1 | not_detected |
| phaser-keys | 162.398 ± 0.697 | 162.701 ± 0.636 | 0.303 ± 1.081 | 0.8869 | 9 | 1 | not_detected |
| eq-keys | 156.205 ± 0.432 | 156.868 ± 2.012 | 0.663 ± 1.973 | 1.063 | 9 | 1 | not_detected |
| limiter-chords | 149.997 ± 1.866 | 150.028 ± 1.294 | 0.031 ± 2.466 | 0.03918 | 9 | 1 | not_detected |
| chain-pad | 254.242 ± 0.313 | 255.494 ± 2.403 | 1.252 ± 2.473 | 1.602 | 9 | 1 | not_detected |
| chain-lead | 63.930 ± 0.633 | 63.569 ± 0.240 | -0.361 ± 0.695 | -1.644 | 9 | 1 | not_detected |
| release-tail | 63.595 ± 0.372 | 63.615 ± 0.303 | 0.021 ± 0.460 | 0.1418 | 9 | 1 | not_detected |
| idle-pad | 3.295 ± 0.094 | 3.291 ± 0.080 | -0.004 ± 0.119 | -0.09943 | 9 | 1 | not_detected |
| auto-cutoff | 184.264 ± 0.599 | 184.504 ± 0.591 | 0.240 ± 0.734 | 1.033 | 9 | 1 | not_detected |
| auto-resonance | 205.925 ± 2.705 | 205.681 ± 2.582 | -0.244 ± 3.959 | -0.1952 | 9 | 1 | not_detected |
| auto-cutoff-amount | 250.162 ± 3.564 | 248.623 ± 0.583 | -1.539 ± 3.234 | -1.505 | 9 | 1 | not_detected |
| auto-drive | 223.160 ± 0.688 | 222.739 ± 1.566 | -0.421 ± 1.486 | -0.896 | 9 | 1 | not_detected |
| auto-mix | 217.146 ± 0.561 | 216.031 ± 1.086 | -1.115 ± 1.031 | -3.419 | 9 | 0.2903 | not_detected |
| auto-pan | 202.867 ± 0.577 | 204.841 ± 6.879 | 1.974 ± 7.199 | 0.8672 | 9 | 1 | not_detected |
| auto-volume | 186.358 ± 0.326 | 186.729 ± 0.601 | 0.370 ± 0.601 | 1.95 | 9 | 1 | not_detected |
| auto-width | 198.113 ± 2.733 | 197.011 ± 1.462 | -1.102 ± 3.322 | -1.049 | 9 | 1 | not_detected |
| auto-phase-mod | 152.835 ± 1.408 | 152.411 ± 0.318 | -0.424 ± 1.532 | -0.8763 | 9 | 1 | not_detected |
| auto-pitch-bend | 81.446 ± 5.761 | 79.341 ± 0.375 | -2.105 ± 5.845 | -1.139 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.908 ± 1.568 | 218.996 ± 5.994 | 1.089 ± 6.500 | 0.5297 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.820 ± 0.428 | 70.900 ± 0.930 | 0.079 ± 0.876 | 0.2869 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.957 ± 1.214 | 280.981 ± 1.126 | -1.976 ± 1.625 | -3.846 | 9 | 0.1534 | not_detected |
| auto-chorus-depth | 277.400 ± 0.862 | 276.450 ± 1.296 | -0.950 ± 1.641 | -1.83 | 9 | 1 | not_detected |
| auto-phaser-center | 205.775 ± 0.774 | 205.634 ± 1.173 | -0.141 ± 1.447 | -0.3076 | 9 | 1 | not_detected |
| auto-compressor-threshold | 224.208 ± 3.723 | 222.593 ± 0.471 | -1.616 ± 3.823 | -1.336 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o04-pipeline-fixed/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o04-pipeline-fixed/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
