# O07：ADAAの3点を4laneで並列評価

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：3つの原始関数を同じ演算順のままAVX2で同時評価する。

比較：`a01-avx2-fma` → `o07-adaa-three`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：2短縮・36差未検出・3悪化。固定PMが142.23→153.17 nsへ悪化するため採用しない。

有意短縮 2、差未検出 36、有意悪化 3。
変更後の最大ケース平均：281.630 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o07-adaa-three/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.359 ± 0.233 | 18.367 ± 0.199 | 0.008 ± 0.339 | 0.07589 | 9 | 1 | not_detected |
| saw-bass | 36.462 ± 2.336 | 35.776 ± 0.219 | -0.686 ± 2.375 | -0.9136 | 9 | 1 | not_detected |
| triangle-pluck | 52.122 ± 0.471 | 51.960 ± 0.244 | -0.162 ± 0.406 | -1.264 | 9 | 1 | not_detected |
| square-lead | 27.823 ± 0.254 | 27.772 ± 0.200 | -0.051 ± 0.290 | -0.5536 | 9 | 1 | not_detected |
| saw-chords | 149.684 ± 1.132 | 152.021 ± 5.479 | 2.337 ± 5.763 | 1.282 | 9 | 1 | not_detected |
| slow-pad | 228.551 ± 0.179 | 228.984 ± 0.463 | 0.433 ± 0.514 | 2.666 | 9 | 0.8768 | not_detected |
| three-osc-keys | 141.683 ± 4.267 | 139.452 ± 0.309 | -2.232 ± 4.227 | -1.67 | 9 | 1 | not_detected |
| phase-mod-bell | 142.230 ± 1.989 | 153.170 ± 0.355 | 10.940 ± 2.036 | 16.99 | 9 | 1.521e-06 | slower |
| portamento-lead | 36.717 ± 0.159 | 36.947 ± 0.170 | 0.230 ± 0.252 | 2.887 | 9 | 0.6293 | not_detected |
| soft-bass | 43.628 ± 0.273 | 43.564 ± 0.299 | -0.065 ± 0.363 | -0.5649 | 9 | 1 | not_detected |
| hard-lead | 29.887 ± 0.171 | 30.307 ± 0.716 | 0.420 ± 0.696 | 1.908 | 9 | 1 | not_detected |
| compressor-bass | 44.983 ± 0.158 | 46.152 ± 3.580 | 1.169 ± 3.564 | 1.037 | 9 | 1 | not_detected |
| compressor-chords | 161.948 ± 1.760 | 161.112 ± 1.628 | -0.837 ± 2.387 | -1.109 | 9 | 1 | not_detected |
| delay-lead | 31.034 ± 0.344 | 31.031 ± 0.276 | -0.003 ± 0.408 | -0.02357 | 9 | 1 | not_detected |
| ping-pong-keys | 146.904 ± 4.242 | 157.257 ± 0.523 | 10.353 ± 4.210 | 7.776 | 9 | 0.001026 | slower |
| reverb-pad | 238.328 ± 0.663 | 238.670 ± 0.426 | 0.342 ± 0.809 | 1.336 | 9 | 1 | not_detected |
| chorus-pad | 234.591 ± 0.351 | 234.824 ± 0.664 | 0.233 ± 0.611 | 1.207 | 9 | 1 | not_detected |
| flanger-lead | 33.883 ± 0.177 | 33.867 ± 0.215 | -0.016 ± 0.229 | -0.2159 | 9 | 1 | not_detected |
| phaser-keys | 162.775 ± 0.933 | 162.050 ± 0.173 | -0.725 ± 0.978 | -2.344 | 9 | 1 | not_detected |
| eq-keys | 156.258 ± 0.542 | 155.939 ± 0.625 | -0.319 ± 0.884 | -1.14 | 9 | 1 | not_detected |
| limiter-chords | 150.929 ± 4.395 | 150.443 ± 3.108 | -0.486 ± 5.045 | -0.3046 | 9 | 1 | not_detected |
| chain-pad | 254.426 ± 0.427 | 254.554 ± 0.389 | 0.128 ± 0.606 | 0.6666 | 9 | 1 | not_detected |
| chain-lead | 63.727 ± 0.269 | 64.103 ± 1.977 | 0.376 ± 2.106 | 0.5643 | 9 | 1 | not_detected |
| release-tail | 63.715 ± 0.356 | 63.601 ± 0.291 | -0.114 ± 0.437 | -0.8245 | 9 | 1 | not_detected |
| idle-pad | 3.445 ± 0.125 | 3.412 ± 0.144 | -0.033 ± 0.099 | -1.051 | 9 | 1 | not_detected |
| auto-cutoff | 190.502 ± 19.975 | 183.790 ± 0.360 | -6.711 ± 20.134 | -1.054 | 9 | 1 | not_detected |
| auto-resonance | 205.588 ± 0.959 | 209.217 ± 15.092 | 3.629 ± 15.330 | 0.7486 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.200 ± 1.037 | 247.554 ± 1.030 | -1.646 ± 1.548 | -3.362 | 9 | 0.3009 | not_detected |
| auto-drive | 223.786 ± 1.149 | 220.071 ± 0.353 | -3.715 ± 1.231 | -9.545 | 9 | 0.0002 | faster |
| auto-mix | 217.182 ± 0.731 | 213.483 ± 0.271 | -3.699 ± 0.807 | -14.49 | 9 | 5.952e-06 | faster |
| auto-pan | 203.617 ± 1.926 | 203.924 ± 3.306 | 0.307 ± 4.023 | 0.2416 | 9 | 1 | not_detected |
| auto-volume | 189.624 ± 5.874 | 186.337 ± 0.424 | -3.287 ± 5.562 | -1.869 | 9 | 1 | not_detected |
| auto-width | 198.066 ± 1.718 | 196.564 ± 0.551 | -1.501 ± 1.806 | -2.629 | 9 | 0.9048 | not_detected |
| auto-phase-mod | 152.228 ± 0.317 | 162.291 ± 1.298 | 10.063 ± 1.353 | 23.52 | 9 | 8.867e-08 | slower |
| auto-pitch-bend | 80.134 ± 2.909 | 79.373 ± 0.360 | -0.761 ± 2.972 | -0.8097 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.368 ± 0.636 | 217.340 ± 2.308 | -0.028 ± 2.339 | -0.03839 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.818 ± 0.386 | 70.777 ± 0.388 | -0.041 ± 0.469 | -0.2738 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.987 ± 1.206 | 281.630 ± 2.013 | -1.358 ± 2.516 | -1.706 | 9 | 1 | not_detected |
| auto-chorus-depth | 278.559 ± 4.480 | 276.016 ± 1.379 | -2.542 ± 4.749 | -1.693 | 9 | 1 | not_detected |
| auto-phaser-center | 205.738 ± 1.109 | 204.811 ± 0.437 | -0.927 ± 1.265 | -2.316 | 9 | 1 | not_detected |
| auto-compressor-threshold | 222.910 ± 0.604 | 222.543 ± 2.071 | -0.367 ± 2.264 | -0.5124 | 9 | 1 | not_detected |

[1,152条件の精度比較](AVX2-FMA-o07-precision-2026-11-14)。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o07-adaa-three/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o07-adaa-three/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
