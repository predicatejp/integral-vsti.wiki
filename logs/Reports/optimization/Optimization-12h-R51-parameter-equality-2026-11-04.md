# R51-parameter-equality: 設定配列の比較を短絡しない形へ変更する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

34値の設定配列が同一かを短絡比較せず全項目のANDで判定し、SSE2の並列比較へ変換させる。設定更新関数は2329→2223命令になったが、スタック確保は392→552バイトへ増えた。基点09c41b3。

## 判断

採用しない。Mixは0.67%短縮したが、Sine +5.93%、Cutoff +0.63%、Pan +1.05%、Sustain +1.83%が有意悪化した。110テストと全ケースの出力fingerprintは一致した。固定Sineの測定区間には設定更新を含まないため、この悪化を比較演算の実行コストとは断定しない。系列生成の命令列は686命令で同じだったが、コード配置を含むバイナリ全体で評価する。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## DSP系列生成・標準19＋追加操作4

23ケース、10ブロック、音声バッファ256サンプル、seed=120466。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R51-parameter-equality/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 13.548 ± 0.164 | 14.351 ± 0.375 | 0.803 ± 0.362 | 0.544 … 1.062 | 7.013 (9) | 6.234e-05 | 0.001371 | True |
| saw-bass | 10 | 35.695 ± 0.504 | 35.868 ± 0.576 | 0.173 ± 0.260 | -0.013 … 0.359 | 2.108 (9) | 0.06425 | 0.6229 | True |
| triangle-pluck | 10 | 56.780 ± 0.907 | 56.614 ± 0.745 | -0.166 ± 0.622 | -0.611 … 0.279 | -0.8417 (9) | 0.4218 | 1 | True |
| square-lead | 10 | 34.630 ± 1.781 | 34.217 ± 0.525 | -0.412 ± 1.596 | -1.554 … 0.730 | -0.8168 (9) | 0.4351 | 1 | True |
| saw-chords | 10 | 188.751 ± 1.525 | 189.562 ± 2.305 | 0.811 ± 2.790 | -1.185 … 2.807 | 0.9194 (9) | 0.3819 | 1 | True |
| slow-pad | 10 | 283.544 ± 2.315 | 282.941 ± 2.069 | -0.603 ± 2.406 | -2.324 … 1.118 | -0.7928 (9) | 0.4483 | 1 | True |
| three-osc-keys | 10 | 186.660 ± 1.764 | 186.350 ± 1.445 | -0.309 ± 1.684 | -1.514 … 0.895 | -0.5809 (9) | 0.5756 | 1 | True |
| phase-mod-bell | 10 | 87.104 ± 1.008 | 87.149 ± 1.091 | 0.046 ± 1.072 | -0.721 … 0.813 | 0.1355 (9) | 0.8952 | 1 | True |
| soft-bass | 10 | 43.657 ± 0.735 | 43.313 ± 0.478 | -0.345 ± 0.512 | -0.711 … 0.022 | -2.127 (9) | 0.06229 | 0.6229 | True |
| hard-lead | 10 | 36.392 ± 0.540 | 36.113 ± 0.310 | -0.279 ± 0.374 | -0.547 … -0.012 | -2.363 (9) | 0.04237 | 0.5508 | True |
| idle-pad | 10 | 0.977 ± 0.022 | 0.980 ± 0.034 | 0.003 ± 0.038 | -0.024 … 0.030 | 0.2595 (9) | 0.8011 | 1 | True |
| auto-cutoff | 10 | 244.111 ± 1.724 | 245.659 ± 1.621 | 1.548 ± 1.099 | 0.762 … 2.334 | 4.455 (9) | 0.001588 | 0.03018 | True |
| auto-resonance | 10 | 263.531 ± 2.174 | 268.314 ± 4.645 | 4.783 ± 4.903 | 1.276 … 8.291 | 3.085 (9) | 0.01303 | 0.2085 | True |
| auto-drive | 10 | 484.524 ± 4.793 | 480.245 ± 2.671 | -4.279 ± 5.764 | -8.402 … -0.156 | -2.347 (9) | 0.04348 | 0.5508 | True |
| auto-mix | 10 | 482.871 ± 3.016 | 479.643 ± 3.098 | -3.228 ± 1.540 | -4.329 … -2.126 | -6.629 (9) | 9.598e-05 | 0.002016 | True |
| auto-pan | 10 | 273.657 ± 1.895 | 276.517 ± 1.929 | 2.860 ± 1.218 | 1.989 … 3.732 | 7.426 (9) | 3.993e-05 | 0.0009183 | True |
| auto-volume | 10 | 260.314 ± 3.781 | 257.701 ± 2.035 | -2.613 ± 2.275 | -4.240 … -0.986 | -3.632 (9) | 0.005464 | 0.09289 | True |
| auto-width | 10 | 265.587 ± 1.839 | 266.961 ± 2.309 | 1.374 ± 1.492 | 0.307 … 2.441 | 2.913 (9) | 0.01723 | 0.2585 | True |
| auto-phase-mod | 10 | 157.024 ± 1.340 | 156.157 ± 0.897 | -0.867 ± 1.213 | -1.735 … 0.001 | -2.26 (9) | 0.05014 | 0.5516 | True |
| extra-auto-detune | 10 | 534.297 ± 4.740 | 540.298 ± 3.983 | 6.001 ± 4.661 | 2.667 … 9.335 | 4.072 (9) | 0.002792 | 0.05025 | True |
| extra-auto-amp-sustain | 10 | 396.126 ± 5.144 | 403.364 ± 3.529 | 7.238 ± 4.648 | 3.912 … 10.563 | 4.924 (9) | 0.0008205 | 0.01641 | True |
| extra-auto-osc-volume | 10 | 290.639 ± 1.958 | 293.285 ± 4.744 | 2.646 ± 5.185 | -1.064 … 6.355 | 1.613 (9) | 0.1411 | 1 | True |
| extra-auto-osc-tune | 10 | 304.000 ± 2.397 | 307.242 ± 2.148 | 3.243 ± 3.555 | 0.699 … 5.786 | 2.884 (9) | 0.01805 | 0.2585 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after-assembly.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R51-parameter-equality/after-assembly.txt)
- [after-synth-series.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R51-parameter-equality/after-synth-series.txt)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R51-parameter-equality/after.patch)
- [before-synth-series.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R51-parameter-equality/before-synth-series.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R51-parameter-equality/before.patch)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R51-parameter-equality/paired.json)
