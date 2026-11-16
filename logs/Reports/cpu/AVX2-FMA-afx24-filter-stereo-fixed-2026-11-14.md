# 固定長の積分器更新からflattenの反復を除く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：AFX23で毎sampleに残ったflatten iteratorと二段使用中の4値の自己書戻しを除き、SoA配置の利益を再評価する。

比較：`a01-avx2-fma` → `afx24-filter-stereo-fixed`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：最終統合へ採用。単体25短縮・16ND・0悪化。C03比は10短縮・29ND・2悪化、最終main比はLinux38短縮/3ND/0悪化・Windows34短縮/7ND/0悪化。

有意短縮 25、差未検出 16、有意悪化 0。
変更後の最大ケース平均：279.945 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-filter-stereo-fixed/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.318 ± 0.110 | 18.382 ± 0.191 | 0.063 ± 0.167 | 1.194 | 9 | 1 | not_detected |
| saw-bass | 36.918 ± 3.510 | 34.920 ± 0.227 | -1.998 ± 3.559 | -1.775 | 9 | 1 | not_detected |
| triangle-pluck | 51.912 ± 0.287 | 49.957 ± 0.295 | -1.955 ± 0.468 | -13.22 | 9 | 1.175e-05 | faster |
| square-lead | 27.635 ± 0.132 | 27.595 ± 0.161 | -0.039 ± 0.179 | -0.6966 | 9 | 1 | not_detected |
| saw-chords | 149.622 ± 0.303 | 143.877 ± 0.207 | -5.745 ± 0.388 | -46.84 | 9 | 1.893e-10 | faster |
| slow-pad | 229.209 ± 1.289 | 225.014 ± 1.556 | -4.195 ± 2.141 | -6.196 | 9 | 0.003673 | faster |
| three-osc-keys | 139.712 ± 0.610 | 135.937 ± 1.363 | -3.775 ± 1.629 | -7.329 | 9 | 0.001284 | faster |
| phase-mod-bell | 141.420 ± 0.323 | 141.471 ± 3.628 | 0.051 ± 3.700 | 0.04348 | 9 | 1 | not_detected |
| portamento-lead | 36.970 ± 0.222 | 36.770 ± 0.546 | -0.200 ± 0.548 | -1.158 | 9 | 1 | not_detected |
| soft-bass | 43.475 ± 0.102 | 42.734 ± 0.209 | -0.741 ± 0.207 | -11.3 | 9 | 4.218e-05 | faster |
| hard-lead | 29.918 ± 0.207 | 29.628 ± 0.166 | -0.290 ± 0.261 | -3.52 | 9 | 0.09773 | not_detected |
| compressor-bass | 46.032 ± 3.447 | 44.048 ± 0.297 | -1.984 ± 3.436 | -1.825 | 9 | 1 | not_detected |
| compressor-chords | 160.885 ± 0.405 | 155.641 ± 0.369 | -5.244 ± 0.645 | -25.71 | 9 | 3.834e-08 | faster |
| delay-lead | 31.009 ± 0.152 | 30.727 ± 0.127 | -0.281 ± 0.213 | -4.176 | 9 | 0.04305 | faster |
| ping-pong-keys | 145.710 ± 0.773 | 144.278 ± 0.365 | -1.432 ± 0.656 | -6.897 | 9 | 0.001915 | faster |
| reverb-pad | 238.612 ± 0.544 | 234.115 ± 0.171 | -4.497 ± 0.566 | -25.14 | 9 | 4.544e-08 | faster |
| chorus-pad | 235.930 ± 3.577 | 230.338 ± 0.165 | -5.592 ± 3.542 | -4.992 | 9 | 0.0142 | faster |
| flanger-lead | 33.910 ± 0.130 | 33.727 ± 0.222 | -0.183 ± 0.204 | -2.843 | 9 | 0.2511 | not_detected |
| phaser-keys | 163.246 ± 2.445 | 157.027 ± 0.507 | -6.219 ± 2.563 | -7.672 | 9 | 0.0009262 | faster |
| eq-keys | 156.830 ± 0.883 | 151.026 ± 0.773 | -5.804 ± 1.123 | -16.34 | 9 | 1.924e-06 | faster |
| limiter-chords | 149.587 ± 0.800 | 144.185 ± 0.913 | -5.402 ± 1.366 | -12.5 | 9 | 1.843e-05 | faster |
| chain-pad | 254.851 ± 0.830 | 250.938 ± 1.547 | -3.913 ± 1.859 | -6.655 | 9 | 0.002331 | faster |
| chain-lead | 63.761 ± 0.294 | 63.665 ± 0.230 | -0.096 ± 0.371 | -0.8188 | 9 | 1 | not_detected |
| release-tail | 63.476 ± 0.314 | 60.402 ± 0.233 | -3.074 ± 0.416 | -23.37 | 9 | 8.486e-08 | faster |
| idle-pad | 3.376 ± 0.110 | 3.325 ± 0.069 | -0.051 ± 0.096 | -1.671 | 9 | 1 | not_detected |
| auto-cutoff | 185.076 ± 1.889 | 181.374 ± 2.839 | -3.702 ± 1.780 | -6.576 | 9 | 0.00245 | faster |
| auto-resonance | 206.162 ± 1.594 | 201.750 ± 1.947 | -4.412 ± 2.373 | -5.88 | 9 | 0.005163 | faster |
| auto-cutoff-amount | 249.841 ± 1.981 | 244.001 ± 0.602 | -5.840 ± 2.290 | -8.065 | 9 | 0.0006433 | faster |
| auto-drive | 223.048 ± 0.875 | 218.428 ± 2.132 | -4.621 ± 2.176 | -6.714 | 9 | 0.002266 | faster |
| auto-mix | 217.028 ± 0.478 | 211.038 ± 0.455 | -5.991 ± 0.720 | -26.31 | 9 | 3.199e-08 | faster |
| auto-pan | 203.706 ± 1.690 | 209.584 ± 34.714 | 5.878 ± 34.071 | 0.5456 | 9 | 1 | not_detected |
| auto-volume | 186.637 ± 0.378 | 183.493 ± 2.363 | -3.144 ± 2.409 | -4.127 | 9 | 0.04372 | faster |
| auto-width | 197.521 ± 1.845 | 192.938 ± 0.431 | -4.584 ± 2.000 | -7.246 | 9 | 0.001354 | faster |
| auto-phase-mod | 152.813 ± 1.626 | 152.113 ± 0.459 | -0.699 ± 1.611 | -1.373 | 9 | 1 | not_detected |
| auto-pitch-bend | 80.584 ± 2.963 | 79.208 ± 0.467 | -1.376 ± 2.973 | -1.463 | 9 | 1 | not_detected |
| auto-eq-frequency | 219.831 ± 5.691 | 213.396 ± 0.328 | -6.435 ± 5.609 | -3.628 | 9 | 0.08801 | not_detected |
| auto-delay-feedback | 71.154 ± 1.155 | 71.650 ± 0.362 | 0.496 ± 1.302 | 1.206 | 9 | 1 | not_detected |
| auto-reverb-mix | 283.394 ± 2.008 | 279.945 ± 0.909 | -3.449 ± 1.932 | -5.646 | 9 | 0.006304 | faster |
| auto-chorus-depth | 276.972 ± 0.288 | 275.468 ± 0.843 | -1.504 ± 0.811 | -5.864 | 9 | 0.005163 | faster |
| auto-phaser-center | 205.709 ± 0.692 | 202.188 ± 0.764 | -3.520 ± 1.121 | -9.932 | 9 | 0.0001212 | faster |
| auto-compressor-threshold | 222.878 ± 0.405 | 221.067 ± 1.570 | -1.810 ± 1.688 | -3.392 | 9 | 0.1116 | not_detected |

mainからAFX22の共用cache・AFX23の左右連続状態を含む+107/−51行、AFX23からは固定二重forへの+4/−2行。依存追加0。

44.1/48/96kHz、270条件16,929,000frameでmain/AFX23双方とbit一致、RMS/peak差0。

actual standard cgu16のVoice::generate_sampleでmask部分はtest/jneと一段時だけ32byte zero storeへ簡約。二段時のload/store・反復は消失。

AFX22→AFX23ではsample本体stack168Bとstack参照115命令が不変、総命令1640→1616。spill増大ではなくhot pathのflatten残存を確認。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-filter-stereo-fixed/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx24-filter-stereo-fixed/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
