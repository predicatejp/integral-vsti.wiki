# R50-opt2: 最適化レベル2を比較する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

同じ09c41b3のソースでopt-level=3から2へ変更し、過剰な展開を抑えた場合の全体性能を確認する。codegen-units=16・panic=abortは共通。

## 判断

採用しない。23ケース中22ケースが有意に遅くなり、発音中は1.45〜43.12%悪化した。残るSustain連続変更は差未検出。全ケースの出力fingerprintは同じだった。現在の処理構成ではレベル3を維持する。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## DSP系列生成・標準19＋追加操作4

23ケース、10ブロック、音声バッファ256サンプル、seed=120464。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R50-opt2/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 13.484 ± 0.112 | 19.297 ± 0.117 | 5.814 ± 0.135 | 5.717 … 5.910 | 136.6 (9) | 3.073e-16 | 6.453e-15 | True |
| saw-bass | 10 | 35.312 ± 0.047 | 39.389 ± 0.102 | 4.077 ± 0.125 | 3.987 … 4.166 | 103 (9) | 3.872e-15 | 7.745e-14 | True |
| triangle-pluck | 10 | 60.839 ± 1.517 | 63.637 ± 0.077 | 2.798 ± 1.497 | 1.727 … 3.868 | 5.91 (9) | 0.0002263 | 0.0006789 | True |
| square-lead | 10 | 33.913 ± 0.203 | 36.957 ± 0.072 | 3.044 ± 0.174 | 2.920 … 3.168 | 55.48 (9) | 1.01e-12 | 1.516e-11 | True |
| saw-chords | 10 | 188.224 ± 0.315 | 198.614 ± 0.343 | 10.389 ± 0.465 | 10.056 … 10.722 | 70.61 (9) | 1.159e-13 | 1.969e-12 | True |
| slow-pad | 10 | 281.709 ± 0.261 | 296.494 ± 0.874 | 14.786 ± 0.856 | 14.174 … 15.398 | 54.65 (9) | 1.157e-12 | 1.619e-11 | True |
| three-osc-keys | 10 | 185.854 ± 1.265 | 199.300 ± 0.365 | 13.446 ± 1.370 | 12.466 … 14.426 | 31.04 (9) | 1.831e-10 | 1.831e-09 | True |
| phase-mod-bell | 10 | 86.274 ± 0.153 | 103.589 ± 0.902 | 17.315 ± 0.890 | 16.678 … 17.952 | 61.5 (9) | 4.007e-13 | 6.411e-12 | True |
| soft-bass | 10 | 43.109 ± 0.057 | 46.527 ± 0.091 | 3.418 ± 0.119 | 3.333 … 3.503 | 90.96 (9) | 1.19e-14 | 2.26e-13 | True |
| hard-lead | 10 | 35.974 ± 0.091 | 36.862 ± 0.065 | 0.889 ± 0.098 | 0.818 … 0.959 | 28.56 (9) | 3.847e-10 | 3.463e-09 | True |
| idle-pad | 10 | 0.968 ± 0.008 | 3.765 ± 0.028 | 2.797 ± 0.025 | 2.778 … 2.815 | 349.4 (9) | 6.561e-20 | 1.509e-18 | True |
| auto-cutoff | 10 | 243.855 ± 2.070 | 257.523 ± 2.253 | 13.668 ± 3.215 | 11.368 … 15.968 | 13.44 (9) | 2.912e-07 | 1.456e-06 | True |
| auto-resonance | 10 | 261.718 ± 0.468 | 281.456 ± 0.578 | 19.738 ± 0.310 | 19.517 … 19.960 | 201.6 (9) | 9.266e-18 | 2.039e-16 | True |
| auto-drive | 10 | 481.879 ± 0.199 | 511.619 ± 4.768 | 29.740 ± 4.889 | 26.243 … 33.237 | 19.24 (9) | 1.28e-08 | 8.957e-08 | True |
| auto-mix | 10 | 484.196 ± 6.200 | 508.713 ± 0.576 | 24.518 ± 6.387 | 19.949 … 29.086 | 12.14 (9) | 6.977e-07 | 2.791e-06 | True |
| auto-pan | 10 | 272.308 ± 0.511 | 289.356 ± 3.079 | 17.049 ± 3.287 | 14.697 … 19.400 | 16.4 (9) | 5.175e-08 | 3.105e-07 | True |
| auto-volume | 10 | 258.547 ± 0.696 | 268.836 ± 0.507 | 10.289 ± 0.787 | 9.726 … 10.852 | 41.33 (9) | 1.415e-11 | 1.698e-10 | True |
| auto-width | 10 | 265.458 ± 0.790 | 280.482 ± 0.594 | 15.025 ± 1.010 | 14.302 … 15.747 | 47.03 (9) | 4.449e-12 | 5.783e-11 | True |
| auto-phase-mod | 10 | 156.301 ± 1.430 | 192.478 ± 0.321 | 36.177 ± 1.565 | 35.057 … 37.296 | 73.1 (9) | 8.485e-14 | 1.527e-12 | True |
| extra-auto-detune | 10 | 534.774 ± 2.739 | 542.527 ± 5.186 | 7.753 ± 6.248 | 3.284 … 12.223 | 3.924 (9) | 0.00349 | 0.006979 | True |
| extra-auto-amp-sustain | 10 | 394.984 ± 5.733 | 393.432 ± 1.735 | -1.552 ± 5.442 | -5.445 … 2.341 | -0.9018 (9) | 0.3906 | 0.3906 | True |
| extra-auto-osc-volume | 10 | 289.186 ± 0.790 | 306.238 ± 1.110 | 17.052 ± 1.481 | 15.992 … 18.111 | 36.41 (9) | 4.406e-11 | 4.847e-10 | True |
| extra-auto-osc-tune | 10 | 301.622 ± 0.396 | 319.704 ± 2.149 | 18.082 ± 2.476 | 16.311 … 19.854 | 23.09 (9) | 2.548e-09 | 2.039e-08 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R50-opt2/before.patch)
- [build.py.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R50-opt2/build.py.txt)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R50-opt2/metadata.json)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R50-opt2/paired.json)
- [source.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R50-opt2/source.patch)

## 公式資料

[Cargo: codegen-units](https://doc.rust-lang.org/cargo/reference/profiles.html#codegen-units)、[rustc: LTO](https://doc.rust-lang.org/rustc/codegen-options/index.html#lto)。設定による最適化範囲の違いは公式説明を参照し、性能判断は上記の実測による。
