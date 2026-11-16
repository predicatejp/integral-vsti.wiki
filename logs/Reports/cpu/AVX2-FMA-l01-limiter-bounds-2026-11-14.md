# l01-limiter-bounds

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：既に範囲が決まる内部値の検証または型変換を省略できるか調べる。

比較：`a01-avx2-fma` → `l01-limiter-bounds`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：短縮幅が小さく、意図した処理の改善を十分に裏付けられないため統合しない。

有意短縮 3、差未検出 38、有意悪化 0。
変更後の最大ケース平均：284.371 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/l01-limiter-bounds/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.299 ± 0.113 | 18.159 ± 0.158 | -0.140 ± 0.187 | -2.366 | 9 | 1 | not_detected |
| saw-bass | 35.760 ± 0.290 | 35.766 ± 0.257 | 0.006 ± 0.408 | 0.0437 | 9 | 1 | not_detected |
| triangle-pluck | 51.917 ± 0.209 | 52.516 ± 2.365 | 0.599 ± 2.374 | 0.7975 | 9 | 1 | not_detected |
| square-lead | 27.772 ± 0.221 | 27.344 ± 0.249 | -0.429 ± 0.357 | -3.795 | 9 | 0.1529 | not_detected |
| saw-chords | 149.762 ± 0.543 | 149.818 ± 1.471 | 0.056 ± 1.692 | 0.1044 | 9 | 1 | not_detected |
| slow-pad | 228.803 ± 0.390 | 228.422 ± 0.612 | -0.381 ± 0.809 | -1.489 | 9 | 1 | not_detected |
| three-osc-keys | 141.007 ± 4.220 | 139.202 ± 0.290 | -1.805 ± 4.111 | -1.388 | 9 | 1 | not_detected |
| phase-mod-bell | 141.404 ± 0.259 | 142.282 ± 3.707 | 0.877 ± 3.686 | 0.7526 | 9 | 1 | not_detected |
| portamento-lead | 36.863 ± 0.207 | 36.524 ± 0.148 | -0.339 ± 0.148 | -7.235 | 9 | 0.001957 | faster |
| soft-bass | 43.566 ± 0.307 | 44.546 ± 3.776 | 0.981 ± 3.590 | 0.8639 | 9 | 1 | not_detected |
| hard-lead | 29.921 ± 0.214 | 29.439 ± 0.109 | -0.482 ± 0.237 | -6.434 | 9 | 0.004693 | faster |
| compressor-bass | 44.944 ± 0.259 | 44.951 ± 0.260 | 0.007 ± 0.357 | 0.05989 | 9 | 1 | not_detected |
| compressor-chords | 161.160 ± 0.455 | 161.719 ± 1.646 | 0.559 ± 1.781 | 0.9921 | 9 | 1 | not_detected |
| delay-lead | 31.169 ± 0.655 | 30.704 ± 0.210 | -0.464 ± 0.704 | -2.087 | 9 | 1 | not_detected |
| ping-pong-keys | 145.764 ± 0.739 | 145.086 ± 0.409 | -0.678 ± 0.925 | -2.316 | 9 | 1 | not_detected |
| reverb-pad | 239.666 ± 3.526 | 237.990 ± 0.503 | -1.676 ± 3.644 | -1.455 | 9 | 1 | not_detected |
| chorus-pad | 234.690 ± 0.590 | 234.150 ± 0.280 | -0.541 ± 0.540 | -3.164 | 9 | 0.3902 | not_detected |
| flanger-lead | 33.936 ± 0.178 | 33.661 ± 0.216 | -0.275 ± 0.199 | -4.376 | 9 | 0.06769 | not_detected |
| phaser-keys | 162.535 ± 0.371 | 162.181 ± 0.266 | -0.354 ± 0.546 | -2.049 | 9 | 1 | not_detected |
| eq-keys | 157.030 ± 1.521 | 156.084 ± 0.429 | -0.945 ± 1.597 | -1.873 | 9 | 1 | not_detected |
| limiter-chords | 149.626 ± 0.298 | 150.522 ± 1.887 | 0.896 ± 2.069 | 1.369 | 9 | 1 | not_detected |
| chain-pad | 254.715 ± 0.357 | 254.096 ± 0.423 | -0.619 ± 0.627 | -3.122 | 9 | 0.4054 | not_detected |
| chain-lead | 63.822 ± 0.267 | 63.508 ± 0.400 | -0.315 ± 0.454 | -2.19 | 9 | 1 | not_detected |
| release-tail | 63.707 ± 0.356 | 63.251 ± 0.594 | -0.456 ± 0.821 | -1.757 | 9 | 1 | not_detected |
| idle-pad | 3.408 ± 0.055 | 3.525 ± 0.104 | 0.117 ± 0.114 | 3.238 | 9 | 0.3568 | not_detected |
| auto-cutoff | 184.617 ± 1.245 | 185.307 ± 1.528 | 0.690 ± 1.664 | 1.312 | 9 | 1 | not_detected |
| auto-resonance | 205.513 ± 0.937 | 205.093 ± 0.907 | -0.420 ± 1.135 | -1.17 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.358 ± 1.126 | 250.653 ± 0.384 | 1.295 ± 1.048 | 3.907 | 9 | 0.1326 | not_detected |
| auto-drive | 222.945 ± 0.441 | 221.252 ± 2.080 | -1.693 ± 2.167 | -2.47 | 9 | 1 | not_detected |
| auto-mix | 217.114 ± 0.357 | 214.959 ± 0.699 | -2.155 ± 0.666 | -10.23 | 9 | 0.0001217 | faster |
| auto-pan | 203.164 ± 0.643 | 205.236 ± 6.797 | 2.072 ± 6.774 | 0.9672 | 9 | 1 | not_detected |
| auto-volume | 187.961 ± 1.866 | 187.348 ± 1.204 | -0.613 ± 2.450 | -0.7919 | 9 | 1 | not_detected |
| auto-width | 197.430 ± 1.122 | 197.860 ± 1.574 | 0.430 ± 2.256 | 0.6028 | 9 | 1 | not_detected |
| auto-phase-mod | 152.567 ± 1.478 | 152.014 ± 0.896 | -0.553 ± 1.942 | -0.9005 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.671 ± 0.868 | 80.260 ± 5.224 | 0.589 ± 5.460 | 0.3411 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.546 ± 0.477 | 217.109 ± 1.603 | -0.437 ± 1.824 | -0.7574 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.121 ± 0.856 | 71.323 ± 1.250 | 0.202 ± 1.532 | 0.4166 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.767 ± 0.986 | 284.371 ± 4.508 | 1.604 ± 4.661 | 1.088 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.564 ± 1.277 | 278.210 ± 0.952 | 0.646 ± 1.644 | 1.242 | 9 | 1 | not_detected |
| auto-phaser-center | 206.290 ± 1.343 | 206.388 ± 2.441 | 0.099 ± 2.654 | 0.1179 | 9 | 1 | not_detected |
| auto-compressor-threshold | 225.100 ± 4.580 | 224.528 ± 2.532 | -0.571 ± 5.088 | -0.3551 | 9 | 1 | not_detected |

全41ケースの波形fingerprintは一致。変更量と安全性根拠を要する実装の追加に対して、速度効果を比較する。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/l01-limiter-bounds/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/l01-limiter-bounds/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
