# Synthの既知パラメーター換算を特殊化する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：Master Volume/Cutoff Amount/Resonance/Pitch等のindexが既知でも、汎用の換算関数へのcallが残る。

比較：`a01-avx2-fma` → `d04-known-controls`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：2短縮・39差未検出・悪化0。既知項目の換算展開による短縮は限定的で、この追加変更は採用しない。

有意短縮 2、差未検出 39、有意悪化 0。
変更後の最大ケース平均：281.048 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d04-known-controls/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.426 ± 0.138 | 18.250 ± 0.155 | -0.176 ± 0.216 | -2.576 | 9 | 1 | not_detected |
| saw-bass | 35.796 ± 0.220 | 35.727 ± 0.184 | -0.069 ± 0.311 | -0.7037 | 9 | 1 | not_detected |
| triangle-pluck | 52.162 ± 0.259 | 52.149 ± 0.358 | -0.013 ± 0.478 | -0.08354 | 9 | 1 | not_detected |
| square-lead | 28.245 ± 1.082 | 27.718 ± 0.087 | -0.527 ± 1.129 | -1.476 | 9 | 1 | not_detected |
| saw-chords | 150.330 ± 1.954 | 150.641 ± 4.425 | 0.311 ± 5.156 | 0.1907 | 9 | 1 | not_detected |
| slow-pad | 228.822 ± 0.168 | 229.319 ± 1.930 | 0.497 ± 1.826 | 0.8609 | 9 | 1 | not_detected |
| three-osc-keys | 139.729 ± 0.403 | 141.159 ± 4.226 | 1.430 ± 4.292 | 1.054 | 9 | 1 | not_detected |
| phase-mod-bell | 141.116 ± 0.249 | 141.430 ± 0.228 | 0.314 ± 0.302 | 3.289 | 9 | 0.357 | not_detected |
| portamento-lead | 36.760 ± 0.293 | 36.873 ± 0.363 | 0.113 ± 0.504 | 0.7106 | 9 | 1 | not_detected |
| soft-bass | 44.765 ± 3.614 | 43.692 ± 0.131 | -1.073 ± 3.626 | -0.9361 | 9 | 1 | not_detected |
| hard-lead | 29.976 ± 0.286 | 30.176 ± 0.223 | 0.200 ± 0.443 | 1.427 | 9 | 1 | not_detected |
| compressor-bass | 45.176 ± 0.883 | 45.108 ± 0.374 | -0.068 ± 0.972 | -0.2206 | 9 | 1 | not_detected |
| compressor-chords | 161.577 ± 1.161 | 160.855 ± 0.354 | -0.722 ± 1.223 | -1.867 | 9 | 1 | not_detected |
| delay-lead | 31.062 ± 0.256 | 30.937 ± 0.187 | -0.125 ± 0.349 | -1.135 | 9 | 1 | not_detected |
| ping-pong-keys | 145.223 ± 0.251 | 146.530 ± 3.595 | 1.307 ± 3.616 | 1.143 | 9 | 1 | not_detected |
| reverb-pad | 238.474 ± 0.388 | 238.552 ± 0.400 | 0.079 ± 0.658 | 0.3777 | 9 | 1 | not_detected |
| chorus-pad | 235.771 ± 2.521 | 234.614 ± 0.351 | -1.157 ± 2.682 | -1.364 | 9 | 1 | not_detected |
| flanger-lead | 34.175 ± 0.704 | 34.010 ± 0.251 | -0.165 ± 0.649 | -0.8045 | 9 | 1 | not_detected |
| phaser-keys | 162.609 ± 0.448 | 162.263 ± 0.509 | -0.345 ± 0.544 | -2.008 | 9 | 1 | not_detected |
| eq-keys | 156.211 ± 0.385 | 156.961 ± 2.421 | 0.750 ± 2.312 | 1.025 | 9 | 1 | not_detected |
| limiter-chords | 150.009 ± 0.932 | 149.402 ± 0.343 | -0.606 ± 1.027 | -1.867 | 9 | 1 | not_detected |
| chain-pad | 254.810 ± 0.486 | 255.675 ± 2.347 | 0.865 ± 2.557 | 1.07 | 9 | 1 | not_detected |
| chain-lead | 63.845 ± 0.341 | 64.161 ± 0.309 | 0.316 ± 0.506 | 1.97 | 9 | 1 | not_detected |
| release-tail | 63.819 ± 0.325 | 63.821 ± 0.506 | 0.002 ± 0.396 | 0.01675 | 9 | 1 | not_detected |
| idle-pad | 3.388 ± 0.111 | 3.342 ± 0.068 | -0.046 ± 0.119 | -1.23 | 9 | 1 | not_detected |
| auto-cutoff | 184.461 ± 1.279 | 183.562 ± 0.234 | -0.900 ± 1.317 | -2.16 | 9 | 1 | not_detected |
| auto-resonance | 215.656 ± 32.056 | 203.774 ± 0.551 | -11.882 ± 32.134 | -1.169 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.879 ± 1.698 | 249.565 ± 2.620 | -0.314 ± 2.436 | -0.4078 | 9 | 1 | not_detected |
| auto-drive | 223.207 ± 1.007 | 220.527 ± 0.643 | -2.680 ± 1.148 | -7.385 | 9 | 0.00171 | faster |
| auto-mix | 217.121 ± 0.447 | 215.586 ± 1.743 | -1.535 ± 1.926 | -2.519 | 9 | 1 | not_detected |
| auto-pan | 202.957 ± 0.520 | 202.599 ± 4.392 | -0.357 ± 4.387 | -0.2576 | 9 | 1 | not_detected |
| auto-volume | 187.026 ± 1.035 | 185.979 ± 0.598 | -1.047 ± 1.342 | -2.467 | 9 | 1 | not_detected |
| auto-width | 200.411 ± 7.444 | 195.432 ± 0.185 | -4.979 ± 7.405 | -2.126 | 9 | 1 | not_detected |
| auto-phase-mod | 152.555 ± 0.746 | 153.718 ± 1.434 | 1.163 ± 1.781 | 2.064 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.934 ± 0.693 | 78.980 ± 0.284 | -0.954 ± 0.778 | -3.878 | 9 | 0.146 | not_detected |
| auto-eq-frequency | 217.577 ± 0.830 | 218.869 ± 6.551 | 1.292 ± 6.918 | 0.5907 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.764 ± 0.293 | 71.319 ± 1.056 | 0.555 ± 1.172 | 1.498 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.554 ± 0.459 | 281.048 ± 1.664 | -1.506 ± 1.879 | -2.534 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.820 ± 1.356 | 276.191 ± 1.966 | -1.629 ± 1.056 | -4.878 | 9 | 0.03497 | faster |
| auto-phaser-center | 205.725 ± 1.040 | 205.023 ± 1.567 | -0.702 ± 2.062 | -1.077 | 9 | 1 | not_detected |
| auto-compressor-threshold | 227.668 ± 13.025 | 221.893 ± 0.330 | -5.775 ± 12.985 | -1.406 | 9 | 1 | not_detected |

固定index27箇所を既存plain_for<const INDEX>へ置換する。非定数indexのループは従来の換算を維持する。各fieldの本来のindexを使い、数式と演算順を保つ。

D02のEQ配列ループとは独立の案で、重複はMid Qの1行だけ。State、公開API、標準41ケースのハーネスは共通。

Synth 21・Parameters 17・EQ 3のローカルテストが成功した。静的命令数は関数全体の合計であり、実行命令数・時間短縮を意味しない。

[ASM集計・テスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d04-known-controls/preflight.json)、[変更差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d04-known-controls/after.patch)。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d04-known-controls/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d04-known-controls/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
