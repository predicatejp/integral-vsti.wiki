# R25-envelope-conversions: AHDSR換算を変更項目に限定する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

DetuneやSustainの変更でも4つの時間パラメーターを指数換算していた。Synthesizerへ音量・カットオフの実単位設定を80バイト保持し、変わったフィールドだけを換算する。

## 条件

第5統合候補21db175との標準19＋追加連続操作4ケース比較。

23ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120434で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用を保留する。Sustain連続変更は12.38%、Detuneは6.98%、固定Modベルは0.63%有意に短縮したが、Driveは0.44%有意に悪化した。69波形条件はf64・f32とも全サンプル一致した。重複する80バイトの状態を追加せず、Voice 0の既存設定を再利用する案を次に比較する。

[[logs/assets/optimization-12h-2026-11-04/R25-envelope-conversions/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 23.133 ± 0.406 | 23.110 ± 0.414 | -0.024 ± 0.239 | -0.195 … 0.147 | -0.3126 (9) | 0.7617 | 1 | True |
| saw-bass | 10 | 45.233 ± 0.442 | 45.259 ± 0.535 | 0.025 ± 0.388 | -0.252 … 0.303 | 0.2073 (9) | 0.8404 | 1 | True |
| triangle-pluck | 10 | 78.484 ± 0.602 | 78.524 ± 0.852 | 0.041 ± 0.454 | -0.284 … 0.366 | 0.2833 (9) | 0.7834 | 1 | True |
| square-lead | 10 | 47.212 ± 2.684 | 46.384 ± 0.322 | -0.828 ± 2.776 | -2.814 … 1.158 | -0.9431 (9) | 0.3703 | 1 | True |
| saw-chords | 10 | 265.763 ± 2.329 | 265.618 ± 2.004 | -0.145 ± 1.314 | -1.085 … 0.796 | -0.3478 (9) | 0.736 | 1 | True |
| slow-pad | 10 | 361.565 ± 2.721 | 361.709 ± 2.578 | 0.144 ± 1.269 | -0.764 … 1.052 | 0.3589 (9) | 0.728 | 1 | True |
| three-osc-keys | 10 | 245.611 ± 1.927 | 245.285 ± 2.084 | -0.326 ± 0.870 | -0.949 … 0.296 | -1.185 (9) | 0.2663 | 1 | True |
| phase-mod-bell | 10 | 150.616 ± 1.239 | 149.672 ± 1.028 | -0.944 ± 0.524 | -1.319 … -0.569 | -5.692 (9) | 0.0002973 | 0.006243 | True |
| soft-bass | 10 | 71.323 ± 0.617 | 71.885 ± 0.795 | 0.562 ± 0.449 | 0.241 … 0.883 | 3.96 (9) | 0.003304 | 0.06278 | True |
| hard-lead | 10 | 58.658 ± 0.688 | 58.580 ± 0.489 | -0.077 ± 0.464 | -0.409 … 0.254 | -0.5271 (9) | 0.6108 | 1 | True |
| idle-pad | 10 | 2.621 ± 0.167 | 2.590 ± 0.159 | -0.030 ± 0.274 | -0.226 … 0.165 | -0.3507 (9) | 0.7339 | 1 | True |
| auto-cutoff | 10 | 280.518 ± 4.418 | 280.320 ± 2.381 | -0.198 ± 3.723 | -2.862 … 2.465 | -0.1685 (9) | 0.8699 | 1 | True |
| auto-resonance | 10 | 304.109 ± 2.461 | 304.212 ± 3.190 | 0.104 ± 3.474 | -2.382 … 2.589 | 0.09425 (9) | 0.927 | 1 | True |
| auto-drive | 10 | 519.804 ± 4.054 | 522.078 ± 3.925 | 2.274 ± 1.573 | 1.148 … 3.399 | 4.571 (9) | 0.001345 | 0.0269 | True |
| auto-mix | 10 | 520.545 ± 4.156 | 521.732 ± 4.166 | 1.187 ± 2.380 | -0.515 … 2.889 | 1.577 (9) | 0.1492 | 1 | True |
| auto-pan | 10 | 307.836 ± 3.094 | 307.863 ± 2.753 | 0.027 ± 3.974 | -2.816 … 2.870 | 0.02167 (9) | 0.9832 | 1 | True |
| auto-volume | 10 | 294.844 ± 2.258 | 294.368 ± 2.282 | -0.475 ± 1.213 | -1.343 … 0.392 | -1.24 (9) | 0.2464 | 1 | True |
| auto-width | 10 | 301.148 ± 3.282 | 301.344 ± 3.036 | 0.197 ± 4.029 | -2.686 … 3.079 | 0.1544 (9) | 0.8807 | 1 | True |
| auto-phase-mod | 10 | 176.076 ± 1.549 | 175.869 ± 2.428 | -0.207 ± 1.179 | -1.050 … 0.636 | -0.555 (9) | 0.5924 | 1 | True |
| extra-auto-detune | 10 | 611.210 ± 5.817 | 568.562 ± 3.807 | -42.648 ± 2.496 | -44.433 … -40.863 | -54.04 (9) | 1.28e-12 | 2.943e-11 | True |
| extra-auto-amp-sustain | 10 | 432.426 ± 3.574 | 378.904 ± 4.079 | -53.522 ± 4.120 | -56.469 … -50.575 | -41.08 (9) | 1.494e-11 | 3.286e-10 | True |
| extra-auto-osc-volume | 10 | 324.476 ± 2.810 | 326.593 ± 6.920 | 2.117 ± 4.859 | -1.358 … 5.593 | 1.378 (9) | 0.2015 | 1 | True |
| extra-auto-osc-tune | 10 | 335.205 ± 2.261 | 336.580 ± 2.641 | 1.374 ± 1.658 | 0.189 … 2.560 | 2.622 (9) | 0.02773 | 0.4991 | True |

## 波形比較

audio: 69条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R25-envelope-conversions/audio/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R25-envelope-conversions/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R25-envelope-conversions/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R25-envelope-conversions/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R25-envelope-conversions/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R25-envelope-conversions/audio/audio.json)
