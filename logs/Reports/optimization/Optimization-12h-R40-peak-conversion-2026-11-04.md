# R40-peak-conversion: 表示用ピークのf32換算を区間末尾へ移す

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

SAMPLE64ではf64のピークを求め、区間末尾で一度だけ表示用f32へ換算する。R35の左右別ピーク変数は追加せず、無音フラグの計算順も維持する。基点cbdd7d2。

## 判断

採用を保留する。Saw chordsの0.22%短縮が有意、残る18ケースは差未検出だった。最適化対象のcast回数は減るが、広い音色で明確な改善を示す結果にはならなかった。実VST3の複数キュー・44.1/48/96 kHzの57音声条件は完全一致した。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 実際のVST3 SAMPLE64

19ケース、10ブロック、音声バッファ256サンプル、seed=120453。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R40-peak-conversion/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 15.401 ± 0.201 | 15.367 ± 0.204 | -0.034 ± 0.194 | -0.173 … 0.104 | -0.5618 (9) | 0.5879 | 1 | True |
| saw-bass | 10 | 32.454 ± 0.078 | 32.571 ± 0.178 | 0.117 ± 0.223 | -0.042 … 0.277 | 1.666 (9) | 0.13 | 1 | True |
| triangle-pluck | 10 | 54.229 ± 0.239 | 54.101 ± 0.125 | -0.127 ± 0.235 | -0.296 … 0.041 | -1.711 (9) | 0.1212 | 1 | True |
| square-lead | 10 | 33.757 ± 0.142 | 33.579 ± 0.112 | -0.178 ± 0.192 | -0.315 … -0.041 | -2.939 (9) | 0.01653 | 0.281 | True |
| saw-chords | 10 | 183.475 ± 0.290 | 183.063 ± 0.066 | -0.412 ± 0.309 | -0.634 … -0.191 | -4.212 (9) | 0.002267 | 0.04306 | True |
| slow-pad | 10 | 273.692 ± 2.040 | 272.759 ± 0.584 | -0.933 ± 2.265 | -2.553 … 0.687 | -1.302 (9) | 0.2251 | 1 | True |
| three-osc-keys | 10 | 179.683 ± 0.271 | 180.254 ± 0.760 | 0.571 ± 0.556 | 0.174 … 0.969 | 3.25 (9) | 0.01 | 0.1801 | True |
| phase-mod-bell | 10 | 105.786 ± 0.437 | 105.953 ± 0.197 | 0.167 ± 0.481 | -0.177 … 0.511 | 1.097 (9) | 0.3012 | 1 | True |
| soft-bass | 10 | 42.297 ± 0.187 | 42.409 ± 0.163 | 0.113 ± 0.267 | -0.079 … 0.304 | 1.333 (9) | 0.2154 | 1 | True |
| hard-lead | 10 | 39.678 ± 0.126 | 39.759 ± 0.189 | 0.081 ± 0.257 | -0.103 … 0.265 | 0.9955 (9) | 0.3455 | 1 | True |
| idle-pad | 10 | 2.364 ± 0.101 | 2.421 ± 0.081 | 0.057 ± 0.141 | -0.044 … 0.158 | 1.277 (9) | 0.2336 | 1 | True |
| auto-cutoff | 10 | 250.984 ± 1.644 | 250.978 ± 2.091 | -0.006 ± 3.113 | -2.233 … 2.220 | -0.006296 (9) | 0.9951 | 1 | True |
| auto-resonance | 10 | 269.777 ± 0.875 | 269.863 ± 0.972 | 0.086 ± 1.404 | -0.918 … 1.091 | 0.1946 (9) | 0.8501 | 1 | True |
| auto-drive | 10 | 499.993 ± 2.549 | 498.649 ± 1.062 | -1.344 ± 2.229 | -2.938 … 0.250 | -1.907 (9) | 0.08889 | 1 | True |
| auto-mix | 10 | 498.612 ± 0.855 | 497.945 ± 1.771 | -0.668 ± 2.191 | -2.235 … 0.899 | -0.964 (9) | 0.3602 | 1 | True |
| auto-pan | 10 | 283.139 ± 1.708 | 282.602 ± 0.821 | -0.537 ± 2.267 | -2.159 … 1.085 | -0.7493 (9) | 0.4728 | 1 | True |
| auto-volume | 10 | 265.510 ± 0.711 | 265.287 ± 0.577 | -0.223 ± 0.847 | -0.829 … 0.383 | -0.8338 (9) | 0.426 | 1 | True |
| auto-width | 10 | 277.828 ± 2.215 | 278.243 ± 2.586 | 0.416 ± 3.160 | -1.845 … 2.676 | 0.4158 (9) | 0.6873 | 1 | True |
| auto-phase-mod | 10 | 167.235 ± 0.692 | 167.936 ± 0.343 | 0.701 ± 0.842 | 0.099 … 1.304 | 2.634 (9) | 0.02717 | 0.4347 | True |

## 波形比較 audio

57条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R40-peak-conversion/audio/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R40-peak-conversion/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R40-peak-conversion/audio/audio.json)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R40-peak-conversion/before.patch)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R40-peak-conversion/paired.json)
- [source-metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R40-peak-conversion/source-metadata.json)
