# R49-cgu1: コード生成単位を1へまとめる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

同じ09c41b3のソースと標準23ケースを使い、codegen-units=16から1へ変更する。ソースの追加なしに最適化範囲を広げられるかを確認する。opt-level=3・panic=abortは共通。

## 判断

採用しない。Detune −11.22%、Sustain −10.57%、3Osc Keys −1.99%が有意短縮したが、12ケースが1.36〜15.82%有意に悪化した。全ケースの出力fingerprintは同じだった。特定の設定更新は改善するが、全体のコンパイル設定としては適さなかった。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## DSP系列生成・標準19＋追加操作4

23ケース、10ブロック、音声バッファ256サンプル、seed=120463。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R49-cgu1/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 13.546 ± 0.141 | 13.802 ± 0.113 | 0.256 ± 0.193 | 0.118 … 0.394 | 4.189 (9) | 0.002343 | 0.02343 | True |
| saw-bass | 10 | 35.327 ± 0.051 | 35.185 ± 0.135 | -0.142 ± 0.133 | -0.237 … -0.047 | -3.375 (9) | 0.008193 | 0.06554 | True |
| triangle-pluck | 10 | 60.340 ± 0.232 | 60.650 ± 0.378 | 0.310 ± 0.516 | -0.060 … 0.679 | 1.897 (9) | 0.09035 | 0.2887 | True |
| square-lead | 10 | 33.849 ± 0.056 | 33.661 ± 0.198 | -0.187 ± 0.195 | -0.327 … -0.048 | -3.041 (9) | 0.014 | 0.09799 | True |
| saw-chords | 10 | 188.276 ± 0.310 | 187.872 ± 0.445 | -0.404 ± 0.587 | -0.824 … 0.016 | -2.174 (9) | 0.05774 | 0.2887 | True |
| slow-pad | 10 | 282.227 ± 1.203 | 281.321 ± 0.259 | -0.906 ± 1.221 | -1.779 … -0.033 | -2.347 (9) | 0.0435 | 0.261 | True |
| three-osc-keys | 10 | 185.380 ± 0.314 | 181.688 ± 0.751 | -3.692 ± 0.857 | -4.305 … -3.079 | -13.63 (9) | 2.586e-07 | 4.656e-06 | True |
| phase-mod-bell | 10 | 89.193 ± 9.322 | 95.191 ± 0.136 | 5.998 ± 9.283 | -0.642 … 12.638 | 2.043 (9) | 0.07138 | 0.2887 | True |
| soft-bass | 10 | 43.128 ± 0.073 | 43.231 ± 0.191 | 0.103 ± 0.190 | -0.033 … 0.240 | 1.718 (9) | 0.1199 | 0.2887 | True |
| hard-lead | 10 | 35.942 ± 0.042 | 36.065 ± 0.222 | 0.123 ± 0.195 | -0.017 … 0.263 | 1.993 (9) | 0.07736 | 0.2887 | True |
| idle-pad | 10 | 0.965 ± 0.006 | 0.980 ± 0.009 | 0.015 ± 0.013 | 0.006 … 0.024 | 3.799 (9) | 0.004221 | 0.03799 | True |
| auto-cutoff | 10 | 243.369 ± 0.464 | 248.917 ± 1.940 | 5.548 ± 2.057 | 4.077 … 7.020 | 8.529 (9) | 1.323e-05 | 0.0001852 | True |
| auto-resonance | 10 | 261.906 ± 1.515 | 267.406 ± 3.118 | 5.500 ± 3.673 | 2.873 … 8.127 | 4.736 (9) | 0.001065 | 0.01278 | True |
| auto-drive | 10 | 482.776 ± 1.312 | 492.161 ± 0.451 | 9.385 ± 1.253 | 8.489 … 10.281 | 23.69 (9) | 2.027e-09 | 4.257e-08 | True |
| auto-mix | 10 | 481.889 ± 2.909 | 489.959 ± 0.539 | 8.070 ± 2.960 | 5.953 … 10.188 | 8.621 (9) | 1.212e-05 | 0.0001818 | True |
| auto-pan | 10 | 272.161 ± 0.460 | 275.860 ± 0.834 | 3.699 ± 0.905 | 3.052 … 4.346 | 12.93 (9) | 4.065e-07 | 6.91e-06 | True |
| auto-volume | 10 | 258.977 ± 0.525 | 263.934 ± 2.198 | 4.957 ± 2.550 | 3.132 … 6.781 | 6.146 (9) | 0.0001696 | 0.002205 | True |
| auto-width | 10 | 266.179 ± 2.736 | 270.230 ± 0.651 | 4.051 ± 2.872 | 1.996 … 6.106 | 4.459 (9) | 0.001579 | 0.01736 | True |
| auto-phase-mod | 10 | 155.979 ± 0.370 | 180.650 ± 0.338 | 24.672 ± 0.564 | 24.268 … 25.075 | 138.4 (9) | 2.72e-16 | 6.256e-15 | True |
| extra-auto-detune | 10 | 534.933 ± 4.678 | 474.911 ± 6.529 | -60.022 ± 8.510 | -66.109 … -53.934 | -22.3 (9) | 3.464e-09 | 6.928e-08 | True |
| extra-auto-amp-sustain | 10 | 393.612 ± 2.358 | 352.009 ± 4.950 | -41.602 ± 3.562 | -44.150 … -39.055 | -36.94 (9) | 3.872e-11 | 8.518e-10 | True |
| extra-auto-osc-volume | 10 | 289.291 ± 0.427 | 296.530 ± 1.168 | 7.239 ± 1.175 | 6.399 … 8.080 | 19.49 (9) | 1.141e-08 | 2.169e-07 | True |
| extra-auto-osc-tune | 10 | 301.954 ± 1.488 | 306.133 ± 0.265 | 4.179 ± 1.361 | 3.205 … 5.153 | 9.706 (9) | 4.585e-06 | 7.335e-05 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R49-cgu1/before.patch)
- [build.py.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R49-cgu1/build.py.txt)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R49-cgu1/metadata.json)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R49-cgu1/paired.json)
- [source.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R49-cgu1/source.patch)

## 公式資料

[Cargo: codegen-units](https://doc.rust-lang.org/cargo/reference/profiles.html#codegen-units)、[rustc: LTO](https://doc.rust-lang.org/rustc/codegen-options/index.html#lto)。設定による最適化範囲の違いは公式説明を参照し、性能判断は上記の実測による。
