# R46-constant-series-boundary: 一定区間生成のコードを独立させる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

R42の一定区間検出に加え、固定長バッファを持つ系列生成の入口をinlineしない共有関数へ分ける。最新の位相変調系列化後のba2b8f2を基点とし、インライン展開と呼出しの費用を比較する。

## 判断

採用しない。Cutoffは23.56%有意短縮したが、固定音色7ケースで0.35〜3.85%、未発音で64.55%有意に悪化した。関数を分けただけでは、小さい一定区間ごとの呼出し費用を回収できなかった。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 実際のVST3 SAMPLE64

19ケース、10ブロック、音声バッファ256サンプル、seed=120459。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R46-constant-series-boundary/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 15.791 ± 1.745 | 16.296 ± 0.155 | 0.505 ± 1.800 | -0.783 … 1.792 | 0.8865 (9) | 0.3984 | 1 | True |
| saw-bass | 10 | 36.875 ± 0.165 | 38.296 ± 0.312 | 1.421 ± 0.411 | 1.127 … 1.715 | 10.93 (9) | 1.696e-06 | 2.375e-05 | True |
| triangle-pluck | 10 | 57.773 ± 0.276 | 59.037 ± 0.417 | 1.264 ± 0.463 | 0.933 … 1.596 | 8.631 (9) | 1.201e-05 | 0.0001561 | True |
| square-lead | 10 | 35.314 ± 0.214 | 36.582 ± 0.280 | 1.268 ± 0.226 | 1.106 … 1.430 | 17.72 (9) | 2.627e-08 | 4.203e-07 | True |
| saw-chords | 10 | 190.320 ± 0.599 | 191.704 ± 1.162 | 1.384 ± 1.514 | 0.301 … 2.467 | 2.891 (9) | 0.01784 | 0.1784 | True |
| slow-pad | 10 | 284.487 ± 0.738 | 285.496 ± 0.852 | 1.009 ± 0.572 | 0.601 … 1.418 | 5.585 (9) | 0.0003407 | 0.004089 | True |
| three-osc-keys | 10 | 188.171 ± 2.425 | 188.758 ± 0.585 | 0.588 ± 2.679 | -1.329 … 2.504 | 0.6938 (9) | 0.5053 | 1 | True |
| phase-mod-bell | 10 | 89.526 ± 0.533 | 91.552 ± 1.226 | 2.026 ± 1.292 | 1.102 … 2.951 | 4.958 (9) | 0.000783 | 0.008613 | True |
| soft-bass | 10 | 46.780 ± 0.271 | 48.293 ± 0.415 | 1.513 ± 0.305 | 1.295 … 1.731 | 15.68 (9) | 7.686e-08 | 1.153e-06 | True |
| hard-lead | 10 | 40.901 ± 0.193 | 42.168 ± 0.236 | 1.267 ± 0.107 | 1.191 … 1.344 | 37.43 (9) | 3.44e-11 | 5.849e-10 | True |
| idle-pad | 10 | 2.301 ± 0.046 | 3.786 ± 0.065 | 1.485 ± 0.090 | 1.421 … 1.550 | 52.32 (9) | 1.711e-12 | 3.081e-11 | True |
| auto-cutoff | 10 | 251.853 ± 3.300 | 192.514 ± 0.795 | -59.339 ± 3.441 | -61.801 … -56.877 | -54.53 (9) | 1.18e-12 | 2.241e-11 | True |
| auto-resonance | 10 | 273.270 ± 2.610 | 272.076 ± 0.785 | -1.194 ± 3.016 | -3.351 … 0.964 | -1.252 (9) | 0.2422 | 1 | True |
| auto-drive | 10 | 497.016 ± 1.206 | 499.805 ± 4.220 | 2.788 ± 4.081 | -0.131 … 5.708 | 2.161 (9) | 0.05902 | 0.5311 | True |
| auto-mix | 10 | 496.696 ± 4.064 | 498.529 ± 2.866 | 1.833 ± 5.519 | -2.115 … 5.781 | 1.05 (9) | 0.3209 | 1 | True |
| auto-pan | 10 | 283.686 ± 0.626 | 284.663 ± 1.773 | 0.977 ± 2.099 | -0.525 … 2.478 | 1.472 (9) | 0.1752 | 1 | True |
| auto-volume | 10 | 265.808 ± 1.019 | 265.826 ± 0.772 | 0.019 ± 1.069 | -0.746 … 0.784 | 0.05508 (9) | 0.9573 | 1 | True |
| auto-width | 10 | 279.741 ± 2.534 | 280.712 ± 2.499 | 0.972 ± 3.871 | -1.797 … 3.741 | 0.794 (9) | 0.4476 | 1 | True |
| auto-phase-mod | 10 | 167.978 ± 2.259 | 167.815 ± 1.712 | -0.162 ± 2.654 | -2.061 … 1.736 | -0.1935 (9) | 0.8508 | 1 | True |

## 波形比較 audio

57条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R46-constant-series-boundary/audio/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R46-constant-series-boundary/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R46-constant-series-boundary/audio/audio.json)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R46-constant-series-boundary/before.patch)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R46-constant-series-boundary/paired.json)
