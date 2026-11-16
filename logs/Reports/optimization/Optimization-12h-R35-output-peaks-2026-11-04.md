# R35-output-peaks: 左右ピークから無音フラグをまとめて求める

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

左右別のピークをローカル変数へ蓄積し、最後に無音フラグと表示用ピークを求める。サンプルごとの非ゼロビット更新とfloat64→float32変換を減らす。基点37da2ad。

## 判断

採用しない。Sineはfloat64で9.41%、float32で7.88%短縮したが、float64ではPad・Resonance・Pan・Volume・Width、float32ではSaw chords・Pad・Resonanceが有意に悪化した。2つのピーク変数を保持する変更を避け、変換だけを末尾へ移すR40を比較する。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 実際のVST3 SAMPLE64

19ケース、10ブロック、音声バッファ256サンプル、seed=120446。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R35-output-peaks/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 25.631 ± 0.160 | 23.219 ± 0.151 | -2.412 ± 0.217 | -2.568 … -2.256 | -35.08 (9) | 6.147e-11 | 1.106e-09 | True |
| saw-bass | 10 | 45.778 ± 0.072 | 45.028 ± 0.171 | -0.751 ± 0.157 | -0.863 … -0.638 | -15.08 (9) | 1.079e-07 | 1.403e-06 | True |
| triangle-pluck | 10 | 79.475 ± 0.182 | 77.805 ± 0.118 | -1.670 ± 0.241 | -1.842 … -1.498 | -21.95 (9) | 3.984e-09 | 6.375e-08 | True |
| square-lead | 10 | 47.093 ± 0.252 | 46.052 ± 0.333 | -1.041 ± 0.209 | -1.191 … -0.891 | -15.74 (9) | 7.439e-08 | 1.042e-06 | True |
| saw-chords | 10 | 257.678 ± 1.378 | 261.594 ± 4.376 | 3.916 ± 4.808 | 0.476 … 7.355 | 2.575 (9) | 0.02993 | 0.1387 | True |
| slow-pad | 10 | 355.237 ± 0.426 | 357.604 ± 0.747 | 2.368 ± 0.921 | 1.708 … 3.027 | 8.125 (9) | 1.955e-05 | 0.000176 | True |
| three-osc-keys | 10 | 241.047 ± 0.403 | 242.144 ± 1.308 | 1.097 ± 1.300 | 0.167 … 2.027 | 2.668 (9) | 0.0257 | 0.1387 | True |
| phase-mod-bell | 10 | 151.074 ± 0.776 | 150.731 ± 0.633 | -0.342 ± 0.857 | -0.956 … 0.271 | -1.264 (9) | 0.238 | 0.238 | True |
| soft-bass | 10 | 74.793 ± 0.326 | 72.239 ± 0.142 | -2.554 ± 0.243 | -2.728 … -2.380 | -33.18 (9) | 1.01e-10 | 1.717e-09 | True |
| hard-lead | 10 | 62.970 ± 0.231 | 60.253 ± 0.077 | -2.717 ± 0.204 | -2.863 … -2.570 | -42.03 (9) | 1.22e-11 | 2.317e-10 | True |
| idle-pad | 10 | 4.209 ± 0.041 | 3.386 ± 0.103 | -0.823 ± 0.126 | -0.913 … -0.733 | -20.67 (9) | 6.775e-09 | 1.016e-07 | True |
| auto-cutoff | 10 | 276.293 ± 1.735 | 278.564 ± 1.553 | 2.271 ± 2.628 | 0.391 … 4.150 | 2.733 (9) | 0.02311 | 0.1387 | True |
| auto-resonance | 10 | 301.866 ± 0.959 | 303.979 ± 1.248 | 2.113 ± 1.822 | 0.810 … 3.416 | 3.667 (9) | 0.005176 | 0.04141 | True |
| auto-drive | 10 | 532.347 ± 2.729 | 530.357 ± 0.694 | -1.990 ± 2.978 | -4.120 … 0.141 | -2.113 (9) | 0.06377 | 0.1913 | True |
| auto-mix | 10 | 531.315 ± 2.243 | 529.398 ± 0.769 | -1.917 ± 1.774 | -3.186 … -0.648 | -3.418 (9) | 0.007657 | 0.0536 | True |
| auto-pan | 10 | 307.864 ± 0.776 | 311.014 ± 1.097 | 3.150 ± 1.154 | 2.324 … 3.975 | 8.63 (9) | 1.202e-05 | 0.0001202 | True |
| auto-volume | 10 | 289.315 ± 0.666 | 292.335 ± 0.891 | 3.020 ± 0.749 | 2.484 … 3.556 | 12.75 (9) | 4.583e-07 | 5.5e-06 | True |
| auto-width | 10 | 303.026 ± 0.637 | 305.750 ± 0.473 | 2.724 ± 0.745 | 2.191 … 3.257 | 11.57 (9) | 1.051e-06 | 1.156e-05 | True |
| auto-phase-mod | 10 | 184.641 ± 1.427 | 186.635 ± 2.976 | 1.994 ± 3.639 | -0.609 … 4.597 | 1.733 (9) | 0.1172 | 0.2343 | True |

