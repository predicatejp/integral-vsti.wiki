# AHDSRの4式を明示して実測binaryのcallbackを省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：V10/V11のCGU16でarray.mapのcallbackが4回残ったため、固定4要素を明示してpacked演算を成立させる。

比較：`a01-avx2-fma` → `v12-envelope-series-explicit`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：単独3改善・38差未検出・悪化0だが、C12統合でLinux1ケース・Windows10ケースが悪化し、追加規模に見合う全体改善を維持できず不採用。

有意短縮 3、差未検出 38、有意悪化 0。
変更後の最大ケース平均：282.833 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-envelope-series-explicit/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.444 ± 0.206 | 18.361 ± 0.229 | -0.082 ± 0.259 | -1.008 | 9 | 1 | not_detected |
| saw-bass | 35.846 ± 0.187 | 35.736 ± 0.239 | -0.110 ± 0.322 | -1.083 | 9 | 1 | not_detected |
| triangle-pluck | 52.126 ± 0.346 | 52.163 ± 0.223 | 0.037 ± 0.534 | 0.2169 | 9 | 1 | not_detected |
| square-lead | 27.826 ± 0.172 | 27.763 ± 0.176 | -0.063 ± 0.224 | -0.8862 | 9 | 1 | not_detected |
| saw-chords | 149.835 ± 0.993 | 149.524 ± 0.956 | -0.311 ± 1.503 | -0.6542 | 9 | 1 | not_detected |
| slow-pad | 229.408 ± 1.972 | 228.703 ± 0.281 | -0.705 ± 2.028 | -1.1 | 9 | 1 | not_detected |
| three-osc-keys | 139.512 ± 0.271 | 139.896 ± 0.373 | 0.384 ± 0.419 | 2.898 | 9 | 0.6178 | not_detected |
| phase-mod-bell | 141.353 ± 0.396 | 137.783 ± 0.668 | -3.570 ± 0.739 | -15.27 | 9 | 3.869e-06 | faster |
| portamento-lead | 36.782 ± 0.181 | 38.715 ± 5.266 | 1.934 ± 5.324 | 1.149 | 9 | 1 | not_detected |
| soft-bass | 43.689 ± 0.264 | 43.445 ± 0.412 | -0.244 ± 0.408 | -1.895 | 9 | 1 | not_detected |
| hard-lead | 30.046 ± 0.352 | 29.861 ± 0.187 | -0.185 ± 0.430 | -1.357 | 9 | 1 | not_detected |
| compressor-bass | 45.344 ± 1.011 | 45.155 ± 0.209 | -0.189 ± 1.022 | -0.5864 | 9 | 1 | not_detected |
| compressor-chords | 161.203 ± 0.720 | 162.127 ± 4.230 | 0.925 ± 4.392 | 0.6657 | 9 | 1 | not_detected |
| delay-lead | 31.124 ± 0.218 | 31.059 ± 0.267 | -0.065 ± 0.332 | -0.6162 | 9 | 1 | not_detected |
| ping-pong-keys | 145.483 ± 0.502 | 141.529 ± 0.360 | -3.954 ± 0.644 | -19.41 | 9 | 4.853e-07 | faster |
| reverb-pad | 238.439 ± 0.337 | 239.662 ± 3.507 | 1.223 ± 3.608 | 1.072 | 9 | 1 | not_detected |
| chorus-pad | 234.684 ± 0.411 | 234.680 ± 0.400 | -0.003 ± 0.660 | -0.01646 | 9 | 1 | not_detected |
| flanger-lead | 34.000 ± 0.272 | 34.091 ± 0.274 | 0.091 ± 0.440 | 0.6542 | 9 | 1 | not_detected |
| phaser-keys | 162.508 ± 0.321 | 162.350 ± 0.358 | -0.158 ± 0.517 | -0.9643 | 9 | 1 | not_detected |
| eq-keys | 156.284 ± 0.227 | 155.921 ± 0.290 | -0.362 ± 0.362 | -3.164 | 9 | 0.4243 | not_detected |
| limiter-chords | 149.619 ± 0.232 | 149.169 ± 0.330 | -0.450 ± 0.467 | -3.047 | 9 | 0.4986 | not_detected |
| chain-pad | 254.979 ± 0.937 | 254.327 ± 0.437 | -0.652 ± 0.952 | -2.166 | 9 | 1 | not_detected |
| chain-lead | 64.009 ± 0.788 | 63.819 ± 1.292 | -0.189 ± 1.604 | -0.3727 | 9 | 1 | not_detected |
| release-tail | 63.761 ± 0.158 | 63.723 ± 0.650 | -0.038 ± 0.695 | -0.1747 | 9 | 1 | not_detected |
| idle-pad | 3.403 ± 0.074 | 3.399 ± 0.110 | -0.004 ± 0.078 | -0.1572 | 9 | 1 | not_detected |
| auto-cutoff | 185.451 ± 2.654 | 183.637 ± 0.338 | -1.814 ± 2.595 | -2.21 | 9 | 1 | not_detected |
| auto-resonance | 205.615 ± 0.704 | 205.520 ± 5.308 | -0.095 ± 5.299 | -0.05673 | 9 | 1 | not_detected |
| auto-cutoff-amount | 251.075 ± 4.132 | 248.632 ± 0.418 | -2.443 ± 4.178 | -1.849 | 9 | 1 | not_detected |
| auto-drive | 222.967 ± 0.442 | 220.093 ± 0.537 | -2.874 ± 0.721 | -12.6 | 9 | 1.976e-05 | faster |
| auto-mix | 217.645 ± 0.949 | 217.665 ± 10.972 | 0.020 ± 10.839 | 0.00572 | 9 | 1 | not_detected |
| auto-pan | 205.026 ± 6.922 | 202.603 ± 0.692 | -2.424 ± 6.929 | -1.106 | 9 | 1 | not_detected |
| auto-volume | 186.542 ± 1.304 | 186.181 ± 0.603 | -0.361 ± 1.351 | -0.8448 | 9 | 1 | not_detected |
| auto-width | 198.232 ± 2.429 | 196.247 ± 1.204 | -1.985 ± 2.852 | -2.201 | 9 | 1 | not_detected |
| auto-phase-mod | 155.327 ± 9.111 | 152.883 ± 0.547 | -2.444 ± 9.101 | -0.8491 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.996 ± 1.254 | 79.528 ± 0.398 | -0.468 ± 1.083 | -1.367 | 9 | 1 | not_detected |
| auto-eq-frequency | 219.855 ± 5.950 | 216.713 ± 0.262 | -3.141 ± 6.022 | -1.65 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.119 ± 0.830 | 70.831 ± 0.369 | -0.288 ± 0.898 | -1.014 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.803 ± 1.833 | 282.833 ± 3.938 | 0.030 ± 4.506 | 0.02084 | 9 | 1 | not_detected |
| auto-chorus-depth | 278.869 ± 3.361 | 276.848 ± 1.312 | -2.021 ± 3.812 | -1.677 | 9 | 1 | not_detected |
| auto-phaser-center | 208.013 ± 6.789 | 211.293 ± 8.263 | 3.280 ± 7.924 | 1.309 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.059 ± 0.457 | 224.362 ± 0.851 | 1.304 ± 1.106 | 3.727 | 9 | 0.1793 | not_detected |

main比production+63/-12、tests+53、State追加0。V11比+6/-2。

15,156,550比較bit一致、168tests、Clippy alltargets -D warnings pass。

actual系列入口549命令・2719byte・packed div静的10（経路合計）。通常update_sampleはmain同様65命令/309byte。

通常非PM経路はmainと同じ命令数・関数サイズ・stack確保を保持し、既存のPM系列だけで使用する。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-envelope-series-explicit/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/v12-envelope-series-explicit/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
