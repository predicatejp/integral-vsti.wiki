# R43-automation-outlined: 一定区間とオートメーションの生成入口を分ける

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

R42と同じ区間判定を、インライン化しないオートメーション専用関数へ移す。一定区間の入口から変更適用処理を分離し、軽い音色への影響が改善するかを確認する。基点0f73c89。

## 判断

採用しない。Cutoffは23.26%短縮したが、Sine +5.43%、Mod固定音色 +2.13%が有意に悪化した。109テストと実VST3複数キュー57条件の音声は完全一致。呼出し構造だけを変更する案では全体の利益を得られなかった。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 実際のVST3 SAMPLE64

19ケース、10ブロック、音声バッファ256サンプル、seed=120456。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R43-automation-outlined/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 17.066 ± 0.113 | 17.993 ± 0.144 | 0.927 ± 0.141 | 0.826 … 1.028 | 20.81 (9) | 6.385e-09 | 1.149e-07 | True |
| saw-bass | 10 | 36.972 ± 0.190 | 36.889 ± 0.154 | -0.083 ± 0.285 | -0.287 … 0.121 | -0.9218 (9) | 0.3807 | 1 | True |
| triangle-pluck | 10 | 57.502 ± 0.196 | 57.966 ± 1.143 | 0.464 ± 1.126 | -0.342 … 1.270 | 1.302 (9) | 0.2252 | 1 | True |
| square-lead | 10 | 35.409 ± 0.295 | 35.507 ± 0.309 | 0.098 ± 0.425 | -0.206 … 0.403 | 0.7327 (9) | 0.4824 | 1 | True |
| saw-chords | 10 | 189.922 ± 0.556 | 190.537 ± 1.080 | 0.615 ± 1.117 | -0.184 … 1.414 | 1.74 (9) | 0.1158 | 1 | True |
| slow-pad | 10 | 283.610 ± 0.348 | 283.971 ± 0.498 | 0.361 ± 0.679 | -0.125 … 0.847 | 1.682 (9) | 0.1269 | 1 | True |
| three-osc-keys | 10 | 187.012 ± 0.476 | 189.443 ± 3.945 | 2.431 ± 3.822 | -0.303 … 5.165 | 2.012 (9) | 0.07513 | 1 | True |
| phase-mod-bell | 10 | 115.383 ± 0.540 | 117.845 ± 0.967 | 2.462 ± 1.162 | 1.630 … 3.293 | 6.696 (9) | 8.892e-05 | 0.001512 | True |
| soft-bass | 10 | 47.879 ± 3.643 | 46.731 ± 0.140 | -1.149 ± 3.637 | -3.750 … 1.453 | -0.9988 (9) | 0.344 | 1 | True |
| hard-lead | 10 | 41.364 ± 0.198 | 41.405 ± 0.129 | 0.041 ± 0.208 | -0.108 … 0.190 | 0.6271 (9) | 0.5462 | 1 | True |
| idle-pad | 10 | 2.371 ± 0.061 | 2.337 ± 0.045 | -0.034 ± 0.083 | -0.093 … 0.025 | -1.298 (9) | 0.2265 | 1 | True |
| auto-cutoff | 10 | 250.260 ± 1.029 | 192.038 ± 0.489 | -58.222 ± 1.243 | -59.111 … -57.333 | -148.2 (9) | 1.476e-16 | 2.805e-15 | True |
| auto-resonance | 10 | 272.414 ± 2.298 | 272.154 ± 2.261 | -0.260 ± 3.787 | -2.969 … 2.449 | -0.2171 (9) | 0.833 | 1 | True |
| auto-drive | 10 | 498.310 ± 1.236 | 499.598 ± 2.677 | 1.288 ± 2.949 | -0.821 … 3.398 | 1.382 (9) | 0.2004 | 1 | True |
| auto-mix | 10 | 499.693 ± 4.587 | 497.403 ± 0.839 | -2.290 ± 4.827 | -5.743 … 1.163 | -1.5 (9) | 0.1678 | 1 | True |
| auto-pan | 10 | 284.674 ± 2.058 | 283.948 ± 1.606 | -0.726 ± 2.301 | -2.372 … 0.920 | -0.9981 (9) | 0.3443 | 1 | True |
| auto-volume | 10 | 266.393 ± 1.503 | 266.683 ± 0.469 | 0.289 ± 1.633 | -0.879 … 1.458 | 0.5602 (9) | 0.589 | 1 | True |
| auto-width | 10 | 279.701 ± 0.735 | 279.618 ± 0.963 | -0.083 ± 1.292 | -1.007 … 0.842 | -0.2022 (9) | 0.8442 | 1 | True |
| auto-phase-mod | 10 | 170.781 ± 0.240 | 172.007 ± 1.062 | 1.226 ± 1.200 | 0.368 … 2.084 | 3.232 (9) | 0.01029 | 0.1646 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R43-automation-outlined/after.patch)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R43-automation-outlined/before.patch)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R43-automation-outlined/metadata.json)
- [multiqueue/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R43-automation-outlined/multiqueue/audio.json)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R43-automation-outlined/paired.json)
