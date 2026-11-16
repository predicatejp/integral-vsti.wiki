# D07：設定配列の引数コピーを除く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：オートメーション中に毎sample発生する、134値・1072Bの引数用コピーを除く。

比較：`a01-avx2-fma` → `d07-borrowed-parameters`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：8短縮・33差未検出・悪化0。不要な1072Bの値渡しコピーを除く変更をC03および最適化候補4736ce6へ採用した。

有意短縮 8、差未検出 33、有意悪化 0。
変更後の最大ケース平均：278.305 ns／ステレオサンプル。200 ns以下は29/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d07-borrowed-parameters/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.353 ± 0.148 | 18.335 ± 0.105 | -0.018 ± 0.164 | -0.3544 | 9 | 1 | not_detected |
| saw-bass | 35.899 ± 0.210 | 35.781 ± 0.326 | -0.118 ± 0.431 | -0.8632 | 9 | 1 | not_detected |
| triangle-pluck | 51.988 ± 0.262 | 51.967 ± 0.249 | -0.021 ± 0.383 | -0.1756 | 9 | 1 | not_detected |
| square-lead | 27.932 ± 0.574 | 27.830 ± 0.238 | -0.102 ± 0.676 | -0.4769 | 9 | 1 | not_detected |
| saw-chords | 149.432 ± 0.158 | 149.739 ± 0.609 | 0.307 ± 0.618 | 1.573 | 9 | 1 | not_detected |
| slow-pad | 228.839 ± 0.280 | 229.688 ± 2.374 | 0.849 ± 2.256 | 1.19 | 9 | 1 | not_detected |
| three-osc-keys | 140.022 ± 0.702 | 141.063 ± 4.271 | 1.041 ± 4.440 | 0.7417 | 9 | 1 | not_detected |
| phase-mod-bell | 141.358 ± 0.261 | 141.599 ± 0.344 | 0.240 ± 0.522 | 1.454 | 9 | 1 | not_detected |
| portamento-lead | 36.979 ± 0.634 | 37.018 ± 0.812 | 0.039 ± 1.108 | 0.1111 | 9 | 1 | not_detected |
| soft-bass | 44.638 ± 3.576 | 43.632 ± 0.253 | -1.006 ± 3.672 | -0.8662 | 9 | 1 | not_detected |
| hard-lead | 29.927 ± 0.286 | 29.907 ± 0.200 | -0.020 ± 0.375 | -0.1708 | 9 | 1 | not_detected |
| compressor-bass | 44.884 ± 0.156 | 45.027 ± 0.225 | 0.143 ± 0.244 | 1.855 | 9 | 1 | not_detected |
| compressor-chords | 161.228 ± 0.884 | 162.593 ± 4.655 | 1.365 ± 4.763 | 0.906 | 9 | 1 | not_detected |
| delay-lead | 31.083 ± 0.673 | 31.123 ± 0.235 | 0.040 ± 0.718 | 0.1775 | 9 | 1 | not_detected |
| ping-pong-keys | 145.458 ± 0.517 | 145.443 ± 0.387 | -0.015 ± 0.666 | -0.06946 | 9 | 1 | not_detected |
| reverb-pad | 238.689 ± 0.359 | 238.521 ± 0.249 | -0.168 ± 0.539 | -0.9826 | 9 | 1 | not_detected |
| chorus-pad | 234.747 ± 0.648 | 235.327 ± 2.006 | 0.581 ± 2.061 | 0.8912 | 9 | 1 | not_detected |
| flanger-lead | 33.978 ± 0.199 | 34.006 ± 0.178 | 0.028 ± 0.307 | 0.2868 | 9 | 1 | not_detected |
| phaser-keys | 163.758 ± 2.665 | 163.686 ± 4.313 | -0.072 ± 3.344 | -0.06804 | 9 | 1 | not_detected |
| eq-keys | 157.063 ± 2.477 | 156.530 ± 0.472 | -0.533 ± 2.525 | -0.6677 | 9 | 1 | not_detected |
| limiter-chords | 149.824 ± 0.780 | 149.614 ± 0.367 | -0.210 ± 0.915 | -0.7251 | 9 | 1 | not_detected |
| chain-pad | 254.836 ± 0.537 | 254.878 ± 0.781 | 0.042 ± 0.946 | 0.1397 | 9 | 1 | not_detected |
| chain-lead | 63.748 ± 0.239 | 63.828 ± 0.180 | 0.080 ± 0.321 | 0.7923 | 9 | 1 | not_detected |
| release-tail | 63.701 ± 0.365 | 63.679 ± 0.294 | -0.022 ± 0.451 | -0.1556 | 9 | 1 | not_detected |
| idle-pad | 3.413 ± 0.141 | 3.386 ± 0.074 | -0.027 ± 0.149 | -0.5746 | 9 | 1 | not_detected |
| auto-cutoff | 184.051 ± 0.427 | 177.203 ± 0.269 | -6.848 ± 0.556 | -38.93 | 9 | 9.925e-10 | faster |
| auto-resonance | 205.818 ± 1.330 | 197.905 ± 0.498 | -7.913 ± 1.531 | -16.34 | 9 | 2.088e-06 | faster |
| auto-cutoff-amount | 249.349 ± 1.257 | 246.869 ± 1.520 | -2.481 ± 2.236 | -3.507 | 9 | 0.1994 | not_detected |
| auto-drive | 223.839 ± 3.238 | 219.144 ± 0.878 | -4.695 ± 3.424 | -4.336 | 9 | 0.06231 | not_detected |
| auto-mix | 218.051 ± 2.415 | 213.261 ± 0.841 | -4.790 ± 2.741 | -5.526 | 9 | 0.0125 | faster |
| auto-pan | 202.820 ± 0.501 | 199.332 ± 2.752 | -3.488 ± 2.778 | -3.971 | 9 | 0.1008 | not_detected |
| auto-volume | 186.992 ± 1.670 | 182.049 ± 5.736 | -4.943 ± 5.021 | -3.113 | 9 | 0.3612 | not_detected |
| auto-width | 197.816 ± 1.605 | 192.918 ± 0.444 | -4.899 ± 1.681 | -9.216 | 9 | 0.0002601 | faster |
| auto-phase-mod | 153.491 ± 1.722 | 145.973 ± 0.374 | -7.518 ± 1.771 | -13.42 | 9 | 1.122e-05 | faster |
| auto-pitch-bend | 79.703 ± 0.546 | 79.585 ± 1.715 | -0.118 ± 1.936 | -0.1928 | 9 | 1 | not_detected |
| auto-eq-frequency | 218.736 ± 2.418 | 215.187 ± 5.641 | -3.550 ± 6.668 | -1.683 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.255 ± 1.304 | 67.566 ± 0.554 | -3.689 ± 1.627 | -7.17 | 9 | 0.001838 | faster |
| auto-reverb-mix | 283.146 ± 1.143 | 278.305 ± 3.008 | -4.841 ± 3.600 | -4.252 | 9 | 0.06837 | not_detected |
| auto-chorus-depth | 277.509 ± 0.642 | 274.423 ± 5.588 | -3.085 ± 5.582 | -1.748 | 9 | 1 | not_detected |
| auto-phaser-center | 206.141 ± 2.105 | 200.103 ± 0.281 | -6.038 ± 2.121 | -9.004 | 9 | 0.0003063 | faster |
| auto-compressor-threshold | 223.176 ± 0.887 | 217.962 ± 0.397 | -5.214 ± 0.885 | -18.64 | 9 | 6.756e-07 | faster |

Synthesizerの内部Rust APIを配列の値渡しから参照渡しへ変更し、製品のVST3配送と標準ハーネスの両方を同じ方法で呼ぶ。設定の所有、実差分判定、保存方法は同じ。標準ハーネスの変更は2か所の参照渡しのみで、音色・ノート・変更時刻・生成サンプル数は同一。

生成ASMではPlayback::generate_samplesの1072B memcpyが1回から0回へ減り、stackは1272Bから712Bへ縮小した。Synth 21・Parameters 17・Effects 10の48テストを通過。

固定mainのAVX2/FMA版と単独変更を標準41ケース・10ブロックで比較し、8短縮・33差未検出・悪化0。主要な平均差はauto Cutoff −6.85ns、Resonance −7.91ns、Mix −4.79ns、Width −4.90ns、Mod −7.52ns、Delay Feedback −3.69ns、Phaser −6.04ns、Compressor −5.21ns。

[検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d07-borrowed-parameters/preflight.json)、[実装差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d07-borrowed-parameters/after.patch)。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d07-borrowed-parameters/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d07-borrowed-parameters/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
