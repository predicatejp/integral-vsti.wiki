# R23-primitive-pointers: ADAAのバンド情報を静的テーブル参照にする

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

ADAA Bankが2つのTable情報を複製しているため、選択された静的Tableへの参照だけを保持する。Bankは80から32バイトへ小さくなり、32Voice・3Oscillator・7Unison分の状態も縮小する。演算式とテーブル値は同じ。

## 条件

固定基準27ecc45との標準19ケース比較。O12の途中版・3ケース比較とは基点と測定範囲を区別する。

19ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120432で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

13ケースで0.59〜3.21%有意に短縮し、有意な悪化は検出しなかった。12急変条件はf64・f32とも全サンプル一致した。最新の統合候補でも20ブロックで効果を確認する。

[[logs/assets/optimization-12h-2026-11-04/R23-primitive-pointers/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 37.230 ± 0.471 | 36.162 ± 0.068 | -1.068 ± 0.474 | -1.407 … -0.729 | -7.121 (9) | 5.54e-05 | 0.0006398 | True |
| saw-bass | 10 | 61.773 ± 0.295 | 61.020 ± 0.231 | -0.754 ± 0.311 | -0.976 … -0.531 | -7.669 (9) | 3.099e-05 | 0.0004338 | True |
| triangle-pluck | 10 | 114.515 ± 0.252 | 112.981 ± 0.791 | -1.535 ± 0.765 | -2.082 … -0.987 | -6.343 (9) | 0.000134 | 0.00134 | True |
| square-lead | 10 | 61.851 ± 2.284 | 60.274 ± 0.154 | -1.576 ± 2.300 | -3.221 … 0.069 | -2.167 (9) | 0.05837 | 0.2335 | True |
| saw-chords | 10 | 366.284 ± 3.030 | 358.579 ± 0.886 | -7.705 ± 3.405 | -10.141 … -5.269 | -7.156 (9) | 5.332e-05 | 0.0006398 | True |
| slow-pad | 10 | 467.904 ± 2.370 | 458.133 ± 0.521 | -9.771 ± 2.244 | -11.377 … -8.166 | -13.77 (9) | 2.368e-07 | 4.025e-06 | True |
| three-osc-keys | 10 | 307.213 ± 4.127 | 297.344 ± 0.544 | -9.869 ± 4.200 | -12.873 … -6.864 | -7.43 (9) | 3.976e-05 | 0.0005169 | True |
| phase-mod-bell | 10 | 175.431 ± 0.472 | 174.078 ± 1.703 | -1.353 ± 1.600 | -2.497 … -0.209 | -2.674 (9) | 0.02544 | 0.1272 | True |
| soft-bass | 10 | 86.252 ± 0.055 | 85.746 ± 0.098 | -0.506 ± 0.104 | -0.580 … -0.432 | -15.42 (9) | 8.895e-08 | 1.601e-06 | True |
| hard-lead | 10 | 71.982 ± 0.273 | 71.553 ± 0.133 | -0.429 ± 0.352 | -0.680 … -0.177 | -3.855 (9) | 0.003879 | 0.03103 | True |
| idle-pad | 10 | 138.927 ± 0.821 | 139.008 ± 1.040 | 0.080 ± 1.229 | -0.799 … 0.960 | 0.2067 (9) | 0.8408 | 0.8408 | True |
| auto-cutoff | 10 | 377.831 ± 1.182 | 372.630 ± 1.157 | -5.201 ± 0.933 | -5.868 … -4.534 | -17.63 (9) | 2.747e-08 | 5.219e-07 | True |
| auto-resonance | 10 | 421.270 ± 2.024 | 414.174 ± 1.317 | -7.096 ± 2.726 | -9.046 … -5.146 | -8.232 (9) | 1.759e-05 | 0.0002639 | True |
| auto-drive | 10 | 602.463 ± 1.030 | 601.609 ± 1.493 | -0.854 ± 1.733 | -2.094 … 0.386 | -1.558 (9) | 0.1536 | 0.3317 | True |
| auto-mix | 10 | 603.114 ± 3.022 | 601.222 ± 0.801 | -1.892 ± 3.381 | -4.311 … 0.526 | -1.77 (9) | 0.1106 | 0.3317 | True |
| auto-pan | 10 | 413.844 ± 5.582 | 406.423 ± 1.585 | -7.421 ± 6.526 | -12.089 … -2.752 | -3.596 (9) | 0.005788 | 0.04052 | True |
| auto-volume | 10 | 390.640 ± 1.819 | 384.237 ± 1.125 | -6.403 ± 2.257 | -8.018 … -4.788 | -8.97 (9) | 8.777e-06 | 0.0001404 | True |
| auto-width | 10 | 406.370 ± 4.173 | 399.237 ± 1.310 | -7.133 ± 4.787 | -10.558 … -3.709 | -4.712 (9) | 0.001101 | 0.009908 | True |
| auto-phase-mod | 10 | 206.489 ± 1.075 | 205.337 ± 1.459 | -1.152 ± 1.260 | -2.053 … -0.251 | -2.891 (9) | 0.01785 | 0.1071 | True |

## 波形比較

stress: 12条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R23-primitive-pointers/stress/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R23-primitive-pointers/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R23-primitive-pointers/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R23-primitive-pointers/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R23-primitive-pointers/after.patch)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R23-primitive-pointers/stress/audio.json)
