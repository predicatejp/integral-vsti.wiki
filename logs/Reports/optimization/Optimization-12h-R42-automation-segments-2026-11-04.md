# R42-automation-segments: 変更点の境界だけで一定区間とランプを分ける

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

変更点の適用後、次の点まで各キューが一定かを一度だけ分類する。全て一定なら系列生成、1本でもランプなら境界まで従来の1サンプル生成を行う。ParameterPointsへのキャッシュ追加は不要。同値中間点も補間の起点なので省かない。基点0f73c89。

## 判断

そのままでは採用しない。Cutoffは24.06%有意短縮したが、Sine +3.55%、3発振器Keys +0.50%が有意悪化した。109テスト、実VST3の複数キュー57音声条件は完全一致。一定区間で変更適用の大きな本体を持たない呼出し構造へ分けるR43で、軽い音色への影響を切り分ける。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 実際のVST3 SAMPLE64

19ケース、10ブロック、音声バッファ256サンプル、seed=120455。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R42-automation-segments/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 17.039 ± 0.129 | 17.645 ± 0.259 | 0.606 ± 0.327 | 0.372 … 0.840 | 5.853 (9) | 0.0002429 | 0.004372 | True |
| saw-bass | 10 | 37.008 ± 0.253 | 37.036 ± 0.335 | 0.028 ± 0.330 | -0.208 … 0.265 | 0.2727 (9) | 0.7912 | 1 | True |
| triangle-pluck | 10 | 57.681 ± 0.307 | 57.706 ± 0.498 | 0.025 ± 0.639 | -0.432 … 0.482 | 0.1244 (9) | 0.9037 | 1 | True |
| square-lead | 10 | 35.276 ± 0.211 | 35.520 ± 0.292 | 0.244 ± 0.252 | 0.064 … 0.424 | 3.063 (9) | 0.0135 | 0.2025 | True |
| saw-chords | 10 | 190.468 ± 1.330 | 190.330 ± 0.650 | -0.139 ± 1.467 | -1.188 … 0.910 | -0.2993 (9) | 0.7715 | 1 | True |
| slow-pad | 10 | 284.238 ± 1.878 | 284.807 ± 2.040 | 0.569 ± 2.341 | -1.106 … 2.243 | 0.7685 (9) | 0.4619 | 1 | True |
| three-osc-keys | 10 | 186.857 ± 0.344 | 187.785 ± 0.728 | 0.928 ± 0.552 | 0.533 … 1.323 | 5.315 (9) | 0.0004844 | 0.008235 | True |
| phase-mod-bell | 10 | 115.342 ± 0.366 | 118.750 ± 4.352 | 3.408 ± 4.454 | 0.221 … 6.594 | 2.419 (9) | 0.03865 | 0.5024 | True |
| soft-bass | 10 | 46.764 ± 0.215 | 46.737 ± 0.360 | -0.027 ± 0.386 | -0.303 … 0.249 | -0.2211 (9) | 0.83 | 1 | True |
| hard-lead | 10 | 41.506 ± 0.228 | 41.418 ± 0.193 | -0.088 ± 0.335 | -0.328 … 0.152 | -0.8314 (9) | 0.4272 | 1 | True |
| idle-pad | 10 | 2.366 ± 0.051 | 2.321 ± 0.036 | -0.044 ± 0.059 | -0.087 … -0.002 | -2.366 (9) | 0.04217 | 0.506 | True |
| auto-cutoff | 10 | 251.813 ± 1.932 | 191.235 ± 0.576 | -60.578 ± 2.137 | -62.107 … -59.049 | -89.64 (9) | 1.357e-14 | 2.577e-13 | True |
| auto-resonance | 10 | 272.221 ± 0.729 | 273.059 ± 0.907 | 0.838 ± 0.998 | 0.124 … 1.552 | 2.654 (9) | 0.02629 | 0.3681 | True |
| auto-drive | 10 | 498.921 ± 1.401 | 498.494 ± 0.863 | -0.427 ± 1.516 | -1.512 … 0.657 | -0.8917 (9) | 0.3957 | 1 | True |
| auto-mix | 10 | 496.999 ± 1.970 | 497.690 ± 0.751 | 0.691 ± 1.804 | -0.599 … 1.981 | 1.211 (9) | 0.2566 | 1 | True |
| auto-pan | 10 | 286.169 ± 3.245 | 284.014 ± 1.969 | -2.155 ± 3.325 | -4.534 … 0.224 | -2.049 (9) | 0.07067 | 0.7774 | True |
| auto-volume | 10 | 265.829 ± 0.796 | 267.085 ± 2.260 | 1.255 ± 2.513 | -0.543 … 3.053 | 1.579 (9) | 0.1487 | 1 | True |
| auto-width | 10 | 279.902 ± 0.780 | 280.238 ± 0.910 | 0.336 ± 1.172 | -0.503 … 1.174 | 0.9057 (9) | 0.3887 | 1 | True |
| auto-phase-mod | 10 | 170.992 ± 0.509 | 172.028 ± 0.553 | 1.036 ± 0.846 | 0.431 … 1.641 | 3.873 (9) | 0.00377 | 0.06032 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R42-automation-segments/after.patch)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R42-automation-segments/before.patch)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R42-automation-segments/metadata.json)
- [multiqueue/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R42-automation-segments/multiqueue/audio.json)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R42-automation-segments/paired.json)
