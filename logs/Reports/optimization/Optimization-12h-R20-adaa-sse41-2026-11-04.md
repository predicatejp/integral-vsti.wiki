# R20-adaa-sse41: ADAA関数全体をSSE4.1で特殊化する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

R16でfloorごとに行っていたCPU対応判定を、ADAA second関数の入口へまとめる。対応CPUではSSE4.1版へ入り、floorをroundsdへ展開する。非対応CPUは既存の経路を使う。

## 条件

固定基準27ecc45との標準19ケース比較。

19ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120427で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用を保留する。Mod連続変更は1.59%有意に短縮したが、idleは1.23%有意に悪化した。固定Mod音色の平均は2.62%短縮したが有意差は検出しなかった。12急変条件はf64・f32とも全サンプル一致し、99テストに成功した。

[[logs/assets/optimization-12h-2026-11-04/R20-adaa-sse41/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 37.063 ± 0.180 | 36.793 ± 0.177 | -0.270 ± 0.271 | -0.464 … -0.076 | -3.148 (9) | 0.01177 | 0.1766 | True |
| saw-bass | 10 | 61.809 ± 0.329 | 62.062 ± 0.359 | 0.252 ± 0.528 | -0.125 … 0.630 | 1.511 (9) | 0.165 | 1 | True |
| triangle-pluck | 10 | 114.583 ± 0.418 | 114.580 ± 0.267 | -0.004 ± 0.562 | -0.406 … 0.398 | -0.02152 (9) | 0.9833 | 1 | True |
| square-lead | 10 | 61.436 ± 0.571 | 61.282 ± 0.476 | -0.155 ± 0.799 | -0.726 … 0.417 | -0.6118 (9) | 0.5558 | 1 | True |
| saw-chords | 10 | 366.646 ± 4.102 | 366.789 ± 1.196 | 0.143 ± 4.346 | -2.966 … 3.251 | 0.1038 (9) | 0.9196 | 1 | True |
| slow-pad | 10 | 468.642 ± 4.107 | 467.852 ± 2.326 | -0.790 ± 5.159 | -4.481 … 2.900 | -0.4845 (9) | 0.6396 | 1 | True |
| three-osc-keys | 10 | 306.574 ± 3.192 | 306.817 ± 3.846 | 0.244 ± 5.145 | -3.437 … 3.924 | 0.1497 (9) | 0.8843 | 1 | True |
| phase-mod-bell | 10 | 177.732 ± 6.872 | 173.070 ± 0.760 | -4.662 ± 7.086 | -9.731 … 0.407 | -2.081 (9) | 0.0672 | 0.8063 | True |
| soft-bass | 10 | 86.554 ± 0.342 | 86.559 ± 0.537 | 0.005 ± 0.709 | -0.503 … 0.512 | 0.02059 (9) | 0.984 | 1 | True |
| hard-lead | 10 | 72.160 ± 0.568 | 71.741 ± 0.435 | -0.419 ± 0.359 | -0.675 … -0.162 | -3.688 (9) | 0.005014 | 0.08525 | True |
| idle-pad | 10 | 139.057 ± 0.830 | 140.770 ± 0.651 | 1.713 ± 1.181 | 0.868 … 2.558 | 4.587 (9) | 0.001314 | 0.02365 | True |
| auto-cutoff | 10 | 378.495 ± 1.190 | 381.328 ± 1.822 | 2.834 ± 2.453 | 1.079 … 4.588 | 3.654 (9) | 0.005286 | 0.08525 | True |
| auto-resonance | 10 | 420.699 ± 1.627 | 421.458 ± 2.186 | 0.759 ± 2.648 | -1.135 … 2.653 | 0.9063 (9) | 0.3884 | 1 | True |
| auto-drive | 10 | 603.071 ± 1.451 | 604.226 ± 4.438 | 1.155 ± 4.527 | -2.084 … 4.393 | 0.8065 (9) | 0.4407 | 1 | True |
| auto-mix | 10 | 604.110 ± 2.126 | 603.256 ± 1.215 | -0.854 ± 2.500 | -2.642 … 0.935 | -1.08 (9) | 0.3084 | 1 | True |
| auto-pan | 10 | 409.665 ± 1.814 | 413.172 ± 3.944 | 3.507 ± 4.400 | 0.359 … 6.654 | 2.52 (9) | 0.03276 | 0.4587 | True |
| auto-volume | 10 | 390.554 ± 1.961 | 392.545 ± 2.004 | 1.991 ± 2.782 | 0.001 … 3.981 | 2.263 (9) | 0.04989 | 0.6486 | True |
| auto-width | 10 | 405.151 ± 3.311 | 406.188 ± 3.124 | 1.038 ± 4.534 | -2.206 … 4.281 | 0.7237 (9) | 0.4876 | 1 | True |
| auto-phase-mod | 10 | 207.355 ± 1.692 | 204.059 ± 1.772 | -3.296 ± 2.064 | -4.773 … -1.820 | -5.051 (9) | 0.0006894 | 0.0131 | True |

## 波形比較

stress: 12条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R20-adaa-sse41/stress/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R20-adaa-sse41/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R20-adaa-sse41/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R20-adaa-sse41/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R20-adaa-sse41/after.patch)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R20-adaa-sse41/stress/audio.json)
