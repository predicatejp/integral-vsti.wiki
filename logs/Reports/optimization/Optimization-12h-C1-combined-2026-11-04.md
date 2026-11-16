# C1-combined: 第1統合候補：不要な発音処理とテーブル参照の整理

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

R1（未使用Voiceを巡回しない）、R2（消音かつ変調先もない発振器は状態だけ更新）、O4（静的テーブルの参照を保持）、O7（Voiceで保証した入力を毎回再検証しない）を組み合わせ、改善が相殺されないか調べる。

## 測定条件

固定基準27ecc45と、第1統合候補bbf8284を20ブロックで比較した。

基準は`27ecc45`。19ケース、48 kHz、256サンプル、4秒分生成、20ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間は5秒。ブロック内で変更前後・ケース順をseed=120410で無作為化した。対応のある両側t検定と、今回の全ケースを1族とするHolm補正（α=0.05）を用いる。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。

## 結果と判断

18ケースで有意に短縮した。発音ケースの有意な短縮は3.33〜16.91%、未発音idle-padは98.10%。soft-bassは差を検出しなかった。有意な悪化は検出しなかった。標準57比較と最大Gain・32Voice・急変・Noiseを含む12比較で全出力が完全一致した。100テストに成功した。発音中のCPU半減へ向け、Envelope・Filter・ADAAの処理を引き続き評価する。

[[logs/assets/optimization-12h-2026-11-04/C1-combined/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 37.898 ± 3.464 | 31.490 ± 1.592 | -6.408 ± 3.938 | -8.251 … -4.565 | -7.278 (19) | 6.634e-07 | 2.654e-06 | True |
| saw-bass | 20 | 61.736 ± 0.249 | 54.833 ± 0.230 | -6.903 ± 0.352 | -7.068 … -6.738 | -87.63 (19) | 3.054e-26 | 4.582e-25 | True |
| triangle-pluck | 20 | 114.559 ± 0.431 | 95.491 ± 1.393 | -19.068 ± 1.456 | -19.750 … -18.387 | -58.56 (19) | 6.286e-23 | 7.543e-22 | True |
| square-lead | 20 | 61.178 ± 0.362 | 55.899 ± 4.873 | -5.278 ± 4.934 | -7.588 … -2.969 | -4.784 (19) | 0.000129 | 0.000387 | True |
| saw-chords | 20 | 366.913 ± 6.268 | 322.828 ± 1.655 | -44.085 ± 6.571 | -47.160 … -41.010 | -30.01 (19) | 1.804e-17 | 1.623e-16 | True |
| slow-pad | 20 | 466.617 ± 1.079 | 419.846 ± 1.485 | -46.772 ± 1.712 | -47.573 … -45.971 | -122.2 (19) | 5.565e-29 | 9.46e-28 | True |
| three-osc-keys | 20 | 305.809 ± 3.541 | 286.452 ± 3.234 | -19.357 ± 4.915 | -21.658 … -17.057 | -17.61 (19) | 3.166e-13 | 2.533e-12 | True |
| phase-mod-bell | 20 | 175.136 ± 0.443 | 167.295 ± 0.524 | -7.841 ± 0.676 | -8.157 … -7.525 | -51.9 (19) | 6.148e-22 | 6.148e-21 | True |
| soft-bass | 20 | 86.316 ± 0.214 | 82.828 ± 9.919 | -3.489 ± 9.895 | -8.120 … 1.142 | -1.577 (19) | 0.1314 | 0.1314 | True |
| hard-lead | 20 | 72.086 ± 0.478 | 65.475 ± 0.216 | -6.611 ± 0.360 | -6.779 … -6.443 | -82.22 (19) | 1.022e-25 | 1.431e-24 | True |
| idle-pad | 20 | 139.251 ± 0.908 | 2.649 ± 0.075 | -136.602 ± 0.915 | -137.030 … -136.174 | -667.9 (19) | 5.43e-43 | 1.032e-41 | True |
| auto-cutoff | 20 | 378.108 ± 1.306 | 335.937 ± 1.123 | -42.171 ± 1.491 | -42.869 … -41.474 | -126.5 (19) | 2.875e-29 | 5.174e-28 | True |
| auto-resonance | 20 | 420.230 ± 1.486 | 375.867 ± 0.868 | -44.363 ± 1.919 | -45.261 … -43.465 | -103.4 (19) | 1.322e-27 | 2.115e-26 | True |
| auto-drive | 20 | 603.695 ± 2.386 | 556.286 ± 1.706 | -47.409 ± 2.616 | -48.633 … -46.185 | -81.06 (19) | 1.339e-25 | 1.74e-24 | True |
| auto-mix | 20 | 603.465 ± 2.304 | 564.831 ± 37.760 | -38.634 ± 37.366 | -56.122 … -21.146 | -4.624 (19) | 0.0001852 | 0.000387 | True |
| auto-pan | 20 | 414.088 ± 12.600 | 367.217 ± 2.300 | -46.870 ± 12.966 | -52.939 … -40.802 | -16.17 (19) | 1.465e-12 | 9.304e-12 | True |
| auto-volume | 20 | 396.421 ± 20.957 | 348.303 ± 1.138 | -48.118 ± 20.828 | -57.866 … -38.370 | -10.33 (19) | 3.103e-09 | 1.552e-08 | True |
| auto-width | 20 | 404.741 ± 3.191 | 361.007 ± 1.462 | -43.733 ± 3.393 | -45.322 … -42.145 | -57.64 (19) | 8.496e-23 | 9.345e-22 | True |
| auto-phase-mod | 20 | 206.986 ± 1.615 | 200.084 ± 1.342 | -6.902 ± 1.899 | -7.791 … -6.013 | -16.25 (19) | 1.329e-12 | 9.304e-12 | True |

## 再現資料

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C1-combined/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C1-combined/statistics.md.txt)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C1-combined/audio/audio.json)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C1-combined/stress/audio.json)
- [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C1-combined/candidate.patch)
