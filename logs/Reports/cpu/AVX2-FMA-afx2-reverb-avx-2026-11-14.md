# AFX2: Reverbの8線更新を独立ループへ分離

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：遅延バッファ読出しと出力加算に混在していた8線の低域更新を、4lane SIMDへまとめられるか。

比較：`a01-avx2-fma` → `afx2-reverb-avx`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：2短縮・39差未検出・悪化0。Reverb Padは約0.54ns短縮したが、Reverb Mix automationの差は検出されず、製品統合は行わない。安全RustによるSIMD生成の比較資料として保持する。

有意短縮 2、差未検出 39、有意悪化 0。
変更後の最大ケース平均：283.394 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx2-reverb-avx/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.407 ± 0.172 | 18.381 ± 0.177 | -0.027 ± 0.292 | -0.2914 | 9 | 1 | not_detected |
| saw-bass | 35.783 ± 0.156 | 35.653 ± 0.163 | -0.131 ± 0.213 | -1.937 | 9 | 1 | not_detected |
| triangle-pluck | 52.186 ± 0.318 | 52.450 ± 2.218 | 0.263 ± 2.351 | 0.354 | 9 | 1 | not_detected |
| square-lead | 27.766 ± 0.322 | 27.771 ± 0.156 | 0.005 ± 0.389 | 0.04144 | 9 | 1 | not_detected |
| saw-chords | 149.703 ± 0.527 | 150.871 ± 2.816 | 1.168 ± 2.786 | 1.326 | 9 | 1 | not_detected |
| slow-pad | 229.752 ± 3.527 | 228.788 ± 0.357 | -0.963 ± 3.658 | -0.8328 | 9 | 1 | not_detected |
| three-osc-keys | 139.406 ± 0.299 | 139.330 ± 0.262 | -0.076 ± 0.450 | -0.5332 | 9 | 1 | not_detected |
| phase-mod-bell | 141.283 ± 0.175 | 141.337 ± 0.281 | 0.054 ± 0.293 | 0.5822 | 9 | 1 | not_detected |
| portamento-lead | 36.945 ± 0.318 | 37.291 ± 0.815 | 0.346 ± 0.904 | 1.208 | 9 | 1 | not_detected |
| soft-bass | 43.748 ± 0.465 | 43.624 ± 0.259 | -0.124 ± 0.625 | -0.6284 | 9 | 1 | not_detected |
| hard-lead | 29.882 ± 0.185 | 29.843 ± 0.139 | -0.040 ± 0.252 | -0.4954 | 9 | 1 | not_detected |
| compressor-bass | 47.496 ± 4.869 | 45.050 ± 0.302 | -2.445 ± 5.076 | -1.523 | 9 | 1 | not_detected |
| compressor-chords | 160.909 ± 0.524 | 161.068 ± 0.978 | 0.159 ± 1.099 | 0.4582 | 9 | 1 | not_detected |
| delay-lead | 31.093 ± 0.388 | 31.110 ± 0.264 | 0.017 ± 0.387 | 0.1372 | 9 | 1 | not_detected |
| ping-pong-keys | 145.182 ± 0.394 | 145.126 ± 0.445 | -0.056 ± 0.425 | -0.4167 | 9 | 1 | not_detected |
| reverb-pad | 238.261 ± 0.267 | 237.724 ± 0.242 | -0.537 ± 0.343 | -4.956 | 9 | 0.03141 | faster |
| chorus-pad | 234.465 ± 0.235 | 234.587 ± 0.266 | 0.122 ± 0.343 | 1.127 | 9 | 1 | not_detected |
| flanger-lead | 34.092 ± 0.498 | 34.056 ± 0.219 | -0.036 ± 0.603 | -0.19 | 9 | 1 | not_detected |
| phaser-keys | 162.213 ± 0.217 | 162.417 ± 0.529 | 0.205 ± 0.559 | 1.157 | 9 | 1 | not_detected |
| eq-keys | 155.991 ± 0.192 | 156.414 ± 0.943 | 0.423 ± 0.856 | 1.565 | 9 | 1 | not_detected |
| limiter-chords | 149.235 ± 0.267 | 149.712 ± 1.263 | 0.477 ± 1.201 | 1.256 | 9 | 1 | not_detected |
| chain-pad | 254.114 ± 0.222 | 253.904 ± 0.659 | -0.210 ± 0.587 | -1.132 | 9 | 1 | not_detected |
| chain-lead | 63.667 ± 0.274 | 63.699 ± 0.275 | 0.032 ± 0.434 | 0.236 | 9 | 1 | not_detected |
| release-tail | 63.735 ± 0.309 | 62.958 ± 0.181 | -0.777 ± 0.222 | -11.09 | 9 | 6.148e-05 | faster |
| idle-pad | 3.274 ± 0.094 | 3.256 ± 0.097 | -0.019 ± 0.118 | -0.5 | 9 | 1 | not_detected |
| auto-cutoff | 184.875 ± 1.700 | 184.190 ± 0.462 | -0.685 ± 1.836 | -1.179 | 9 | 1 | not_detected |
| auto-resonance | 205.140 ± 0.535 | 205.009 ± 0.267 | -0.131 ± 0.626 | -0.66 | 9 | 1 | not_detected |
| auto-cutoff-amount | 248.912 ± 0.528 | 248.948 ± 0.569 | 0.035 ± 0.799 | 0.1403 | 9 | 1 | not_detected |
| auto-drive | 223.162 ± 0.793 | 223.266 ± 0.663 | 0.103 ± 1.109 | 0.2951 | 9 | 1 | not_detected |
| auto-mix | 217.180 ± 0.566 | 216.649 ± 0.263 | -0.531 ± 0.597 | -2.811 | 9 | 0.794 | not_detected |
| auto-pan | 204.512 ± 2.868 | 203.439 ± 1.949 | -1.073 ± 3.789 | -0.8957 | 9 | 1 | not_detected |
| auto-volume | 186.859 ± 1.495 | 186.809 ± 1.607 | -0.050 ± 2.232 | -0.0709 | 9 | 1 | not_detected |
| auto-width | 197.458 ± 1.434 | 196.838 ± 0.382 | -0.620 ± 1.698 | -1.155 | 9 | 1 | not_detected |
| auto-phase-mod | 152.401 ± 1.084 | 151.905 ± 0.357 | -0.497 ± 1.297 | -1.211 | 9 | 1 | not_detected |
| auto-pitch-bend | 81.774 ± 5.794 | 79.565 ± 0.693 | -2.209 ± 5.987 | -1.167 | 9 | 1 | not_detected |
| auto-eq-frequency | 218.257 ± 1.451 | 217.525 ± 0.491 | -0.731 ± 1.674 | -1.382 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.828 ± 0.413 | 70.953 ± 0.551 | 0.124 ± 0.742 | 0.5296 | 9 | 1 | not_detected |
| auto-reverb-mix | 282.781 ± 0.771 | 283.394 ± 2.028 | 0.613 ± 2.146 | 0.9029 | 9 | 1 | not_detected |
| auto-chorus-depth | 277.157 ± 0.396 | 277.737 ± 1.061 | 0.579 ± 0.980 | 1.869 | 9 | 1 | not_detected |
| auto-phaser-center | 205.629 ± 1.278 | 206.918 ± 1.964 | 1.289 ± 2.691 | 1.515 | 9 | 1 | not_detected |
| auto-compressor-threshold | 223.399 ± 1.046 | 224.437 ± 3.991 | 1.038 ± 4.246 | 0.7734 | 9 | 1 | not_detected |

wet・feedbackの総和の算術順は維持し、低域更新だけを別ループへ移した。追加State・unsafe・依存0、局所配列64 bytes。+AVX2コンパイルで4lane更新×2を確認し、関数の静的命令数323→318。72条件・6,841,800ステレオframeで全bit一致、4単体テスト合格。prepare上限・失敗、reset、Size/Decay/Damping変更を含む。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx2-reverb-avx/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx2-reverb-avx/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
