# 全同値chunkのbit圧縮を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：全134値から毎回maskを作る際、同値の16値chunkにも並替え・pack・movemaskが実行される。

比較：`a01-avx2-fma` → `d03-sparse-chunk-mask`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：2短縮・39差未検出・悪化0。全項目maskの検出方式を変更する案は採用せず、製品ではD08の既知候補だけを比較する方式を採用する。

有意短縮 2、差未検出 39、有意悪化 0。
変更後の最大ケース平均：279.758 ns／ステレオサンプル。200 ns以下は28/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d03-sparse-chunk-mask/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.328 ± 0.181 | 18.382 ± 0.266 | 0.054 ± 0.311 | 0.5488 | 9 | 1 | not_detected |
| saw-bass | 36.791 ± 3.693 | 35.752 ± 0.153 | -1.039 ± 3.682 | -0.8928 | 9 | 1 | not_detected |
| triangle-pluck | 51.997 ± 0.313 | 52.115 ± 0.308 | 0.118 ± 0.524 | 0.7115 | 9 | 1 | not_detected |
| square-lead | 27.868 ± 0.299 | 27.950 ± 0.719 | 0.082 ± 0.810 | 0.3205 | 9 | 1 | not_detected |
| saw-chords | 149.837 ± 0.600 | 149.060 ± 0.170 | -0.777 ± 0.588 | -4.18 | 9 | 0.09261 | not_detected |
| slow-pad | 228.664 ± 0.291 | 231.542 ± 5.234 | 2.878 ± 5.315 | 1.712 | 9 | 1 | not_detected |
| three-osc-keys | 139.522 ± 0.244 | 141.095 ± 4.200 | 1.574 ± 4.148 | 1.2 | 9 | 1 | not_detected |
| phase-mod-bell | 142.711 ± 3.558 | 141.478 ± 0.252 | -1.233 ± 3.616 | -1.079 | 9 | 1 | not_detected |
| portamento-lead | 37.093 ± 0.519 | 36.648 ± 0.182 | -0.445 ± 0.627 | -2.241 | 9 | 1 | not_detected |
| soft-bass | 44.688 ± 3.519 | 43.602 ± 0.328 | -1.086 ± 3.621 | -0.9484 | 9 | 1 | not_detected |
| hard-lead | 29.938 ± 0.251 | 30.163 ± 0.256 | 0.226 ± 0.431 | 1.654 | 9 | 1 | not_detected |
| compressor-bass | 44.895 ± 0.200 | 44.889 ± 0.172 | -0.006 ± 0.296 | -0.06603 | 9 | 1 | not_detected |
| compressor-chords | 161.305 ± 1.070 | 160.721 ± 0.316 | -0.584 ± 1.167 | -1.582 | 9 | 1 | not_detected |
| delay-lead | 30.957 ± 0.152 | 31.071 ± 0.372 | 0.114 ± 0.393 | 0.9198 | 9 | 1 | not_detected |
| ping-pong-keys | 145.444 ± 0.390 | 145.828 ± 0.377 | 0.385 ± 0.688 | 1.769 | 9 | 1 | not_detected |
| reverb-pad | 238.911 ± 1.493 | 238.445 ± 0.390 | -0.466 ± 1.582 | -0.9313 | 9 | 1 | not_detected |
| chorus-pad | 236.673 ± 4.638 | 234.736 ± 0.547 | -1.937 ± 4.929 | -1.243 | 9 | 1 | not_detected |
| flanger-lead | 34.065 ± 0.335 | 34.260 ± 1.172 | 0.195 ± 1.074 | 0.5749 | 9 | 1 | not_detected |
| phaser-keys | 162.489 ± 0.390 | 163.624 ± 4.200 | 1.135 ± 3.937 | 0.9114 | 9 | 1 | not_detected |
| eq-keys | 156.728 ± 1.185 | 155.960 ± 0.455 | -0.768 ± 1.206 | -2.012 | 9 | 1 | not_detected |
| limiter-chords | 149.429 ± 0.263 | 149.882 ± 2.275 | 0.454 ± 2.132 | 0.673 | 9 | 1 | not_detected |
| chain-pad | 254.362 ± 0.335 | 254.663 ± 0.628 | 0.300 ± 0.795 | 1.195 | 9 | 1 | not_detected |
| chain-lead | 64.008 ± 0.375 | 63.837 ± 0.206 | -0.171 ± 0.359 | -1.504 | 9 | 1 | not_detected |
| release-tail | 63.834 ± 0.412 | 63.519 ± 0.281 | -0.315 ± 0.383 | -2.603 | 9 | 0.8859 | not_detected |
| idle-pad | 3.366 ± 0.109 | 3.380 ± 0.128 | 0.014 ± 0.132 | 0.3334 | 9 | 1 | not_detected |
| auto-cutoff | 186.690 ± 5.720 | 179.880 ± 1.893 | -6.810 ± 6.901 | -3.121 | 9 | 0.4184 | not_detected |
| auto-resonance | 205.497 ± 0.991 | 199.539 ± 1.755 | -5.959 ± 1.555 | -12.12 | 9 | 2.898e-05 | faster |
| auto-cutoff-amount | 249.967 ± 3.137 | 246.394 ± 2.689 | -3.573 ± 3.757 | -3.007 | 9 | 0.4878 | not_detected |
| auto-drive | 223.486 ± 1.437 | 220.585 ± 2.729 | -2.901 ± 2.691 | -3.409 | 9 | 0.2717 | not_detected |
| auto-mix | 217.571 ± 1.104 | 214.359 ± 1.293 | -3.212 ± 1.793 | -5.664 | 9 | 0.01232 | faster |
| auto-pan | 203.959 ± 2.200 | 203.119 ± 2.703 | -0.841 ± 2.483 | -1.071 | 9 | 1 | not_detected |
| auto-volume | 186.848 ± 1.324 | 184.494 ± 4.389 | -2.354 ± 3.944 | -1.888 | 9 | 1 | not_detected |
| auto-width | 202.150 ± 16.892 | 195.439 ± 1.815 | -6.711 ± 16.744 | -1.267 | 9 | 1 | not_detected |
| auto-phase-mod | 152.609 ± 0.860 | 151.231 ± 2.468 | -1.378 ± 2.399 | -1.816 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.919 ± 1.550 | 79.416 ± 0.267 | -0.503 ± 1.669 | -0.9537 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.991 ± 2.581 | 218.378 ± 7.392 | 0.387 ± 7.563 | 0.1619 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.084 ± 1.198 | 69.029 ± 3.196 | -2.055 ± 3.724 | -1.745 | 9 | 1 | not_detected |
| auto-reverb-mix | 284.180 ± 4.405 | 279.758 ± 2.056 | -4.422 ± 4.039 | -3.462 | 9 | 0.2568 | not_detected |
| auto-chorus-depth | 277.756 ± 1.059 | 275.397 ± 2.666 | -2.359 ± 2.811 | -2.654 | 9 | 0.8418 | not_detected |
| auto-phaser-center | 206.487 ± 2.667 | 201.415 ± 2.730 | -5.072 ± 4.597 | -3.49 | 9 | 0.2529 | not_detected |
| auto-compressor-threshold | 223.352 ± 1.468 | 218.825 ± 3.070 | -4.526 ± 3.922 | -3.649 | 9 | 0.2023 | not_detected |

A04の4lane比較結果をORしてvtestし、全同値chunkでは圧縮処理を省く。追加Stateはなく、NaNは変更・±0は同値とする。

毎sample単一変更なら8chunk中7個で圧縮を省ける。分岐・ORの追加により多項目変更では費用が増える可能性があるため、実速度を測る。

Synth 21・Parameters 17・EQ 3のローカルテストが成功した。静的命令数は関数全体の合計であり、実行命令数・時間短縮を意味しない。

[ASM集計・テスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d03-sparse-chunk-mask/preflight.json)、[変更差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d03-sparse-chunk-mask/after.patch)。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d03-sparse-chunk-mask/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d03-sparse-chunk-mask/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
