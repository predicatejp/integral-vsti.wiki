# Chorusの4tap有効性判定の集約

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：左右各2tapの有効性をまとめて照合し、全履歴が読める経路の重複分岐を減らす。

比較：`a01-avx2-fma` → `afx21-chorus-warmup`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：採用しない。意図したChorus Pad・AutoChorus・Flangerはいずれも有意な短縮を検出せず、無関係なAutoDriveだけ短縮した。

有意短縮 1、差未検出 40、有意悪化 0。
変更後の最大ケース平均：283.555 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx21-chorus-warmup/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.400 ± 0.172 | 18.252 ± 0.195 | -0.148 ± 0.198 | -2.36 | 9 | 1 | not_detected |
| saw-bass | 35.697 ± 0.200 | 35.746 ± 0.132 | 0.049 ± 0.296 | 0.522 | 9 | 1 | not_detected |
| triangle-pluck | 51.837 ± 0.307 | 52.223 ± 0.434 | 0.387 ± 0.493 | 2.48 | 9 | 1 | not_detected |
| square-lead | 27.696 ± 0.220 | 27.750 ± 0.261 | 0.054 ± 0.405 | 0.4243 | 9 | 1 | not_detected |
| saw-chords | 149.710 ± 0.440 | 149.886 ± 2.249 | 0.176 ± 2.376 | 0.2345 | 9 | 1 | not_detected |
| slow-pad | 230.457 ± 4.142 | 228.632 ± 0.305 | -1.824 ± 4.197 | -1.375 | 9 | 1 | not_detected |
| three-osc-keys | 139.854 ± 0.741 | 139.932 ± 0.412 | 0.078 ± 0.643 | 0.3836 | 9 | 1 | not_detected |
| phase-mod-bell | 141.282 ± 0.227 | 141.824 ± 0.292 | 0.542 ± 0.430 | 3.982 | 9 | 0.1279 | not_detected |
| portamento-lead | 36.914 ± 0.276 | 36.781 ± 0.270 | -0.132 ± 0.473 | -0.8832 | 9 | 1 | not_detected |
| soft-bass | 43.588 ± 0.190 | 43.636 ± 0.210 | 0.048 ± 0.310 | 0.4893 | 9 | 1 | not_detected |
| hard-lead | 29.939 ± 0.248 | 29.938 ± 0.200 | -0.001 ± 0.303 | -0.01179 | 9 | 1 | not_detected |
| compressor-bass | 45.119 ± 0.384 | 45.015 ± 0.341 | -0.104 ± 0.489 | -0.67 | 9 | 1 | not_detected |
| compressor-chords | 161.045 ± 0.280 | 162.010 ± 4.457 | 0.965 ± 4.470 | 0.6824 | 9 | 1 | not_detected |
| delay-lead | 30.880 ± 0.179 | 30.908 ± 0.195 | 0.027 ± 0.185 | 0.4641 | 9 | 1 | not_detected |
| ping-pong-keys | 145.345 ± 0.337 | 145.606 ± 0.414 | 0.260 ± 0.563 | 1.462 | 9 | 1 | not_detected |
| reverb-pad | 240.127 ± 3.871 | 240.381 ± 4.805 | 0.254 ± 4.618 | 0.1741 | 9 | 1 | not_detected |
| chorus-pad | 236.044 ± 4.090 | 234.763 ± 0.225 | -1.280 ± 4.000 | -1.012 | 9 | 1 | not_detected |
| flanger-lead | 33.961 ± 0.225 | 34.119 ± 0.175 | 0.158 ± 0.227 | 2.198 | 9 | 1 | not_detected |
| phaser-keys | 162.498 ± 0.398 | 162.323 ± 0.463 | -0.175 ± 0.539 | -1.027 | 9 | 1 | not_detected |
| eq-keys | 157.723 ± 4.436 | 155.985 ± 0.390 | -1.738 ± 4.493 | -1.223 | 9 | 1 | not_detected |
| limiter-chords | 149.518 ± 0.333 | 150.619 ± 4.482 | 1.101 ± 4.627 | 0.7523 | 9 | 1 | not_detected |
| chain-pad | 255.080 ± 2.311 | 254.599 ± 0.295 | -0.481 ± 2.377 | -0.64 | 9 | 1 | not_detected |
| chain-lead | 63.780 ± 0.249 | 63.903 ± 0.640 | 0.122 ± 0.572 | 0.6759 | 9 | 1 | not_detected |
| release-tail | 63.735 ± 0.368 | 63.682 ± 0.723 | -0.053 ± 0.886 | -0.1877 | 9 | 1 | not_detected |
| idle-pad | 3.423 ± 0.109 | 3.428 ± 0.067 | 0.005 ± 0.124 | 0.1398 | 9 | 1 | not_detected |
| auto-cutoff | 184.729 ± 1.443 | 184.106 ± 0.405 | -0.622 ± 1.647 | -1.195 | 9 | 1 | not_detected |
| auto-resonance | 205.558 ± 1.317 | 204.678 ± 0.896 | -0.880 ± 1.464 | -1.901 | 9 | 1 | not_detected |
| auto-cutoff-amount | 248.979 ± 0.990 | 249.671 ± 2.180 | 0.692 ± 2.495 | 0.8769 | 9 | 1 | not_detected |
| auto-drive | 223.064 ± 0.466 | 220.531 ± 0.656 | -2.534 ± 0.554 | -14.47 | 9 | 6.311e-06 | faster |
| auto-mix | 218.302 ± 3.203 | 215.081 ± 1.008 | -3.221 ± 3.507 | -2.905 | 9 | 0.6809 | not_detected |
| auto-pan | 203.374 ± 1.180 | 202.879 ± 1.758 | -0.495 ± 2.412 | -0.6494 | 9 | 1 | not_detected |
| auto-volume | 186.430 ± 0.417 | 187.613 ± 1.992 | 1.183 ± 2.241 | 1.67 | 9 | 1 | not_detected |
| auto-width | 198.862 ± 3.396 | 196.090 ± 0.556 | -2.772 ± 3.561 | -2.462 | 9 | 1 | not_detected |
| auto-phase-mod | 152.513 ± 1.183 | 154.159 ± 1.276 | 1.646 ± 2.143 | 2.429 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.342 ± 0.439 | 79.811 ± 0.912 | 0.469 ± 1.022 | 1.451 | 9 | 1 | not_detected |
| auto-eq-frequency | 217.541 ± 0.990 | 217.366 ± 1.366 | -0.175 ± 1.274 | -0.4334 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.890 ± 0.325 | 70.619 ± 0.338 | -0.271 ± 0.544 | -1.573 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.528 ± 0.801 | 283.555 ± 4.507 | 1.027 ± 4.687 | 0.6926 | 9 | 1 | not_detected |
| auto-chorus-depth | 278.398 ± 2.907 | 280.162 ± 1.117 | 1.764 ± 3.278 | 1.701 | 9 | 1 | not_detected |
| auto-phaser-center | 205.462 ± 0.470 | 207.155 ± 6.034 | 1.692 ± 6.015 | 0.8897 | 9 | 1 | not_detected |
| auto-compressor-threshold | 222.809 ± 0.429 | 222.412 ± 0.566 | -0.397 ± 0.800 | -1.569 | 9 | 1 | not_detected |

valid==lenだけではLFO出力の上限を保証できないため、whole+1<validを左右とも実際に検査する。外れた場合は従来のtap別判定を残す。

State/unsafe/依存追加0、+26/−8行。

108条件10,262,700frameでbit一致、4単体テスト合格。

cgu1の全tap有効経路119→103命令。fallbackを含む関数全体は122→188命令に増える。

全41ケースは1短縮40差未検出。Chorus Pad236.044→234.763ns、AutoChorus278.398→280.162ns、Flanger33.961→34.119nsは全て差未検出。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx21-chorus-warmup/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx21-chorus-warmup/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