## 実際のVST3 SAMPLE32

19ケース、10ブロック、音声バッファ256サンプル、seed=120447。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R35-output-peaks/sample32-paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 25.525 ± 0.206 | 23.515 ± 0.429 | -2.011 ± 0.555 | -2.408 … -1.613 | -11.45 (9) | 1.147e-06 | 1.72e-05 | True |
| saw-bass | 10 | 46.054 ± 0.266 | 45.121 ± 0.070 | -0.933 ± 0.250 | -1.112 … -0.755 | -11.82 (9) | 8.749e-07 | 1.4e-05 | True |
| triangle-pluck | 10 | 79.868 ± 0.913 | 77.917 ± 0.280 | -1.951 ± 1.013 | -2.675 … -1.226 | -6.092 (9) | 0.0001809 | 0.002171 | True |
| square-lead | 10 | 46.994 ± 0.058 | 46.260 ± 0.207 | -0.734 ± 0.176 | -0.860 … -0.609 | -13.23 (9) | 3.348e-07 | 5.691e-06 | True |
| saw-chords | 10 | 257.633 ± 0.781 | 260.394 ± 0.735 | 2.761 ± 0.908 | 2.111 … 3.411 | 9.612 (9) | 4.968e-06 | 6.726e-05 | True |
| slow-pad | 10 | 355.156 ± 1.046 | 357.738 ± 0.505 | 2.582 ± 0.846 | 1.977 … 3.187 | 9.651 (9) | 4.804e-06 | 6.726e-05 | True |
| three-osc-keys | 10 | 241.367 ± 0.582 | 241.258 ± 0.809 | -0.109 ± 1.107 | -0.902 … 0.683 | -0.3123 (9) | 0.7619 | 1 | True |
| phase-mod-bell | 10 | 150.843 ± 0.347 | 150.913 ± 0.640 | 0.069 ± 0.667 | -0.408 … 0.547 | 0.3294 (9) | 0.7494 | 1 | True |
| soft-bass | 10 | 74.950 ± 1.214 | 73.250 ± 0.229 | -1.700 ± 1.255 | -2.598 … -0.802 | -4.282 (9) | 0.002043 | 0.02043 | True |
| hard-lead | 10 | 62.699 ± 0.223 | 61.264 ± 0.262 | -1.435 ± 0.225 | -1.596 … -1.274 | -20.2 (9) | 8.321e-09 | 1.498e-07 | True |
| idle-pad | 10 | 4.399 ± 0.038 | 3.529 ± 0.090 | -0.870 ± 0.108 | -0.947 … -0.792 | -25.44 (9) | 1.077e-09 | 2.046e-08 | True |
| auto-cutoff | 10 | 275.762 ± 1.075 | 279.821 ± 3.320 | 4.059 ± 3.768 | 1.364 … 6.755 | 3.406 (9) | 0.007793 | 0.05455 | True |
| auto-resonance | 10 | 301.770 ± 1.055 | 305.516 ± 2.540 | 3.746 ± 2.587 | 1.896 … 5.597 | 4.58 (9) | 0.001328 | 0.01461 | True |
| auto-drive | 10 | 532.284 ± 4.161 | 532.059 ± 3.231 | -0.225 ± 5.002 | -3.803 … 3.353 | -0.1422 (9) | 0.89 | 1 | True |
| auto-mix | 10 | 530.279 ± 0.687 | 531.345 ± 2.496 | 1.067 ± 2.061 | -0.408 … 2.541 | 1.636 (9) | 0.1362 | 0.6811 | True |
| auto-pan | 10 | 308.957 ± 2.799 | 310.158 ± 1.234 | 1.201 ± 3.415 | -1.242 … 3.644 | 1.112 (9) | 0.2948 | 1 | True |
| auto-volume | 10 | 290.114 ± 1.829 | 292.733 ± 1.837 | 2.619 ± 2.566 | 0.783 … 4.454 | 3.227 (9) | 0.01038 | 0.06226 | True |
| auto-width | 10 | 302.957 ± 0.868 | 305.950 ± 2.311 | 2.992 ± 2.710 | 1.054 … 4.931 | 3.491 (9) | 0.006815 | 0.05452 | True |
| auto-phase-mod | 10 | 184.326 ± 0.794 | 186.047 ± 1.488 | 1.721 ± 1.513 | 0.639 … 2.803 | 3.598 (9) | 0.005766 | 0.0519 | True |

## 波形比較 audio

57条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R35-output-peaks/audio/absolute-error.png|alt=最大絶対誤差]]

## 波形比較 sample32-audio

57条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R35-output-peaks/sample32-audio/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R35-output-peaks/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R35-output-peaks/audio/audio.json)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R35-output-peaks/before.patch)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R35-output-peaks/metadata.json)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R35-output-peaks/paired.json)
- [sample32-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R35-output-peaks/sample32-audio/audio.json)
- [sample32-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R35-output-peaks/sample32-paired.json)
