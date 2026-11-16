# R14-batched-muted: 消音中の補助発振器の更新を系列へまとめる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

消音かつ変調度0のOsc2/3は音声を使わないが、位相と乱数の更新は必要である。固定設定の最大32サンプル区間では、先にOsc1・Envelope・Filterを生成し、最後にOsc2/3の状態を同じ回数だけ更新する。浮動小数点加算と乱数更新の順序は各発振器内で維持する。

## 測定条件

比較元は第1統合候補bbf8284。前後に同じ系列用ハーネスを使い、前は1サンプル処理へフォールバック、後は系列メソッドを使う。

19ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間は5秒。ブロック内の実装・ケース順をseed=120414で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。

比較パッチは固定基準27ecc45から適用する。ソースとバイナリの識別情報は生データに記録した。

## 結果と判断

初期案は保留とする。Sineは24.88%、Triangleは17.35%、Squareは14.58%、和音は15.07%、Padは12.08%有意に短縮した。一方でMod音色が2.14%、オートメーション8ケースが1.67〜3.74%有意に悪化した。系列用の特殊化が既存サンプル経路のコード生成へ与える影響を調べ、入力準備を系列先頭へまとめる案へ改良する。57標準比較と、可変ブロック長・Phase・Noise・消音解除を含む9比較は全サンプル一致した。100テストに成功した。

[[logs/assets/optimization-12h-2026-11-04/R14-batched-muted/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 30.635 ± 0.231 | 23.013 ± 0.144 | -7.622 ± 0.275 | -7.819 … -7.425 | -87.64 (9) | 1.662e-14 | 2.493e-13 | True |
| saw-bass | 10 | 54.145 ± 0.140 | 51.472 ± 0.418 | -2.673 ± 0.439 | -2.987 … -2.359 | -19.28 (9) | 1.256e-08 | 1.13e-07 | True |
| triangle-pluck | 10 | 94.397 ± 0.297 | 78.020 ± 0.402 | -16.377 ± 0.363 | -16.637 … -16.118 | -142.7 (9) | 2.076e-16 | 3.944e-15 | True |
| square-lead | 10 | 53.910 ± 0.414 | 46.047 ± 0.293 | -7.863 ± 0.309 | -8.083 … -7.642 | -80.57 (9) | 3.538e-14 | 4.954e-13 | True |
| saw-chords | 10 | 319.979 ± 1.251 | 271.755 ± 0.672 | -48.225 ± 1.319 | -49.168 … -47.281 | -115.6 (9) | 1.376e-15 | 2.476e-14 | True |
| slow-pad | 10 | 418.079 ± 1.365 | 367.579 ± 1.261 | -50.499 ± 1.555 | -51.611 … -49.387 | -102.7 (9) | 3.987e-15 | 6.379e-14 | True |
| three-osc-keys | 10 | 285.857 ± 2.141 | 282.809 ± 0.701 | -3.047 ± 2.295 | -4.689 … -1.406 | -4.199 (9) | 0.00231 | 0.004619 | True |
| phase-mod-bell | 10 | 166.335 ± 0.704 | 169.893 ± 0.653 | 3.558 ± 0.870 | 2.936 … 4.180 | 12.94 (9) | 4.042e-07 | 3.233e-06 | True |
| soft-bass | 10 | 79.775 ± 0.505 | 77.130 ± 2.197 | -2.645 ± 2.271 | -4.270 … -1.020 | -3.683 (9) | 0.005054 | 0.005054 | True |
| hard-lead | 10 | 65.239 ± 0.348 | 61.254 ± 0.462 | -3.985 ± 0.427 | -4.290 … -3.679 | -29.5 (9) | 2.888e-10 | 3.755e-09 | True |
| idle-pad | 10 | 2.229 ± 0.033 | 0.980 ± 0.021 | -1.249 ± 0.034 | -1.274 … -1.224 | -114.6 (9) | 1.494e-15 | 2.54e-14 | True |
| auto-cutoff | 10 | 335.624 ± 2.289 | 344.542 ± 1.354 | 8.918 ± 2.927 | 6.824 … 11.012 | 9.636 (9) | 4.869e-06 | 2.435e-05 | True |
| auto-resonance | 10 | 377.033 ± 2.232 | 385.909 ± 1.634 | 8.876 ± 2.794 | 6.877 … 10.875 | 10.04 (9) | 3.448e-06 | 2.069e-05 | True |
| auto-drive | 10 | 553.893 ± 1.038 | 563.164 ± 0.848 | 9.271 ± 1.137 | 8.458 … 10.084 | 25.79 (9) | 9.55e-10 | 1.146e-08 | True |
| auto-mix | 10 | 554.067 ± 1.900 | 564.846 ± 2.615 | 10.778 ± 1.732 | 9.540 … 12.017 | 19.68 (9) | 1.045e-08 | 1.045e-07 | True |
| auto-pan | 10 | 366.160 ± 2.567 | 376.679 ± 1.884 | 10.519 ± 2.716 | 8.577 … 12.462 | 12.25 (9) | 6.468e-07 | 4.528e-06 | True |
| auto-volume | 10 | 346.880 ± 1.232 | 357.096 ± 0.840 | 10.217 ± 1.337 | 9.260 … 11.173 | 24.16 (9) | 1.707e-09 | 1.877e-08 | True |
| auto-width | 10 | 360.230 ± 2.572 | 370.600 ± 3.895 | 10.369 ± 5.329 | 6.558 … 14.181 | 6.154 (9) | 0.000168 | 0.0006719 | True |
| auto-phase-mod | 10 | 199.154 ± 1.055 | 206.594 ± 4.482 | 7.440 ± 5.024 | 3.846 … 11.033 | 4.683 (9) | 0.001147 | 0.003441 | True |

## 波形比較

audio: 57条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R14-batched-muted/audio/absolute-error.png|alt=最大絶対波形誤差]]

stress: 9条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R14-batched-muted/stress/absolute-error.png|alt=最大絶対波形誤差]]

## 再現資料

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R14-batched-muted/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R14-batched-muted/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R14-batched-muted/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R14-batched-muted/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R14-batched-muted/audio/audio.json)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R14-batched-muted/stress/audio.json)
