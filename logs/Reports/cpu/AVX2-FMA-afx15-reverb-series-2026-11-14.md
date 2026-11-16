# AFX15: Reverbの系列内呼出しを省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：定常系列のloop内へ同じsample本体を展開し、関数呼出し・係数とbuffer pointerの再loadを減らす。

比較：`a01-avx2-fma` → `afx15-reverb-series`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：不採用。3短縮37差未検出1悪化。狙ったReverbの2ケースには有意改善がなく、autoCompressorが約2ns悪化。

有意短縮 3、差未検出 37、有意悪化 1。
変更後の最大ケース平均：282.964 ns／ステレオサンプル。200 ns以下は27/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx15-reverb-series/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.315 ± 0.189 | 18.254 ± 0.157 | -0.061 ± 0.248 | -0.7804 | 9 | 1 | not_detected |
| saw-bass | 35.606 ± 0.159 | 36.177 ± 1.198 | 0.570 ± 1.205 | 1.497 | 9 | 1 | not_detected |
| triangle-pluck | 52.225 ± 0.276 | 51.970 ± 0.389 | -0.255 ± 0.459 | -1.754 | 9 | 1 | not_detected |
| square-lead | 27.707 ± 0.204 | 27.677 ± 0.190 | -0.030 ± 0.315 | -0.2984 | 9 | 1 | not_detected |
| saw-chords | 150.074 ± 1.341 | 149.305 ± 0.244 | -0.769 ± 1.497 | -1.624 | 9 | 1 | not_detected |
| slow-pad | 236.579 ± 19.683 | 228.597 ± 0.437 | -7.982 ± 19.708 | -1.281 | 9 | 1 | not_detected |
| three-osc-keys | 140.233 ± 1.099 | 139.836 ± 0.671 | -0.397 ± 1.375 | -0.9137 | 9 | 1 | not_detected |
| phase-mod-bell | 141.557 ± 0.374 | 141.685 ± 0.451 | 0.128 ± 0.562 | 0.7191 | 9 | 1 | not_detected |
| portamento-lead | 36.998 ± 0.587 | 36.794 ± 0.149 | -0.205 ± 0.609 | -1.064 | 9 | 1 | not_detected |
| soft-bass | 43.705 ± 0.277 | 43.671 ± 0.228 | -0.035 ± 0.316 | -0.3461 | 9 | 1 | not_detected |
| hard-lead | 29.950 ± 0.200 | 30.170 ± 0.323 | 0.219 ± 0.375 | 1.849 | 9 | 1 | not_detected |
| compressor-bass | 45.276 ± 1.070 | 45.024 ± 0.279 | -0.252 ± 1.240 | -0.643 | 9 | 1 | not_detected |
| compressor-chords | 162.397 ± 4.391 | 161.254 ± 1.423 | -1.143 ± 4.815 | -0.751 | 9 | 1 | not_detected |
| delay-lead | 30.963 ± 0.238 | 31.058 ± 0.268 | 0.096 ± 0.336 | 0.9015 | 9 | 1 | not_detected |
| ping-pong-keys | 145.555 ± 0.495 | 145.573 ± 0.536 | 0.018 ± 0.814 | 0.07025 | 9 | 1 | not_detected |
| reverb-pad | 238.526 ± 0.548 | 238.417 ± 3.449 | -0.109 ± 3.483 | -0.09938 | 9 | 1 | not_detected |
| chorus-pad | 234.738 ± 0.282 | 235.208 ± 2.689 | 0.470 ± 2.761 | 0.5386 | 9 | 1 | not_detected |
| flanger-lead | 34.120 ± 0.226 | 34.053 ± 0.224 | -0.068 ± 0.374 | -0.5725 | 9 | 1 | not_detected |
| phaser-keys | 163.150 ± 1.906 | 162.324 ± 0.505 | -0.826 ± 1.948 | -1.341 | 9 | 1 | not_detected |
| eq-keys | 156.444 ± 0.265 | 156.625 ± 1.873 | 0.181 ± 1.909 | 0.2998 | 9 | 1 | not_detected |
| limiter-chords | 149.823 ± 0.769 | 149.254 ± 0.312 | -0.568 ± 0.755 | -2.381 | 9 | 1 | not_detected |
| chain-pad | 256.028 ± 4.455 | 252.915 ± 0.387 | -3.113 ± 4.526 | -2.175 | 9 | 1 | not_detected |
| chain-lead | 63.722 ± 0.331 | 64.191 ± 1.418 | 0.469 ± 1.234 | 1.202 | 9 | 1 | not_detected |
| release-tail | 63.853 ± 0.438 | 62.123 ± 0.267 | -1.730 ± 0.567 | -9.655 | 9 | 0.0001867 | faster |
| idle-pad | 3.398 ± 0.089 | 3.388 ± 0.121 | -0.010 ± 0.143 | -0.2192 | 9 | 1 | not_detected |
| auto-cutoff | 184.116 ± 0.416 | 184.303 ± 0.692 | 0.187 ± 0.700 | 0.8457 | 9 | 1 | not_detected |
| auto-resonance | 205.391 ± 0.684 | 206.562 ± 5.061 | 1.172 ± 4.593 | 0.8068 | 9 | 1 | not_detected |
| auto-cutoff-amount | 250.716 ± 4.286 | 253.395 ± 9.518 | 2.679 ± 11.271 | 0.7516 | 9 | 1 | not_detected |
| auto-drive | 223.501 ± 0.918 | 220.603 ± 0.965 | -2.898 ± 1.474 | -6.218 | 9 | 0.005908 | faster |
| auto-mix | 217.156 ± 0.387 | 213.940 ± 0.727 | -3.216 ± 0.789 | -12.89 | 9 | 1.718e-05 | faster |
| auto-pan | 202.924 ± 0.436 | 209.640 ± 21.500 | 6.716 ± 21.546 | 0.9857 | 9 | 1 | not_detected |
| auto-volume | 186.453 ± 0.601 | 185.896 ± 0.296 | -0.556 ± 0.649 | -2.713 | 9 | 0.8602 | not_detected |
| auto-width | 197.920 ± 1.916 | 197.002 ± 0.418 | -0.918 ± 2.109 | -1.377 | 9 | 1 | not_detected |
| auto-phase-mod | 152.780 ± 1.327 | 154.522 ± 1.993 | 1.743 ± 1.918 | 2.873 | 9 | 0.6801 | not_detected |
| auto-pitch-bend | 79.573 ± 0.218 | 79.427 ± 0.346 | -0.147 ± 0.319 | -1.455 | 9 | 1 | not_detected |
| auto-eq-frequency | 219.448 ± 6.499 | 219.724 ± 4.268 | 0.276 ± 8.599 | 0.1013 | 9 | 1 | not_detected |
| auto-delay-feedback | 70.946 ± 0.954 | 71.313 ± 0.973 | 0.366 ± 1.461 | 0.7935 | 9 | 1 | not_detected |
| auto-reverb-mix | 283.967 ± 2.158 | 282.964 ± 5.062 | -1.003 ± 4.736 | -0.6696 | 9 | 1 | not_detected |
| auto-chorus-depth | 280.187 ± 5.966 | 279.041 ± 5.379 | -1.146 ± 8.982 | -0.4034 | 9 | 1 | not_detected |
| auto-phaser-center | 205.713 ± 0.763 | 206.070 ± 1.463 | 0.357 ± 1.761 | 0.6406 | 9 | 1 | not_detected |
| auto-compressor-threshold | 222.967 ± 0.339 | 224.987 ± 0.503 | 2.021 ± 0.497 | 12.86 | 9 | 1.718e-05 | slower |

公開sample入口はnoinline、private本体はalways inline、process_samplesで呼ぶ。EffectsのReverb系列分岐が新入口を使う。追加State/unsafe/依存0。72条件6,841,800frameでbaseline scalarとbit一致、4unit合格。長さ0/1/2/3/7/31/32/127/256の区間、reset/設定変更/不正prepare後を含む。asmでsampleごとのcallが消え、係数loadのloop外移動を確認。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx15-reverb-series/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx15-reverb-series/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
