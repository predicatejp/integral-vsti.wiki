# R31-mono-volume: 単一発振器の音量処理を明示する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

Osc2/3は常に単一発振器なので、7要素へ複製していたモノラルの定位係数と汎用ユニゾン加算を、単一発振器向けの式へ置き換える。

## 条件

統合候補b82bbb1との23ケース、10ブロック比較。

23ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120440で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用を保留する。全23ケースで有意な差を検出しなかった。12急変条件はf64/f32とも完全一致した。性能のために別入口を増やす根拠が得られなかった。

[[logs/assets/optimization-12h-2026-11-04/R31-mono-volume/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 22.503 ± 0.918 | 23.444 ± 0.467 | 0.941 ± 0.902 | 0.295 … 1.586 | 3.297 (9) | 0.009267 | 0.2131 | True |
| saw-bass | 10 | 43.967 ± 0.096 | 44.059 ± 0.290 | 0.092 ± 0.277 | -0.106 … 0.290 | 1.051 (9) | 0.3207 | 1 | True |
| triangle-pluck | 10 | 77.049 ± 0.652 | 77.996 ± 0.862 | 0.946 ± 1.143 | 0.129 … 1.764 | 2.619 (9) | 0.02787 | 0.5574 | True |
| square-lead | 10 | 45.083 ± 0.140 | 44.937 ± 0.071 | -0.146 ± 0.148 | -0.252 … -0.041 | -3.129 (9) | 0.01214 | 0.2548 | True |
| saw-chords | 10 | 255.149 ± 1.169 | 254.727 ± 0.797 | -0.422 ± 1.583 | -1.554 … 0.710 | -0.8428 (9) | 0.4212 | 1 | True |
| slow-pad | 10 | 354.489 ± 4.329 | 352.653 ± 2.393 | -1.836 ± 2.702 | -3.769 … 0.097 | -2.148 (9) | 0.0602 | 1 | True |
| three-osc-keys | 10 | 240.655 ± 2.411 | 236.489 ± 2.616 | -4.166 ± 4.080 | -7.084 … -1.247 | -3.229 (9) | 0.01035 | 0.2276 | True |
| phase-mod-bell | 10 | 149.960 ± 0.643 | 149.944 ± 0.398 | -0.015 ± 0.899 | -0.659 … 0.628 | -0.05344 (9) | 0.9586 | 1 | True |
| soft-bass | 10 | 70.094 ± 0.411 | 69.903 ± 0.248 | -0.191 ± 0.493 | -0.544 … 0.161 | -1.227 (9) | 0.2509 | 1 | True |
| hard-lead | 10 | 57.522 ± 0.203 | 57.430 ± 0.272 | -0.092 ± 0.304 | -0.310 … 0.125 | -0.9592 (9) | 0.3625 | 1 | True |
| idle-pad | 10 | 2.509 ± 0.125 | 2.550 ± 0.158 | 0.041 ± 0.222 | -0.118 … 0.200 | 0.586 (9) | 0.5723 | 1 | True |
| auto-cutoff | 10 | 269.855 ± 1.581 | 269.408 ± 0.872 | -0.447 ± 1.630 | -1.613 … 0.719 | -0.8671 (9) | 0.4084 | 1 | True |
| auto-resonance | 10 | 292.856 ± 1.833 | 294.430 ± 5.215 | 1.574 ± 5.633 | -2.456 … 5.604 | 0.8835 (9) | 0.3999 | 1 | True |
| auto-drive | 10 | 513.588 ± 3.355 | 512.542 ± 1.539 | -1.046 ± 3.816 | -3.776 … 1.684 | -0.8669 (9) | 0.4085 | 1 | True |
| auto-mix | 10 | 511.821 ± 1.029 | 512.175 ± 0.878 | 0.354 ± 1.491 | -0.712 … 1.420 | 0.751 (9) | 0.4718 | 1 | True |
| auto-pan | 10 | 296.438 ± 0.867 | 297.577 ± 2.479 | 1.139 ± 2.516 | -0.660 … 2.939 | 1.432 (9) | 0.1859 | 1 | True |
| auto-volume | 10 | 284.690 ± 1.988 | 283.167 ± 0.585 | -1.524 ± 2.031 | -2.977 … -0.071 | -2.372 (9) | 0.04177 | 0.7518 | True |
| auto-width | 10 | 290.291 ± 0.940 | 291.868 ± 4.995 | 1.577 ± 4.654 | -1.752 … 4.906 | 1.071 (9) | 0.3119 | 1 | True |
| auto-phase-mod | 10 | 173.497 ± 0.468 | 175.898 ± 3.004 | 2.402 ± 3.148 | 0.150 … 4.653 | 2.413 (9) | 0.03907 | 0.7423 | True |
| extra-auto-detune | 10 | 571.755 ± 1.752 | 570.729 ± 1.848 | -1.026 ± 1.573 | -2.152 … 0.099 | -2.063 (9) | 0.06918 | 1 | True |
| extra-auto-amp-sustain | 10 | 427.032 ± 3.278 | 424.192 ± 2.533 | -2.840 ± 4.239 | -5.873 … 0.192 | -2.119 (9) | 0.06312 | 1 | True |
| extra-auto-osc-volume | 10 | 319.048 ± 0.773 | 318.126 ± 1.294 | -0.922 ± 1.407 | -1.929 … 0.084 | -2.074 (9) | 0.06797 | 1 | True |
| extra-auto-osc-tune | 10 | 330.338 ± 1.564 | 328.574 ± 2.432 | -1.765 ± 2.590 | -3.617 … 0.088 | -2.155 (9) | 0.05959 | 1 | True |

## 波形比較

stress: 12条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R31-mono-volume/stress/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R31-mono-volume/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R31-mono-volume/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R31-mono-volume/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R31-mono-volume/after.patch)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R31-mono-volume/stress/audio.json)
