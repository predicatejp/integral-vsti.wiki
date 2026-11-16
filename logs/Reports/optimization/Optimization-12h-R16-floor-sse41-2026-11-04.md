# R16-floor-sse41: 位相折返しのfloorをSSE4.1で局所置換する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

ADAAの周期分解に使うfloorが汎用ビルドでは関数呼出しになる。SSE4.1対応を実行時に確認し、roundsdで切り下げる。非対応CPUは既存floorを使う。検出処理は初期化時に一度呼んで準備するが、対応フラグの分岐は各floorに残る。

## 条件

標準19ケースのDSP直接生成。比較元27ecc45。

19ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120416で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用しない。Modベルが0.69%有意に悪化し、有意な短縮は得られなかった。命令単体の置換だけでは、判定や呼出し構造の費用を回収できない。次はADAA関数全体を特殊化し、floorごとの判定を減らす。12急変条件はf64・f32とも全サンプル一致した。

[[logs/assets/optimization-12h-2026-11-04/R16-floor-sse41/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 36.986 ± 0.065 | 37.623 ± 2.219 | 0.637 ± 2.233 | -0.960 … 2.235 | 0.9023 (9) | 0.3904 | 1 | True |
| saw-bass | 10 | 61.852 ± 0.421 | 61.828 ± 0.319 | -0.024 ± 0.367 | -0.287 … 0.239 | -0.2074 (9) | 0.8403 | 1 | True |
| triangle-pluck | 10 | 114.491 ± 0.223 | 115.847 ± 3.334 | 1.356 ± 3.425 | -1.094 … 3.806 | 1.252 (9) | 0.2421 | 1 | True |
| square-lead | 10 | 61.119 ± 0.273 | 61.139 ± 0.362 | 0.020 ± 0.297 | -0.193 … 0.232 | 0.2083 (9) | 0.8397 | 1 | True |
| saw-chords | 10 | 368.354 ± 5.546 | 364.575 ± 1.103 | -3.779 ± 4.841 | -7.242 … -0.316 | -2.468 (9) | 0.03566 | 0.6063 | True |
| slow-pad | 10 | 466.963 ± 1.688 | 466.593 ± 1.701 | -0.371 ± 2.651 | -2.267 … 1.525 | -0.4423 (9) | 0.6687 | 1 | True |
| three-osc-keys | 10 | 306.147 ± 2.966 | 305.587 ± 1.263 | -0.559 ± 2.977 | -2.689 … 1.570 | -0.5942 (9) | 0.567 | 1 | True |
| phase-mod-bell | 10 | 175.316 ± 0.428 | 176.530 ± 0.678 | 1.214 ± 0.546 | 0.823 … 1.604 | 7.032 (9) | 6.107e-05 | 0.00116 | True |
| soft-bass | 10 | 86.462 ± 0.467 | 88.840 ± 5.499 | 2.377 ± 5.603 | -1.631 … 6.385 | 1.342 (9) | 0.2125 | 1 | True |
| hard-lead | 10 | 71.967 ± 0.249 | 72.009 ± 0.339 | 0.042 ± 0.244 | -0.133 … 0.216 | 0.5406 (9) | 0.6019 | 1 | True |
| idle-pad | 10 | 139.777 ± 1.231 | 139.124 ± 1.106 | -0.654 ± 1.826 | -1.960 … 0.653 | -1.131 (9) | 0.2871 | 1 | True |
| auto-cutoff | 10 | 378.690 ± 1.795 | 378.408 ± 1.388 | -0.282 ± 2.119 | -1.798 … 1.234 | -0.4208 (9) | 0.6838 | 1 | True |
| auto-resonance | 10 | 419.393 ± 1.772 | 419.468 ± 1.402 | 0.075 ± 2.256 | -1.539 … 1.689 | 0.1054 (9) | 0.9184 | 1 | True |
| auto-drive | 10 | 603.838 ± 2.285 | 601.081 ± 0.774 | -2.758 ± 2.585 | -4.607 … -0.909 | -3.374 (9) | 0.008203 | 0.1477 | True |
| auto-mix | 10 | 602.626 ± 2.381 | 601.728 ± 2.900 | -0.898 ± 4.066 | -3.807 … 2.010 | -0.6988 (9) | 0.5023 | 1 | True |
| auto-pan | 10 | 412.167 ± 3.727 | 409.158 ± 1.451 | -3.008 ± 4.215 | -6.024 … 0.007 | -2.257 (9) | 0.05046 | 0.8074 | True |
| auto-volume | 10 | 391.275 ± 3.169 | 391.124 ± 3.254 | -0.151 ± 1.254 | -1.048 … 0.746 | -0.3809 (9) | 0.7121 | 1 | True |
| auto-width | 10 | 405.898 ± 4.698 | 403.323 ± 1.195 | -2.575 ± 4.301 | -5.652 … 0.502 | -1.893 (9) | 0.09091 | 1 | True |
| auto-phase-mod | 10 | 207.341 ± 1.865 | 206.845 ± 2.035 | -0.496 ± 2.906 | -2.575 … 1.583 | -0.5398 (9) | 0.6025 | 1 | True |

## 波形比較

stress: 12条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R16-floor-sse41/stress/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R16-floor-sse41/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R16-floor-sse41/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R16-floor-sse41/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R16-floor-sse41/after.patch)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R16-floor-sse41/stress/audio.json)
