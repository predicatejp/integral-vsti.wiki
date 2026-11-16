# Filterの左右積分器をSIMD lane順に保持する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：左右の積分器を別々のscalar状態からpack/scatterする処理を省き、共用cacheと合わせて1VoiceのFilterを小さくする。

比較：`a01-avx2-fma` → `afx23-filter-stereo`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：不採用。全41ケースは2短縮15差未検出24悪化。独立Filterの静的命令削減がSynthの速度改善へ繋がらなかった。

有意短縮 2、差未検出 15、有意悪化 24。
変更後の最大ケース平均：298.340 ns／ステレオサンプル。200 ns以下は24/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-filter-stereo/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.287 ± 0.080 | 18.331 ± 0.109 | 0.044 ± 0.146 | 0.9546 | 9 | 1 | not_detected |
| saw-bass | 35.847 ± 0.237 | 35.437 ± 1.308 | -0.409 ± 1.222 | -1.059 | 9 | 1 | not_detected |
| triangle-pluck | 52.329 ± 1.602 | 52.600 ± 0.488 | 0.270 ± 1.857 | 0.4601 | 9 | 1 | not_detected |
| square-lead | 27.755 ± 0.183 | 27.876 ± 0.187 | 0.120 ± 0.336 | 1.132 | 9 | 1 | not_detected |
| saw-chords | 149.587 ± 0.236 | 165.737 ± 0.472 | 16.150 ± 0.613 | 83.28 | 9 | 9.991e-13 | slower |
| slow-pad | 229.038 ± 0.554 | 241.860 ± 0.290 | 12.822 ± 0.589 | 68.88 | 9 | 5.065e-12 | slower |
| three-osc-keys | 139.490 ± 0.262 | 139.557 ± 0.245 | 0.068 ± 0.345 | 0.6199 | 9 | 1 | not_detected |
| phase-mod-bell | 141.686 ± 0.331 | 140.674 ± 0.208 | -1.012 ± 0.397 | -8.062 | 9 | 0.0003955 | faster |
| portamento-lead | 36.983 ± 0.348 | 37.011 ± 0.238 | 0.029 ± 0.324 | 0.2798 | 9 | 1 | not_detected |
| soft-bass | 43.729 ± 0.191 | 43.071 ± 0.277 | -0.658 ± 0.285 | -7.288 | 9 | 0.0008319 | faster |
| hard-lead | 30.007 ± 0.384 | 30.342 ± 0.809 | 0.335 ± 0.993 | 1.068 | 9 | 1 | not_detected |
| compressor-bass | 44.866 ± 0.191 | 44.414 ± 0.409 | -0.452 ± 0.380 | -3.768 | 9 | 0.06202 | not_detected |
| compressor-chords | 162.252 ± 4.097 | 177.094 ± 0.421 | 14.843 ± 4.153 | 11.3 | 9 | 2.693e-05 | slower |
| delay-lead | 30.975 ± 0.226 | 31.053 ± 0.189 | 0.078 ± 0.296 | 0.8334 | 9 | 1 | not_detected |
| ping-pong-keys | 145.412 ± 0.314 | 144.740 ± 0.367 | -0.673 ± 0.554 | -3.843 | 9 | 0.05924 | not_detected |
| reverb-pad | 238.612 ± 0.620 | 251.438 ± 0.491 | 12.826 ± 0.754 | 53.81 | 9 | 4.387e-11 | slower |
| chorus-pad | 234.863 ± 0.860 | 247.725 ± 0.504 | 12.862 ± 1.056 | 38.52 | 9 | 6.915e-10 | slower |
| flanger-lead | 34.288 ± 1.019 | 34.240 ± 0.641 | -0.048 ± 1.309 | -0.1154 | 9 | 1 | not_detected |
| phaser-keys | 162.604 ± 0.238 | 178.748 ± 0.354 | 16.144 ± 0.407 | 125.5 | 9 | 2.625e-14 | slower |
| eq-keys | 156.917 ± 1.446 | 172.672 ± 1.072 | 15.755 ± 1.864 | 26.73 | 9 | 1.595e-08 | slower |
| limiter-chords | 149.865 ± 0.346 | 165.579 ± 0.210 | 15.714 ± 0.378 | 131.4 | 9 | 1.779e-14 | slower |
| chain-pad | 254.677 ± 0.423 | 267.914 ± 0.935 | 13.237 ± 0.886 | 47.25 | 9 | 1.28e-10 | slower |
| chain-lead | 63.787 ± 0.371 | 63.915 ± 0.252 | 0.128 ± 0.307 | 1.316 | 9 | 1 | not_detected |
| release-tail | 63.498 ± 0.338 | 79.566 ± 0.489 | 16.068 ± 0.406 | 125.1 | 9 | 2.649e-14 | slower |
| idle-pad | 3.422 ± 0.055 | 3.396 ± 0.078 | -0.026 ± 0.089 | -0.9282 | 9 | 1 | not_detected |
| auto-cutoff | 184.056 ± 0.338 | 206.722 ± 1.135 | 22.666 ± 1.009 | 71.06 | 9 | 3.941e-12 | slower |
| auto-resonance | 205.455 ± 0.801 | 220.627 ± 0.352 | 15.172 ± 0.916 | 52.36 | 9 | 5.431e-11 | slower |
| auto-cutoff-amount | 249.749 ± 1.303 | 272.143 ± 1.209 | 22.394 ± 1.092 | 64.87 | 9 | 8.438e-12 | slower |
| auto-drive | 223.594 ± 1.090 | 244.319 ± 0.513 | 20.725 ± 1.377 | 47.59 | 9 | 1.24e-10 | slower |
| auto-mix | 217.075 ± 0.588 | 237.905 ± 6.628 | 20.830 ± 6.706 | 9.823 | 9 | 8.301e-05 | slower |
| auto-pan | 203.319 ± 0.914 | 227.855 ± 0.359 | 24.537 ± 0.999 | 77.66 | 9 | 1.822e-12 | slower |
| auto-volume | 187.212 ± 1.529 | 208.790 ± 0.560 | 21.578 ± 1.753 | 38.92 | 9 | 6.545e-10 | slower |
| auto-width | 198.131 ± 1.772 | 221.989 ± 0.362 | 23.858 ± 1.925 | 39.19 | 9 | 6.383e-10 | slower |
| auto-phase-mod | 152.846 ± 1.434 | 151.992 ± 1.253 | -0.854 ± 1.852 | -1.458 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.391 ± 0.331 | 79.720 ± 0.332 | 0.329 ± 0.508 | 2.046 | 9 | 0.9237 | not_detected |
| auto-eq-frequency | 218.136 ± 1.397 | 240.676 ± 1.470 | 22.540 ± 2.209 | 32.27 | 9 | 3.235e-09 | slower |
| auto-delay-feedback | 70.706 ± 0.387 | 71.693 ± 0.343 | 0.987 ± 0.539 | 5.797 | 9 | 0.004167 | slower |
| auto-reverb-mix | 282.482 ± 0.552 | 298.340 ± 1.768 | 15.857 ± 1.861 | 26.95 | 9 | 1.549e-08 | slower |
| auto-chorus-depth | 280.449 ± 6.143 | 294.500 ± 0.858 | 14.051 ± 6.138 | 7.239 | 9 | 0.0008319 | slower |
| auto-phaser-center | 206.472 ± 1.870 | 230.712 ± 0.763 | 24.240 ± 1.745 | 43.93 | 9 | 2.378e-10 | slower |
| auto-compressor-threshold | 225.097 ± 5.366 | 247.920 ± 0.898 | 22.823 ± 5.206 | 13.86 | 9 | 4.914e-06 | slower |

FilterはStereoSvfStage×2＋共用係数cacheを所有し、積分器は[帯域の左右,低域の左右]の2配列へ置く。単体Svfのscalar処理とcacheは維持する。

式/演算順は元のSSE2のままで、FMAを導入しない。Filterは112B（main256B、AFX22 112B）、単体Svf64B。

main/AFX22双方と270実行16,929,000frameでbit一致、単体Svf45実行2,821,500sampleも一致、10unit合格。

cgu1静的Filter命令数main360→AFX22 360→AFX23 347、branch55→58。単体Svf157は維持。

通常Filterだけを使うcrateのdead-code lintも警告なし。本体と既存テスト参照の調整を含め+107/−53行、依存0。

Saw Chords約+16ns、Slow Pad約+12.8ns、auto Pan約+24.5ns。実際の標準binaryのVoice生成関数をAFX22と比較している。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-filter-stereo/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/afx23-filter-stereo/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
