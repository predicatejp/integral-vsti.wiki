# R22-primitive-chunk: 原始関数テーブルの4点取得を一度の範囲確認にまとめる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

ADAAの4点補間で4回個別にアクセスする前に、必要な4要素のスライスを一度だけ取り出す。安全なRustの範囲確認を保ちながら、重複判定を減らす3行の変更を評価する。

## 条件

固定基準27ecc45との標準19ケース比較。

19ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120429で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用を保留する。Modベルは1.81%有意に短縮したが、未発音で0.70%有意に悪化した。12急変条件はf64・f32とも全サンプル一致した。

[[logs/assets/optimization-12h-2026-11-04/R22-primitive-chunk/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 37.081 ± 0.216 | 36.799 ± 0.127 | -0.282 ± 0.258 | -0.467 … -0.098 | -3.465 (9) | 0.007108 | 0.1208 | True |
| saw-bass | 10 | 62.206 ± 0.802 | 62.065 ± 0.395 | -0.142 ± 0.546 | -0.532 … 0.249 | -0.8207 (9) | 0.433 | 1 | True |
| triangle-pluck | 10 | 115.080 ± 0.852 | 115.098 ± 1.141 | 0.018 ± 0.935 | -0.651 … 0.687 | 0.0599 (9) | 0.9535 | 1 | True |
| square-lead | 10 | 61.396 ± 0.499 | 61.532 ± 0.656 | 0.136 ± 0.588 | -0.285 … 0.557 | 0.7319 (9) | 0.4828 | 1 | True |
| saw-chords | 10 | 366.555 ± 5.512 | 368.940 ± 2.869 | 2.385 ± 5.438 | -1.505 … 6.275 | 1.387 (9) | 0.1989 | 1 | True |
| slow-pad | 10 | 466.792 ± 0.984 | 468.157 ± 3.618 | 1.365 ± 3.768 | -1.330 … 4.061 | 1.146 (9) | 0.2814 | 1 | True |
| three-osc-keys | 10 | 305.450 ± 1.044 | 307.199 ± 2.991 | 1.749 ± 3.180 | -0.526 … 4.025 | 1.74 (9) | 0.1159 | 1 | True |
| phase-mod-bell | 10 | 175.600 ± 0.877 | 172.425 ± 0.696 | -3.174 ± 0.835 | -3.772 … -2.577 | -12.02 (9) | 7.615e-07 | 1.447e-05 | True |
| soft-bass | 10 | 86.702 ± 0.652 | 86.628 ± 0.672 | -0.074 ± 0.738 | -0.602 … 0.454 | -0.3163 (9) | 0.759 | 1 | True |
| hard-lead | 10 | 72.071 ± 0.315 | 72.002 ± 0.492 | -0.069 ± 0.419 | -0.369 … 0.231 | -0.5202 (9) | 0.6155 | 1 | True |
| idle-pad | 10 | 139.359 ± 1.363 | 140.339 ± 1.066 | 0.980 ± 0.752 | 0.442 … 1.518 | 4.119 (9) | 0.0026 | 0.0468 | True |
| auto-cutoff | 10 | 379.933 ± 3.080 | 382.094 ± 2.849 | 2.161 ± 4.355 | -0.954 … 5.276 | 1.569 (9) | 0.1511 | 1 | True |
| auto-resonance | 10 | 422.019 ± 4.014 | 422.105 ± 2.524 | 0.086 ± 4.131 | -2.869 … 3.041 | 0.06588 (9) | 0.9489 | 1 | True |
| auto-drive | 10 | 607.019 ± 6.303 | 604.970 ± 4.169 | -2.049 ± 6.300 | -6.556 … 2.458 | -1.028 (9) | 0.3306 | 1 | True |
| auto-mix | 10 | 605.521 ± 4.646 | 604.311 ± 5.030 | -1.211 ± 5.773 | -5.340 … 2.919 | -0.6631 (9) | 0.5239 | 1 | True |
| auto-pan | 10 | 412.629 ± 3.442 | 414.257 ± 3.390 | 1.628 ± 3.037 | -0.544 … 3.801 | 1.696 (9) | 0.1242 | 1 | True |
| auto-volume | 10 | 391.562 ± 2.375 | 394.099 ± 3.487 | 2.537 ± 4.676 | -0.808 … 5.882 | 1.716 (9) | 0.1203 | 1 | True |
| auto-width | 10 | 403.773 ± 1.262 | 405.399 ± 1.424 | 1.626 ± 2.040 | 0.167 … 3.086 | 2.521 (9) | 0.03271 | 0.5234 | True |
| auto-phase-mod | 10 | 206.733 ± 1.611 | 204.924 ± 5.472 | -1.809 ± 6.124 | -6.190 … 2.572 | -0.934 (9) | 0.3747 | 1 | True |

## 波形比較

stress: 12条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R22-primitive-chunk/stress/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R22-primitive-chunk/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R22-primitive-chunk/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R22-primitive-chunk/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R22-primitive-chunk/after.patch)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R22-primitive-chunk/stress/audio.json)
