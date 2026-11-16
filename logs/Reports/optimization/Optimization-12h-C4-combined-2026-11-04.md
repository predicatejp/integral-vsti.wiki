# C4-combined: 第4統合候補

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

個別の改善を組み合わせ、固定した最初の実装27ecc45から全体の効果を確認する。対象1982652は、未使用Voiceの省略、消音発振器の状態更新、波形テーブル参照、検証済み入力経路、Envelopeの差分更新と設定時の準備、ステレオSVF、出力の定数選択、設定配送範囲、変更キューの絞り込み、左右が同じDistortionの再利用を含む。

## 条件

標準19ケースにDetune・Amp Sustain・Osc2 Volume・Osc2 Tuneの連続操作4ケースを追加した23ケース。DSP直接生成。

23ケース、48 kHz、256サンプル、4秒分生成、20ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120431で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

全23ケースで有意に短縮した。固定発音は14.27〜37.57%、オートメーションは14.04〜27.95%短縮し、未発音は98.20%短縮した。発音中の半減を引き続き目指し、系列化とADAA内部計算を検討する。69標準・追加条件の最大絶対誤差は3.24696×10⁻¹⁰、12急変条件は6.45904×10⁻⁸。105テストに成功した。

[[logs/assets/optimization-12h-2026-11-04/C4-combined/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 37.539 ± 1.571 | 23.435 ± 0.338 | -14.105 ± 1.487 | -14.800 … -13.409 | -42.43 (19) | 2.743e-20 | 2.743e-20 | False |
| saw-bass | 20 | 62.363 ± 1.452 | 45.450 ± 0.569 | -16.913 ± 1.458 | -17.596 … -16.231 | -51.88 (19) | 6.21e-22 | 1.863e-21 | False |
| triangle-pluck | 20 | 115.171 ± 1.645 | 78.689 ± 0.656 | -36.482 ± 1.591 | -37.226 … -35.737 | -102.6 (19) | 1.546e-27 | 1.645e-26 | False |
| square-lead | 20 | 61.559 ± 0.698 | 46.489 ± 0.448 | -15.070 ± 0.463 | -15.287 … -14.853 | -145.5 (19) | 2.037e-30 | 3.055e-29 | False |
| saw-chords | 20 | 365.582 ± 2.802 | 265.932 ± 1.850 | -99.649 ± 1.606 | -100.401 … -98.897 | -277.5 (19) | 9.583e-36 | 2.108e-34 | False |
| slow-pad | 20 | 468.559 ± 3.669 | 361.465 ± 2.473 | -107.094 ± 2.736 | -108.374 … -105.814 | -175.1 (19) | 6.047e-32 | 1.028e-30 | False |
| three-osc-keys | 20 | 306.187 ± 3.651 | 247.064 ± 4.497 | -59.123 ± 5.265 | -61.587 … -56.659 | -50.22 (19) | 1.146e-21 | 2.293e-21 | False |
| phase-mod-bell | 20 | 175.995 ± 1.424 | 150.879 ± 1.339 | -25.116 ± 0.778 | -25.480 … -24.751 | -144.3 (19) | 2.372e-30 | 3.321e-29 | False |
| soft-bass | 20 | 86.871 ± 1.074 | 71.461 ± 0.610 | -15.411 ± 0.699 | -15.738 … -15.084 | -98.61 (19) | 3.258e-27 | 2.932e-26 | False |
| hard-lead | 20 | 72.298 ± 0.709 | 60.431 ± 0.606 | -11.867 ± 0.740 | -12.213 … -11.521 | -71.73 (19) | 1.354e-24 | 6.771e-24 | False |
| idle-pad | 20 | 139.422 ± 1.547 | 2.517 ± 0.123 | -136.905 ± 1.541 | -137.626 … -136.183 | -397.2 (19) | 1.056e-38 | 2.428e-37 | True |
| auto-cutoff | 20 | 379.722 ± 3.257 | 280.227 ± 2.248 | -99.495 ± 2.050 | -100.455 … -98.536 | -217 (19) | 1.025e-33 | 2.049e-32 | False |
| auto-resonance | 20 | 421.374 ± 3.424 | 303.616 ± 2.800 | -117.758 ± 2.871 | -119.101 … -116.414 | -183.5 (19) | 2.486e-32 | 4.723e-31 | False |
| auto-drive | 20 | 606.715 ± 3.551 | 521.516 ± 5.976 | -85.199 ± 4.507 | -87.308 … -83.089 | -84.54 (19) | 6.033e-26 | 4.223e-25 | False |
| auto-mix | 20 | 608.170 ± 4.956 | 520.668 ± 3.316 | -87.501 ± 4.499 | -89.607 … -85.396 | -86.99 (19) | 3.512e-26 | 2.809e-25 | False |
| auto-pan | 20 | 411.596 ± 2.940 | 308.038 ± 3.917 | -103.558 ± 3.849 | -105.360 … -101.757 | -120.3 (19) | 7.454e-29 | 9.69e-28 | False |
| auto-volume | 20 | 391.583 ± 3.156 | 294.848 ± 2.043 | -96.735 ± 2.373 | -97.845 … -95.624 | -182.3 (19) | 2.799e-32 | 5.038e-31 | False |
| auto-width | 20 | 405.992 ± 3.714 | 301.309 ± 2.871 | -104.683 ± 2.968 | -106.072 … -103.294 | -157.7 (19) | 4.377e-31 | 7.003e-30 | False |
| auto-phase-mod | 20 | 208.461 ± 2.795 | 176.214 ± 1.551 | -32.248 ± 2.203 | -33.279 … -31.216 | -65.45 (19) | 7.68e-24 | 3.072e-23 | False |
| extra-auto-detune | 20 | 714.180 ± 6.647 | 611.469 ± 4.345 | -102.712 ± 5.630 | -105.347 … -100.077 | -81.59 (19) | 1.182e-25 | 7.094e-25 | False |
| extra-auto-amp-sustain | 20 | 510.870 ± 5.023 | 433.389 ± 3.363 | -77.481 ± 3.373 | -79.060 … -75.903 | -102.7 (19) | 1.496e-27 | 1.645e-26 | True |
| extra-auto-osc-volume | 20 | 444.985 ± 5.413 | 324.413 ± 2.443 | -120.572 ± 4.650 | -122.748 … -118.396 | -116 (19) | 1.506e-28 | 1.807e-27 | False |
| extra-auto-osc-tune | 20 | 460.484 ± 3.338 | 335.435 ± 2.488 | -125.050 ± 2.260 | -126.108 … -123.992 | -247.4 (19) | 8.484e-35 | 1.782e-33 | False |

## 波形比較

audio: 69条件、最大絶対誤差 3.24696492e-10。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/C4-combined/audio/absolute-error.png|alt=最大絶対誤差]]

stress: 12条件、最大絶対誤差 6.45903504e-08。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/C4-combined/stress/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C4-combined/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C4-combined/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C4-combined/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C4-combined/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C4-combined/audio/audio.json)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C4-combined/stress/audio.json)
