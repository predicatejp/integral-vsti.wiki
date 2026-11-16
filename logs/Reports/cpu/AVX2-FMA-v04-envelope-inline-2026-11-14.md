# V04：Envelope更新のインライン展開

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：サンプル単位のEnvelope::update_sample呼出しを展開して、Voice側との最適化を促す。

比較：`a01-avx2-fma` → `v04-envelope-inline`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：単独5短縮・36差未検出・悪化0。旧構成C06では4悪化となり、Filter配置を変更したC11ではLinux39短縮・悪化0を確認したためLinux限定で3e802dcへ適用した。WindowsのC11比較には2悪化があるが、属性を追加していないC09と同じコードの30ブロック比較でも両ケースが悪化したため、inline指定だけを原因とは扱わない。

有意短縮 5、差未検出 36、有意悪化 0。
変更後の最大ケース平均：282.213 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v04-envelope-inline/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.359 ± 0.217 | 18.375 ± 0.200 | 0.016 ± 0.329 | 0.1526 | 9 | 1 | not_detected |
| saw-bass | 35.904 ± 0.515 | 35.375 ± 0.180 | -0.528 ± 0.612 | -2.728 | 9 | 0.6526 | not_detected |
| triangle-pluck | 52.124 ± 0.336 | 51.691 ± 0.275 | -0.433 ± 0.457 | -2.999 | 9 | 0.4632 | not_detected |
| square-lead | 28.124 ± 0.905 | 27.628 ± 0.203 | -0.496 ± 1.008 | -1.557 | 9 | 1 | not_detected |
| saw-chords | 150.934 ± 4.378 | 149.159 ± 0.289 | -1.775 ± 4.539 | -1.237 | 9 | 1 | not_detected |
| slow-pad | 229.162 ± 0.824 | 229.885 ± 1.693 | 0.724 ± 1.638 | 1.397 | 9 | 1 | not_detected |
| three-osc-keys | 140.049 ± 1.156 | 138.642 ± 0.430 | -1.407 ± 1.257 | -3.541 | 9 | 0.2269 | not_detected |
| phase-mod-bell | 142.456 ± 3.759 | 140.293 ± 0.772 | -2.163 ± 3.134 | -2.182 | 9 | 1 | not_detected |
| portamento-lead | 36.836 ± 0.210 | 36.928 ± 0.981 | 0.092 ± 0.894 | 0.3254 | 9 | 1 | not_detected |
| soft-bass | 43.535 ± 0.131 | 43.036 ± 0.218 | -0.498 ± 0.220 | -7.154 | 9 | 0.001978 | faster |
| hard-lead | 30.172 ± 0.546 | 29.907 ± 0.255 | -0.265 ± 0.564 | -1.487 | 9 | 1 | not_detected |
| compressor-bass | 44.964 ± 0.198 | 44.647 ± 0.202 | -0.317 ± 0.334 | -3.001 | 9 | 0.4632 | not_detected |
| compressor-chords | 160.987 ± 0.288 | 160.710 ± 0.454 | -0.278 ± 0.363 | -2.416 | 9 | 1 | not_detected |
| delay-lead | 31.287 ± 0.528 | 33.025 ± 6.221 | 1.738 ± 6.429 | 0.8549 | 9 | 1 | not_detected |
| ping-pong-keys | 145.525 ± 0.340 | 143.884 ± 0.244 | -1.641 ± 0.526 | -9.859 | 9 | 0.0001571 | faster |
| reverb-pad | 238.533 ± 0.370 | 239.889 ± 1.960 | 1.356 ± 1.906 | 2.25 | 9 | 1 | not_detected |
| chorus-pad | 234.864 ± 0.547 | 235.530 ± 0.443 | 0.667 ± 0.659 | 3.199 | 9 | 0.3579 | not_detected |
| flanger-lead | 33.920 ± 0.259 | 34.022 ± 0.262 | 0.102 ± 0.200 | 1.607 | 9 | 1 | not_detected |
| phaser-keys | 162.478 ± 0.356 | 161.897 ± 0.272 | -0.582 ± 0.535 | -3.435 | 9 | 0.2606 | not_detected |
| eq-keys | 156.416 ± 0.418 | 155.854 ± 0.381 | -0.562 ± 0.589 | -3.02 | 9 | 0.4632 | not_detected |
| limiter-chords | 150.886 ± 4.045 | 151.378 ± 4.874 | 0.493 ± 6.885 | 0.2263 | 9 | 1 | not_detected |
| chain-pad | 255.479 ± 1.759 | 255.400 ± 0.381 | -0.080 ± 1.807 | -0.1392 | 9 | 1 | not_detected |
| chain-lead | 63.784 ± 0.264 | 63.490 ± 0.174 | -0.294 ± 0.314 | -2.964 | 9 | 0.4632 | not_detected |
| release-tail | 63.580 ± 0.249 | 63.638 ± 0.590 | 0.059 ± 0.598 | 0.3099 | 9 | 1 | not_detected |
| idle-pad | 3.386 ± 0.093 | 3.413 ± 0.065 | 0.027 ± 0.116 | 0.7442 | 9 | 1 | not_detected |
| auto-cutoff | 184.191 ± 0.603 | 184.102 ± 0.535 | -0.088 ± 0.787 | -0.3555 | 9 | 1 | not_detected |
| auto-resonance | 206.909 ± 4.967 | 207.708 ± 6.081 | 0.800 ± 7.856 | 0.322 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.068 ± 1.287 | 243.704 ± 0.471 | -5.364 ± 1.427 | -11.89 | 9 | 3.425e-05 | faster |
| auto-drive | 224.837 ± 5.196 | 219.519 ± 0.511 | -5.318 ± 4.931 | -3.41 | 9 | 0.2635 | not_detected |
| auto-mix | 217.612 ± 1.014 | 213.360 ± 1.002 | -4.251 ± 1.619 | -8.303 | 9 | 0.0006245 | faster |
| auto-pan | 203.209 ± 1.105 | 202.573 ± 1.563 | -0.636 ± 1.960 | -1.026 | 9 | 1 | not_detected |
| auto-volume | 186.213 ± 0.305 | 187.296 ± 2.714 | 1.083 ± 2.708 | 1.265 | 9 | 1 | not_detected |
| auto-width | 197.325 ± 0.709 | 196.676 ± 1.315 | -0.649 ± 0.827 | -2.482 | 9 | 0.9412 | not_detected |
| auto-phase-mod | 152.409 ± 0.782 | 146.046 ± 1.326 | -6.363 ± 1.731 | -11.62 | 9 | 4.039e-05 | faster |
| auto-pitch-bend | 79.448 ± 0.482 | 80.790 ± 3.931 | 1.343 ± 3.832 | 1.108 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.870 ± 1.707 | 216.821 ± 1.497 | -1.049 ± 2.539 | -1.306 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.628 ± 0.262 | 72.995 ± 3.369 | 2.367 ± 3.580 | 2.091 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.736 ± 0.964 | 282.213 ± 1.107 | -0.522 ± 0.818 | -2.02 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.528 ± 0.935 | 277.310 ± 0.447 | -0.217 ± 1.069 | -0.6422 | 9 | 1 | not_detected |
| auto-phaser-center | 206.213 ± 1.689 | 205.910 ± 1.914 | -0.303 ± 2.140 | -0.4476 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.081 ± 0.696 | 223.748 ± 1.900 | 0.667 ± 2.177 | 0.9686 | 9 | 1 | not_detected |

単体版ではAuto Cutoff Amount −5.36ns、Auto Mix −4.25ns、Auto Mod −6.36ns。全41ケースの音声fingerprint一致。 Windowsの実コード同一性と初回30ブロックの統計・頑健性は[独立レビュー](https://github.com/predicatejp/integral-vsti/wiki/AVX2-FMA-Initial30-Review-2026-11-14)を参照。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v04-envelope-inline/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v04-envelope-inline/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
