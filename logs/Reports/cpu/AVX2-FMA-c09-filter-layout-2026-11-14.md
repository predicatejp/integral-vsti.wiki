# C09: C03とステレオFilter状態配置の組合せ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：左右積分器を連続配置し係数キャッシュを共用する変更の効果が、発振器とオートメーションを改善済みの構成でも残るか。

比較：`c03-dispatch` → `c09-filter-layout`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：C03比10短縮・29差未検出・2悪化。固定mainとの10ブロックではLinux38短縮・Windows34短縮、悪化0だった。この構成と同じWindows実行命令を持つ3e802dcの30ブロックでSquare LeadとHard Leadの悪化を確認したため、初期比較だけで全条件の退行解消とは判断しない。

有意短縮 10、差未検出 29、有意悪化 2。
変更後の最大ケース平均：247.057 ns／ステレオサンプル。200 ns以下は34/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/c09-filter-layout/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 11.462 ± 0.240 | 11.854 ± 0.764 | 0.392 ± 0.834 | 1.486 | 9 | 1 | not_detected |
| saw-bass | 35.003 ± 0.283 | 33.967 ± 0.283 | -1.036 ± 0.412 | -7.958 | 9 | 0.0008079 | faster |
| triangle-pluck | 48.729 ± 0.333 | 46.007 ± 0.266 | -2.722 ± 0.385 | -22.35 | 9 | 1.395e-07 | faster |
| square-lead | 26.968 ± 0.242 | 26.813 ± 0.278 | -0.155 ± 0.424 | -1.156 | 9 | 1 | not_detected |
| saw-chords | 140.394 ± 0.272 | 139.079 ± 2.540 | -1.316 ± 2.480 | -1.677 | 9 | 1 | not_detected |
| slow-pad | 211.276 ± 0.290 | 209.103 ± 1.027 | -2.173 ± 1.071 | -6.418 | 9 | 0.004168 | faster |
| three-osc-keys | 127.151 ± 0.305 | 123.335 ± 1.347 | -3.816 ± 1.355 | -8.906 | 9 | 0.0003441 | faster |
| phase-mod-bell | 70.101 ± 2.345 | 67.792 ± 0.325 | -2.308 ± 2.297 | -3.178 | 9 | 0.303 | not_detected |
| portamento-lead | 35.200 ± 0.195 | 35.370 ± 0.237 | 0.169 ± 0.377 | 1.421 | 9 | 1 | not_detected |
| soft-bass | 42.737 ± 0.358 | 41.861 ± 0.213 | -0.876 ± 0.445 | -6.224 | 9 | 0.005096 | faster |
| hard-lead | 28.940 ± 0.128 | 29.223 ± 0.266 | 0.284 ± 0.265 | 3.378 | 9 | 0.2284 | not_detected |
| compressor-bass | 43.936 ± 0.131 | 44.160 ± 3.509 | 0.224 ± 3.533 | 0.2004 | 9 | 1 | not_detected |
| compressor-chords | 153.655 ± 5.201 | 149.819 ± 0.425 | -3.836 ± 4.924 | -2.464 | 9 | 0.9347 | not_detected |
| delay-lead | 30.241 ± 0.306 | 30.065 ± 0.217 | -0.176 ± 0.332 | -1.677 | 9 | 1 | not_detected |
| ping-pong-keys | 72.735 ± 0.431 | 71.831 ± 1.004 | -0.904 ± 1.245 | -2.296 | 9 | 1 | not_detected |
| reverb-pad | 220.919 ± 0.349 | 218.715 ± 0.975 | -2.204 ± 1.143 | -6.095 | 9 | 0.00577 | faster |
| chorus-pad | 217.025 ± 0.230 | 216.039 ± 2.594 | -0.986 ± 2.636 | -1.183 | 9 | 1 | not_detected |
| flanger-lead | 33.133 ± 0.240 | 33.047 ± 0.298 | -0.086 ± 0.370 | -0.7344 | 9 | 1 | not_detected |
| phaser-keys | 153.872 ± 1.761 | 151.396 ± 0.477 | -2.476 ± 1.832 | -4.274 | 9 | 0.05999 | not_detected |
| eq-keys | 147.621 ± 0.810 | 144.858 ± 0.324 | -2.763 ± 0.903 | -9.679 | 9 | 0.0001782 | faster |
| limiter-chords | 142.274 ± 5.376 | 139.656 ± 2.773 | -2.617 ± 6.149 | -1.346 | 9 | 1 | not_detected |
| chain-pad | 237.288 ± 0.561 | 234.504 ± 0.440 | -2.783 ± 0.742 | -11.85 | 9 | 3.333e-05 | faster |
| chain-lead | 62.877 ± 0.237 | 63.019 ± 0.259 | 0.142 ± 0.395 | 1.134 | 9 | 1 | not_detected |
| release-tail | 61.825 ± 0.425 | 59.162 ± 0.326 | -2.663 ± 0.590 | -14.27 | 9 | 6.938e-06 | faster |
| idle-pad | 3.361 ± 0.109 | 3.396 ± 0.098 | 0.035 ± 0.120 | 0.9348 | 9 | 1 | not_detected |
| auto-cutoff | 155.103 ± 7.669 | 153.267 ± 5.016 | -1.836 ± 9.576 | -0.6062 | 9 | 1 | not_detected |
| auto-resonance | 171.994 ± 1.013 | 171.220 ± 0.421 | -0.774 ± 1.015 | -2.412 | 9 | 0.9785 | not_detected |
| auto-cutoff-amount | 217.662 ± 0.952 | 214.897 ± 0.956 | -2.765 ± 1.497 | -5.844 | 9 | 0.007617 | faster |
| auto-drive | 192.804 ± 1.230 | 192.691 ± 1.738 | -0.114 ± 2.224 | -0.1616 | 9 | 1 | not_detected |
| auto-mix | 186.496 ± 0.406 | 191.904 ± 19.181 | 5.408 ± 19.304 | 0.886 | 9 | 1 | not_detected |
| auto-pan | 172.486 ± 2.107 | 172.284 ± 0.274 | -0.202 ± 2.101 | -0.3037 | 9 | 1 | not_detected |
| auto-volume | 155.015 ± 0.569 | 155.130 ± 0.554 | 0.115 ± 0.875 | 0.4162 | 9 | 1 | not_detected |
| auto-width | 166.452 ± 1.547 | 167.230 ± 2.600 | 0.779 ± 3.101 | 0.794 | 9 | 1 | not_detected |
| auto-phase-mod | 128.738 ± 0.653 | 129.311 ± 1.741 | 0.573 ± 1.956 | 0.9266 | 9 | 1 | not_detected |
| auto-pitch-bend | 77.413 ± 0.480 | 78.138 ± 0.408 | 0.725 ± 0.459 | 4.998 | 9 | 0.02224 | slower |
| auto-eq-frequency | 189.791 ± 1.300 | 189.727 ± 1.100 | -0.064 ± 1.935 | -0.1039 | 9 | 1 | not_detected |
| auto-delay-feedback | 51.640 ± 0.192 | 52.587 ± 0.242 | 0.948 ± 0.349 | 8.591 | 9 | 0.0004491 | slower |
| auto-reverb-mix | 245.565 ± 1.176 | 247.057 ± 5.267 | 1.493 ± 5.904 | 0.7995 | 9 | 1 | not_detected |
| auto-chorus-depth | 241.253 ± 1.133 | 241.106 ± 2.919 | -0.147 ± 3.267 | -0.1426 | 9 | 1 | not_detected |
| auto-phaser-center | 175.161 ± 0.851 | 174.473 ± 0.437 | -0.688 ± 0.935 | -2.327 | 9 | 1 | not_detected |
| auto-compressor-threshold | 191.473 ± 0.300 | 192.114 ± 2.179 | 0.640 ± 2.159 | 0.938 | 9 | 1 | not_detected |

C03にAFX24を追加。単独AFX24では25ケースで有意短縮し、有意悪化はなかった。 C03比ではSlow Pad −2.17 ns、Three Osc Keys −3.82 ns、Chain Pad −2.78 ns。一方Auto Pitch Bend +0.725 ns、Auto Delay Feedback +0.948 nsを検出した。 Windowsの実コード同一性と初回30ブロックの統計・頑健性は[独立レビュー](https://github.com/predicatejp/integral-vsti/wiki/AVX2-FMA-Initial30-Review-2026-11-14)を参照。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/c09-filter-layout/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/c09-filter-layout/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
