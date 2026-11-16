# R17-cursor-slope: オートメーション区間の傾きをキャッシュする

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

連続パラメーターの補間で毎サンプル行う区間長による除算を、次の点を読む時点へ移す。カーソルに傾きf64を1個追加し、プリセットによる始点変更時も更新する。35個のカーソルでは約280バイト増える。

## 条件

VST3共有ライブラリのIAudioProcessor::processへfloat64バッファ、ノート、ブロック終点のオートメーションを渡す。比較元27ecc45。

19ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120424で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用を保留する。Resonance・Drive・Mix・Pan・Volume・Width・Modは1.07〜4.67%有意に短縮したが、固定Sineが1.09%、Saw Bassが1.12%、Softが0.96%有意に悪化した。補間計算の削減とカーソル初期化・配置の費用を併せて評価する必要がある。256サンプルの57比較は全サンプル一致、127サンプルの57比較の最大絶対誤差は2.22×10⁻¹⁶。99テストに成功した。

[[logs/assets/optimization-12h-2026-11-04/R17-cursor-slope/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 40.323 ± 0.617 | 40.761 ± 0.447 | 0.438 ± 0.358 | 0.182 … 0.694 | 3.869 (9) | 0.003797 | 0.03527 | True |
| saw-bass | 10 | 64.955 ± 0.917 | 65.682 ± 0.895 | 0.727 ± 0.516 | 0.358 … 1.095 | 4.457 (9) | 0.001585 | 0.01893 | True |
| triangle-pluck | 10 | 118.195 ± 1.810 | 119.919 ± 4.139 | 1.724 ± 3.913 | -1.075 … 4.524 | 1.393 (9) | 0.197 | 1 | True |
| square-lead | 10 | 65.055 ± 0.683 | 65.397 ± 0.601 | 0.342 ± 0.355 | 0.088 … 0.596 | 3.047 (9) | 0.01387 | 0.09709 | True |
| saw-chords | 10 | 370.306 ± 3.281 | 370.531 ± 3.023 | 0.225 ± 2.537 | -1.590 … 2.040 | 0.2802 (9) | 0.7857 | 1 | True |
| slow-pad | 10 | 471.781 ± 4.254 | 472.691 ± 6.093 | 0.910 ± 3.034 | -1.260 … 3.081 | 0.9487 (9) | 0.3675 | 1 | True |
| three-osc-keys | 10 | 309.897 ± 2.545 | 310.601 ± 2.455 | 0.705 ± 2.067 | -0.774 … 2.183 | 1.078 (9) | 0.3091 | 1 | True |
| phase-mod-bell | 10 | 181.080 ± 2.034 | 180.473 ± 2.126 | -0.607 ± 2.086 | -2.099 … 0.885 | -0.9201 (9) | 0.3815 | 1 | True |
| soft-bass | 10 | 93.278 ± 0.881 | 94.176 ± 0.979 | 0.898 ± 0.725 | 0.380 … 1.417 | 3.917 (9) | 0.003527 | 0.03527 | True |
| hard-lead | 10 | 79.716 ± 0.743 | 80.045 ± 0.977 | 0.329 ± 0.798 | -0.242 … 0.900 | 1.304 (9) | 0.2247 | 1 | True |
| idle-pad | 10 | 147.199 ± 1.644 | 145.201 ± 1.727 | -1.998 ± 1.139 | -2.813 … -1.183 | -5.546 (9) | 0.0003584 | 0.004659 | True |
| auto-cutoff | 10 | 404.742 ± 3.353 | 402.595 ± 3.697 | -2.147 ± 2.065 | -3.624 … -0.670 | -3.289 (9) | 0.009396 | 0.07517 | True |
| auto-resonance | 10 | 455.985 ± 3.522 | 451.083 ± 3.702 | -4.901 ± 3.475 | -7.387 … -2.415 | -4.46 (9) | 0.001577 | 0.01893 | True |
| auto-drive | 10 | 653.025 ± 6.703 | 641.743 ± 4.579 | -11.282 ± 4.017 | -14.156 … -8.409 | -8.882 (9) | 9.51e-06 | 0.0001331 | True |
| auto-mix | 10 | 656.657 ± 5.453 | 642.885 ± 4.525 | -13.772 ± 4.360 | -16.891 … -10.654 | -9.989 (9) | 3.61e-06 | 5.776e-05 | True |
| auto-pan | 10 | 447.718 ± 3.426 | 442.239 ± 3.236 | -5.479 ± 1.282 | -6.397 … -4.562 | -13.51 (9) | 2.787e-07 | 5.016e-06 | True |
| auto-volume | 10 | 425.005 ± 4.362 | 419.345 ± 3.548 | -5.661 ± 1.992 | -7.086 … -4.235 | -8.984 (9) | 8.662e-06 | 0.0001299 | True |
| auto-width | 10 | 444.251 ± 3.484 | 435.561 ± 4.067 | -8.690 ± 2.497 | -10.476 … -6.904 | -11.01 (9) | 1.602e-06 | 2.724e-05 | True |
| auto-phase-mod | 10 | 248.275 ± 1.746 | 236.688 ± 2.120 | -11.587 ± 1.637 | -12.757 … -10.416 | -22.39 (9) | 3.354e-09 | 6.373e-08 | True |

## 波形比較

audio: 57条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R17-cursor-slope/audio/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R17-cursor-slope/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R17-cursor-slope/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R17-cursor-slope/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R17-cursor-slope/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R17-cursor-slope/audio/audio.json)
