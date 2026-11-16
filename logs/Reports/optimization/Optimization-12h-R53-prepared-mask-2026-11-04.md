# R53-prepared-mask: 発振器ごとの再準備を20ブロックで再確認する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

O31で採用した3基別の準備済みビットを350f5b4へ統合し、0faf609として改めて測定する。変わったWaveform・Tune・Detuneだけを再準備し、Note Onやレート変更では3基とも再準備する。VoiceStateのサイズは3560バイトのまま。

## 判断

採用を継続する。連続操作12ケースが2.29〜9.23%、Sineが8.99%、Padが0.60%有意に短縮した。残る9ケースは差未検出、有意悪化0。69標準音声条件と9可変長条件はf64/f32の数値差0。独立した約302万sample試験では、毎sample全発振器を再準備する参照に対して音声のbit差0だった。inactive入力の変調フラグを除き既存DSP Stateも一致した。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## DSP系列生成・標準19＋追加操作4

23ケース、20ブロック、音声バッファ256サンプル、seed=120468。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R53-prepared-mask/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 14.419 ± 0.174 | 13.122 ± 0.204 | -1.297 ± 0.227 | -1.403 … -1.191 | -25.53 (19) | 3.614e-16 | 5.421e-15 | True |
| saw-bass | 20 | 35.662 ± 0.393 | 36.117 ± 2.199 | 0.455 ± 2.065 | -0.512 … 1.421 | 0.985 (19) | 0.337 | 1 | True |
| triangle-pluck | 20 | 56.325 ± 0.513 | 56.593 ± 1.542 | 0.268 ± 1.624 | -0.492 … 1.028 | 0.738 (19) | 0.4695 | 1 | True |
| square-lead | 20 | 34.097 ± 0.424 | 34.083 ± 0.596 | -0.014 ± 0.494 | -0.245 … 0.218 | -0.1228 (19) | 0.9036 | 1 | True |
| saw-chords | 20 | 191.853 ± 12.540 | 188.897 ± 1.638 | -2.956 ± 12.769 | -8.932 … 3.020 | -1.035 (19) | 0.3135 | 1 | True |
| slow-pad | 20 | 284.254 ± 2.338 | 282.562 ± 2.113 | -1.692 ± 1.870 | -2.567 … -0.817 | -4.046 (19) | 0.0006892 | 0.006892 | True |
| three-osc-keys | 20 | 186.468 ± 1.613 | 186.302 ± 1.809 | -0.166 ± 1.861 | -1.037 … 0.705 | -0.3981 (19) | 0.695 | 1 | True |
| phase-mod-bell | 20 | 84.403 ± 0.877 | 83.829 ± 0.690 | -0.574 ± 0.921 | -1.006 … -0.143 | -2.789 (19) | 0.0117 | 0.1053 | True |
| soft-bass | 20 | 44.155 ± 2.666 | 43.345 ± 0.567 | -0.810 ± 2.762 | -2.102 … 0.483 | -1.311 (19) | 0.2055 | 1 | True |
| hard-lead | 20 | 36.259 ± 0.471 | 36.087 ± 0.350 | -0.172 ± 0.378 | -0.348 … 0.005 | -2.03 (19) | 0.05655 | 0.4524 | True |
| idle-pad | 20 | 0.966 ± 0.015 | 0.971 ± 0.018 | 0.005 ± 0.023 | -0.006 … 0.015 | 0.9172 (19) | 0.3705 | 1 | True |
| auto-cutoff | 20 | 243.907 ± 1.344 | 222.678 ± 2.115 | -21.229 ± 2.231 | -22.273 … -20.184 | -42.55 (19) | 2.598e-20 | 5.715e-19 | True |
| auto-resonance | 20 | 263.793 ± 1.951 | 239.441 ± 1.378 | -24.352 ± 2.311 | -25.434 … -23.270 | -47.12 (19) | 3.812e-21 | 8.768e-20 | True |
| auto-drive | 20 | 485.981 ± 4.133 | 461.789 ± 3.119 | -24.191 ± 3.458 | -25.810 … -22.573 | -31.28 (19) | 8.294e-18 | 1.493e-16 | True |
| auto-mix | 20 | 484.209 ± 3.018 | 461.291 ± 4.754 | -22.918 ± 5.380 | -25.436 … -20.399 | -19.05 (19) | 7.709e-14 | 1.002e-12 | True |
| auto-pan | 20 | 275.137 ± 2.707 | 250.108 ± 1.827 | -25.029 ± 3.359 | -26.601 … -23.457 | -33.33 (19) | 2.545e-18 | 4.836e-17 | True |
| auto-volume | 20 | 259.909 ± 1.895 | 236.608 ± 2.099 | -23.302 ± 2.575 | -24.507 … -22.097 | -40.47 (19) | 6.663e-20 | 1.399e-18 | True |
| auto-width | 20 | 267.432 ± 4.117 | 242.802 ± 2.600 | -24.629 ± 3.592 | -26.310 … -22.948 | -30.67 (19) | 1.201e-17 | 2.026e-16 | True |
| auto-phase-mod | 20 | 158.317 ± 1.633 | 152.623 ± 1.181 | -5.694 ± 1.189 | -6.250 … -5.137 | -21.41 (19) | 9.19e-15 | 1.287e-13 | True |
| extra-auto-detune | 20 | 534.609 ± 4.420 | 511.736 ± 6.283 | -22.873 ± 7.914 | -26.577 … -19.169 | -12.92 (19) | 7.321e-11 | 8.785e-10 | True |
| extra-auto-amp-sustain | 20 | 395.512 ± 2.950 | 376.655 ± 3.206 | -18.857 ± 2.749 | -20.144 … -17.571 | -30.68 (19) | 1.192e-17 | 2.026e-16 | True |
| extra-auto-osc-volume | 20 | 290.966 ± 2.927 | 267.048 ± 2.448 | -23.918 ± 2.880 | -25.266 … -22.570 | -37.15 (19) | 3.333e-19 | 6.666e-18 | True |
| extra-auto-osc-tune | 20 | 301.810 ± 1.519 | 294.905 ± 3.108 | -6.905 ± 3.093 | -8.352 … -5.457 | -9.982 (19) | 5.417e-09 | 5.959e-08 | True |

## 波形比較 audio

69条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R53-prepared-mask/audio/absolute-error.png|alt=最大絶対誤差]]

## 波形比較 batch

9条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R53-prepared-mask/batch/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R53-prepared-mask/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R53-prepared-mask/audio/audio.json)
- [batch/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R53-prepared-mask/batch/audio.json)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R53-prepared-mask/before.patch)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R53-prepared-mask/paired.json)
