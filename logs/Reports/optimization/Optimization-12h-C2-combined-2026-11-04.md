# C2: 第2統合候補 — EnvelopeとステレオFilter

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

第1統合候補に、線形AHDSRの漸化式（E2）と左右を同時処理するSSE2 SVF（F3）を追加した。SVFはlow/band/highの3出力と状態更新を担当し、Filterが出力を選択して1段・2段を構成する。

## 測定条件

固定基準`27ecc45`と`b0fb654`を比較。標準19ケース、48 kHz、256サンプル、4秒分生成、20ブロック。各実行前に2秒分を準備し、最低10 msかつ1シナリオを完走するburn-inを設けた。ブロック間5秒、seed=120411でブロック内順序を無作為化。対応のある両側t検定と19ケースのHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。

## 結果

全19ケースで有意に短縮した。発音中は6.66〜32.05%、未発音idle-padは98.13%短縮した。CPU半減は未発音時に達成している。発音中のさらなる削減を検討する。

[[logs/assets/optimization-12h-2026-11-04/C2-combined/performance.png|alt=第2統合候補の処理時間比と対応差]]

時間の単位はns/frame。95%信頼区間はケース単位。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 37.400 ± 1.519 | 25.412 ± 0.116 | -11.988 ± 1.530 | -12.704 … -11.272 | -35.05 (19) | 9.9e-19 | 1.98e-18 | False |
| saw-bass | 20 | 61.740 ± 0.146 | 50.598 ± 0.320 | -11.142 ± 0.279 | -11.273 … -11.012 | -178.5 (19) | 4.164e-32 | 7.496e-31 | False |
| triangle-pluck | 20 | 114.936 ± 1.261 | 86.977 ± 0.271 | -27.959 ± 1.290 | -28.563 … -27.356 | -96.95 (19) | 4.498e-27 | 5.398e-26 | False |
| square-lead | 20 | 61.099 ± 0.188 | 50.653 ± 0.344 | -10.445 ± 0.410 | -10.637 … -10.254 | -114 (19) | 2.083e-28 | 3.125e-27 | False |
| saw-chords | 20 | 365.599 ± 2.912 | 297.568 ± 0.984 | -68.031 ± 3.278 | -69.565 … -66.497 | -92.83 (19) | 1.025e-26 | 1.127e-25 | False |
| slow-pad | 20 | 466.861 ± 2.796 | 396.660 ± 0.851 | -70.202 ± 2.472 | -71.358 … -69.045 | -127 (19) | 2.672e-29 | 4.542e-28 | False |
| three-osc-keys | 20 | 306.147 ± 3.346 | 264.230 ± 3.291 | -41.917 ± 4.868 | -44.195 … -39.638 | -38.51 (19) | 1.699e-19 | 5.096e-19 | False |
| phase-mod-bell | 20 | 175.658 ± 0.869 | 158.705 ± 0.677 | -16.953 ± 1.215 | -17.522 … -16.385 | -62.41 (19) | 1.888e-23 | 1.322e-22 | False |
| soft-bass | 20 | 86.403 ± 0.218 | 80.644 ± 0.156 | -5.758 ± 0.226 | -5.864 … -5.653 | -113.9 (19) | 2.125e-28 | 3.125e-27 | False |
| hard-lead | 20 | 72.038 ± 0.302 | 64.727 ± 0.148 | -7.311 ± 0.320 | -7.460 … -7.161 | -102.3 (19) | 1.628e-27 | 2.116e-26 | False |
| idle-pad | 20 | 140.603 ± 7.491 | 2.625 ± 0.097 | -137.978 ± 7.526 | -141.500 … -134.455 | -81.99 (19) | 1.078e-25 | 9.705e-25 | True |
| auto-cutoff | 20 | 378.475 ± 1.402 | 310.857 ± 1.815 | -67.617 ± 2.619 | -68.843 … -66.392 | -115.5 (19) | 1.628e-28 | 2.605e-27 | False |
| auto-resonance | 20 | 420.281 ± 1.800 | 351.765 ± 2.624 | -68.516 ± 3.625 | -70.213 … -66.820 | -84.53 (19) | 6.041e-26 | 6.041e-25 | False |
| auto-drive | 20 | 605.528 ± 3.866 | 558.959 ± 1.082 | -46.569 ± 3.819 | -48.357 … -44.782 | -54.54 (19) | 2.413e-22 | 1.207e-21 | False |
| auto-mix | 20 | 602.614 ± 1.216 | 560.201 ± 3.511 | -42.414 ± 3.377 | -43.994 … -40.833 | -56.17 (19) | 1.382e-22 | 8.294e-22 | False |
| auto-pan | 20 | 412.571 ± 4.037 | 341.922 ± 2.924 | -70.650 ± 4.799 | -72.896 … -68.404 | -65.84 (19) | 6.867e-24 | 5.493e-23 | False |
| auto-volume | 20 | 390.450 ± 1.247 | 323.634 ± 0.887 | -66.816 ± 1.452 | -67.495 … -66.136 | -205.7 (19) | 2.821e-33 | 5.36e-32 | False |
| auto-width | 20 | 405.828 ± 5.509 | 334.944 ± 1.910 | -70.884 ± 5.991 | -73.688 … -68.081 | -52.92 (19) | 4.268e-22 | 1.707e-21 | False |
| auto-phase-mod | 20 | 208.077 ± 4.065 | 190.375 ± 1.773 | -17.701 ± 4.623 | -19.865 … -15.538 | -17.12 (19) | 5.247e-13 | 5.247e-13 | False |

## 波形精度

標準19ケース×44.1/48/96 kHz×6秒の最大絶対差は3.25×10⁻¹⁰、32Voice・7Unison・最大Gain・パラメーター急変・Noiseを含む12比較の最大絶対差は1.03×10⁻⁷（約−139.8 dBFS）。時間・音量・位相の合わせ直しは行っていない。101テストに成功した。

[[logs/assets/optimization-12h-2026-11-04/C2-combined/stress/absolute-error.png|alt=急変・高負荷条件の最大絶対波形差]]

## 判断

統合候補として維持する。構成要素の検証に加え、組み合わせた最終出力と速度で目標への進捗を判定する。

## 再現資料

- [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C2-combined/candidate.patch)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C2-combined/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C2-combined/statistics.md.txt)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C2-combined/audio/audio.json)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C2-combined/stress/audio.json)
