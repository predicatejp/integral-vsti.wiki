# A03：4値単位のAVX差分mask

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：134個のパラメーター比較を4lane比較＋movemaskへ単純化する。

比較：`a01-avx2-fma` → `a03-avx-mask`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：全41ケースで差未検出。単独採用の根拠なし。

有意短縮 0、差未検出 41、有意悪化 0。
変更後の最大ケース平均：280.769 ns／ステレオサンプル。200 ns以下は26/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a03-avx-mask/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.398 ± 0.155 | 18.323 ± 0.206 | -0.075 ± 0.304 | -0.7757 | 9 | 1 | not_detected |
| saw-bass | 35.828 ± 0.186 | 35.688 ± 0.239 | -0.140 ± 0.230 | -1.931 | 9 | 1 | not_detected |
| triangle-pluck | 51.981 ± 0.240 | 51.837 ± 0.271 | -0.144 ± 0.386 | -1.181 | 9 | 1 | not_detected |
| square-lead | 27.659 ± 0.137 | 27.666 ± 0.177 | 0.008 ± 0.282 | 0.08725 | 9 | 1 | not_detected |
| saw-chords | 149.425 ± 0.348 | 149.742 ± 0.850 | 0.317 ± 0.909 | 1.103 | 9 | 1 | not_detected |
| slow-pad | 229.305 ± 2.296 | 229.848 ± 4.081 | 0.544 ± 1.806 | 0.9523 | 9 | 1 | not_detected |
| three-osc-keys | 139.560 ± 0.351 | 139.415 ± 0.454 | -0.145 ± 0.658 | -0.6976 | 9 | 1 | not_detected |
| phase-mod-bell | 141.221 ± 0.266 | 141.539 ± 0.310 | 0.318 ± 0.511 | 1.965 | 9 | 1 | not_detected |
| portamento-lead | 36.851 ± 0.255 | 36.732 ± 0.258 | -0.119 ± 0.356 | -1.059 | 9 | 1 | not_detected |
| soft-bass | 43.903 ± 1.033 | 43.605 ± 0.256 | -0.299 ± 0.832 | -1.135 | 9 | 1 | not_detected |
| hard-lead | 29.844 ± 0.199 | 29.880 ± 0.194 | 0.036 ± 0.253 | 0.4554 | 9 | 1 | not_detected |
| compressor-bass | 45.311 ± 0.964 | 44.880 ± 0.168 | -0.431 ± 0.998 | -1.366 | 9 | 1 | not_detected |
| compressor-chords | 160.987 ± 0.514 | 163.912 ± 5.216 | 2.924 ± 5.017 | 1.843 | 9 | 1 | not_detected |
| delay-lead | 31.135 ± 0.258 | 31.005 ± 0.330 | -0.131 ± 0.296 | -1.397 | 9 | 1 | not_detected |
| ping-pong-keys | 145.369 ± 0.335 | 145.497 ± 0.420 | 0.128 ± 0.606 | 0.6699 | 9 | 1 | not_detected |
| reverb-pad | 238.209 ± 0.268 | 238.720 ± 0.912 | 0.511 ± 0.971 | 1.665 | 9 | 1 | not_detected |
| chorus-pad | 234.679 ± 0.460 | 234.907 ± 1.441 | 0.228 ± 1.623 | 0.444 | 9 | 1 | not_detected |
| flanger-lead | 33.926 ± 0.274 | 33.875 ± 0.184 | -0.050 ± 0.309 | -0.5148 | 9 | 1 | not_detected |
| phaser-keys | 162.295 ± 0.317 | 163.799 ± 4.693 | 1.504 ± 4.732 | 1.005 | 9 | 1 | not_detected |
| eq-keys | 156.401 ± 0.698 | 156.458 ± 1.479 | 0.057 ± 1.751 | 0.1028 | 9 | 1 | not_detected |
| limiter-chords | 149.556 ± 0.492 | 150.239 ± 2.388 | 0.683 ± 2.262 | 0.9547 | 9 | 1 | not_detected |
| chain-pad | 254.809 ± 0.948 | 255.722 ± 3.499 | 0.914 ± 3.431 | 0.842 | 9 | 1 | not_detected |
| chain-lead | 64.176 ± 1.696 | 63.736 ± 0.266 | -0.440 ± 1.747 | -0.7971 | 9 | 1 | not_detected |
| release-tail | 63.508 ± 0.132 | 63.462 ± 0.304 | -0.047 ± 0.267 | -0.5535 | 9 | 1 | not_detected |
| idle-pad | 3.421 ± 0.159 | 3.326 ± 0.109 | -0.095 ± 0.155 | -1.923 | 9 | 1 | not_detected |
| auto-cutoff | 184.627 ± 0.817 | 181.589 ± 5.105 | -3.038 ± 4.648 | -2.067 | 9 | 1 | not_detected |
| auto-resonance | 206.276 ± 3.504 | 206.973 ± 4.952 | 0.697 ± 6.044 | 0.3648 | 9 | 1 | not_detected |
| auto-cutoff-amount | 249.067 ± 0.481 | 247.664 ± 4.468 | -1.403 ± 4.257 | -1.042 | 9 | 1 | not_detected |
| auto-drive | 222.942 ± 0.700 | 222.871 ± 4.047 | -0.071 ± 3.898 | -0.05782 | 9 | 1 | not_detected |
| auto-mix | 217.300 ± 0.742 | 217.973 ± 4.520 | 0.674 ± 4.285 | 0.4973 | 9 | 1 | not_detected |
| auto-pan | 204.537 ± 3.079 | 205.538 ± 7.644 | 1.001 ± 8.206 | 0.3857 | 9 | 1 | not_detected |
| auto-volume | 198.945 ± 40.095 | 188.689 ± 2.555 | -10.257 ± 39.535 | -0.8204 | 9 | 1 | not_detected |
| auto-width | 198.041 ± 1.662 | 201.061 ± 7.904 | 3.020 ± 7.332 | 1.303 | 9 | 1 | not_detected |
| auto-phase-mod | 152.042 ± 0.408 | 152.032 ± 4.391 | -0.010 ± 4.367 | -0.007056 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.942 ± 1.270 | 79.526 ± 1.369 | -0.415 ± 1.764 | -0.7444 | 9 | 1 | not_detected |
| auto-eq-frequency | 218.673 ± 2.735 | 218.072 ± 3.004 | -0.601 ± 4.412 | -0.4306 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.715 ± 0.285 | 69.386 ± 4.508 | -1.329 ± 4.634 | -0.907 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.451 ± 0.630 | 280.769 ± 4.165 | -1.681 ± 4.503 | -1.181 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.339 ± 0.568 | 274.530 ± 3.620 | -2.808 ± 3.317 | -2.678 | 9 | 1 | not_detected |
| auto-phaser-center | 206.787 ± 1.576 | 205.294 ± 5.006 | -1.493 ± 5.091 | -0.9273 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.242 ± 1.011 | 220.328 ± 4.541 | -2.915 ± 4.344 | -2.122 | 9 | 1 | not_detected |



[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a03-avx-mask/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/a03-avx-mask/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
