# l02-limiter-size-cast

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：既に範囲が決まる内部値の検証または型変換を省略できるか調べる。

比較：`a01-avx2-fma` → `l02-limiter-size-cast`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：短縮幅が小さく、意図した処理の改善を十分に裏付けられないため統合しない。

有意短縮 1、差未検出 40、有意悪化 0。
変更後の最大ケース平均：282.663 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/l02-limiter-size-cast/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.368 ± 0.200 | 18.396 ± 0.172 | 0.028 ± 0.253 | 0.344 | 9 | 1 | not_detected |
| saw-bass | 36.101 ± 1.151 | 35.807 ± 0.221 | -0.294 ± 1.230 | -0.7562 | 9 | 1 | not_detected |
| triangle-pluck | 52.296 ± 0.663 | 52.208 ± 0.876 | -0.088 ± 0.966 | -0.2877 | 9 | 1 | not_detected |
| square-lead | 28.104 ± 0.663 | 27.715 ± 0.183 | -0.389 ± 0.672 | -1.832 | 9 | 1 | not_detected |
| saw-chords | 150.205 ± 0.902 | 149.443 ± 0.461 | -0.762 ± 1.046 | -2.303 | 9 | 1 | not_detected |
| slow-pad | 229.055 ± 0.409 | 229.650 ± 3.587 | 0.595 ± 3.620 | 0.5196 | 9 | 1 | not_detected |
| three-osc-keys | 139.755 ± 0.258 | 139.639 ± 0.423 | -0.116 ± 0.458 | -0.8014 | 9 | 1 | not_detected |
| phase-mod-bell | 141.590 ± 0.549 | 141.437 ± 0.352 | -0.152 ± 0.541 | -0.8912 | 9 | 1 | not_detected |
| portamento-lead | 36.785 ± 0.235 | 36.769 ± 0.452 | -0.017 ± 0.485 | -0.1082 | 9 | 1 | not_detected |
| soft-bass | 43.719 ± 0.354 | 43.521 ± 0.207 | -0.198 ± 0.344 | -1.82 | 9 | 1 | not_detected |
| hard-lead | 29.957 ± 0.255 | 29.828 ± 0.262 | -0.129 ± 0.283 | -1.444 | 9 | 1 | not_detected |
| compressor-bass | 44.906 ± 0.186 | 44.970 ± 0.310 | 0.065 ± 0.368 | 0.5552 | 9 | 1 | not_detected |
| compressor-chords | 161.233 ± 0.735 | 160.657 ± 0.223 | -0.576 ± 0.656 | -2.774 | 9 | 0.8434 | not_detected |
| delay-lead | 30.905 ± 0.210 | 30.975 ± 0.204 | 0.069 ± 0.333 | 0.6593 | 9 | 1 | not_detected |
| ping-pong-keys | 145.529 ± 0.458 | 145.326 ± 0.295 | -0.203 ± 0.617 | -1.042 | 9 | 1 | not_detected |
| reverb-pad | 238.925 ± 1.540 | 239.292 ± 2.254 | 0.368 ± 3.057 | 0.3802 | 9 | 1 | not_detected |
| chorus-pad | 234.752 ± 0.659 | 235.803 ± 3.782 | 1.051 ± 3.911 | 0.8499 | 9 | 1 | not_detected |
| flanger-lead | 34.006 ± 0.248 | 33.897 ± 0.191 | -0.110 ± 0.300 | -1.156 | 9 | 1 | not_detected |
| phaser-keys | 162.771 ± 0.649 | 163.007 ± 1.848 | 0.237 ± 1.996 | 0.3748 | 9 | 1 | not_detected |
| eq-keys | 156.499 ± 0.860 | 157.877 ± 4.549 | 1.378 ± 4.587 | 0.9502 | 9 | 1 | not_detected |
| limiter-chords | 149.667 ± 0.290 | 149.490 ± 0.340 | -0.177 ± 0.225 | -2.493 | 9 | 1 | not_detected |
| chain-pad | 254.801 ± 0.421 | 254.901 ± 0.670 | 0.099 ± 0.724 | 0.4333 | 9 | 1 | not_detected |
| chain-lead | 63.892 ± 0.282 | 63.430 ± 0.136 | -0.461 ± 0.293 | -4.983 | 9 | 0.03101 | faster |
| release-tail | 63.604 ± 0.447 | 63.627 ± 0.298 | 0.024 ± 0.416 | 0.1785 | 9 | 1 | not_detected |
| idle-pad | 3.379 ± 0.126 | 3.371 ± 0.119 | -0.008 ± 0.157 | -0.1681 | 9 | 1 | not_detected |
| auto-cutoff | 185.520 ± 1.989 | 184.653 ± 0.997 | -0.868 ± 1.363 | -2.013 | 9 | 1 | not_detected |
| auto-resonance | 206.836 ± 4.958 | 205.667 ± 2.886 | -1.169 ± 5.957 | -0.6204 | 9 | 1 | not_detected |
| auto-cutoff-amount | 248.595 ± 0.258 | 248.448 ± 0.726 | -0.147 ± 0.863 | -0.5372 | 9 | 1 | not_detected |
| auto-drive | 223.519 ± 0.886 | 221.965 ± 0.832 | -1.554 ± 1.353 | -3.633 | 9 | 0.2183 | not_detected |
| auto-mix | 218.509 ± 3.512 | 217.380 ± 3.205 | -1.129 ± 5.128 | -0.6961 | 9 | 1 | not_detected |
| auto-pan | 212.089 ± 28.836 | 203.153 ± 0.803 | -8.936 ± 28.901 | -0.9778 | 9 | 1 | not_detected |
| auto-volume | 186.697 ± 1.205 | 186.562 ± 0.931 | -0.134 ± 1.392 | -0.3051 | 9 | 1 | not_detected |
| auto-width | 196.963 ± 0.554 | 197.343 ± 0.728 | 0.380 ± 1.139 | 1.056 | 9 | 1 | not_detected |
| auto-phase-mod | 153.507 ± 3.147 | 153.530 ± 1.692 | 0.022 ± 2.891 | 0.02452 | 9 | 1 | not_detected |
| auto-pitch-bend | 80.081 ± 1.073 | 79.636 ± 0.501 | -0.445 ± 1.218 | -1.156 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.422 ± 0.623 | 218.335 ± 2.397 | 0.913 ± 2.562 | 1.127 | 9 | 1 | not_detected |
| auto-delay-feedback | 71.203 ± 0.902 | 70.810 ± 0.693 | -0.393 ± 1.082 | -1.148 | 9 | 1 | not_detected |
| auto-reverb-mix | 283.289 ± 1.654 | 282.663 ± 1.510 | -0.626 ± 2.003 | -0.9889 | 9 | 1 | not_detected |
| auto-chorus-depth | 278.589 ± 2.977 | 277.108 ± 0.432 | -1.481 ± 3.036 | -1.543 | 9 | 1 | not_detected |
| auto-phaser-center | 206.273 ± 1.426 | 205.405 ± 0.393 | -0.867 ± 1.557 | -1.762 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.048 ± 0.535 | 223.242 ± 0.660 | 0.194 ± 0.891 | 0.6899 | 9 | 1 | not_detected |

全41ケースの波形fingerprintは一致。変更量と安全性根拠を要する実装の追加に対して、速度効果を比較する。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/l02-limiter-size-cast/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/l02-limiter-size-cast/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
