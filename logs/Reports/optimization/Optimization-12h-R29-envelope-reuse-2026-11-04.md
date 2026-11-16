# R29-envelope-reuse: 既存Envelope設定を再利用して指数換算を限定する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

R25で追加した80バイトの重複キャッシュを避け、Voice 0が持つ実単位のAHDSRを出発点として、変更項目だけを換算する。

## 条件

第5統合候補21db175との23ケース、20ブロック比較。

23ケース、48 kHz、256サンプル、4秒分生成、20ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120438で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用を保留する。Sustain連続変更は12.32%、Detuneは6.89%、固定Modは0.70%短縮した一方、Mod連続変更は0.74%有意に悪化した。69波形条件のf64最大絶対誤差は2.36e−15、f32出力は完全一致した。既定値のリテラルと正規化値からの往復換算で丸めが異なるため、f64の完全一致とはしない。

[[logs/assets/optimization-12h-2026-11-04/R29-envelope-reuse/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 23.106 ± 0.699 | 22.934 ± 0.144 | -0.172 ± 0.727 | -0.512 … 0.168 | -1.058 (19) | 0.3033 | 1 | False |
| saw-bass | 20 | 45.021 ± 0.194 | 45.288 ± 0.476 | 0.266 ± 0.471 | 0.046 … 0.487 | 2.532 (19) | 0.02031 | 0.325 | True |
| triangle-pluck | 20 | 78.288 ± 0.366 | 78.129 ± 0.377 | -0.158 ± 0.565 | -0.423 … 0.106 | -1.253 (19) | 0.2255 | 1 | True |
| square-lead | 20 | 46.192 ± 0.244 | 46.107 ± 0.256 | -0.085 ± 0.156 | -0.158 … -0.012 | -2.436 (19) | 0.02487 | 0.3358 | False |
| saw-chords | 20 | 264.860 ± 1.354 | 266.123 ± 2.262 | 1.263 ± 2.587 | 0.052 … 2.474 | 2.183 (19) | 0.04182 | 0.46 | True |
| slow-pad | 20 | 360.909 ± 1.613 | 361.887 ± 1.126 | 0.978 ± 2.075 | 0.007 … 1.949 | 2.108 (19) | 0.04858 | 0.4858 | True |
| three-osc-keys | 20 | 244.382 ± 0.617 | 244.098 ± 1.047 | -0.285 ± 1.146 | -0.821 … 0.252 | -1.11 (19) | 0.2807 | 1 | False |
| phase-mod-bell | 20 | 150.031 ± 0.326 | 148.981 ± 0.405 | -1.050 ± 0.501 | -1.284 … -0.815 | -9.372 (19) | 1.482e-08 | 3.111e-07 | True |
| soft-bass | 20 | 71.074 ± 0.203 | 71.174 ± 0.172 | 0.100 ± 0.239 | -0.011 … 0.212 | 1.883 (19) | 0.07515 | 0.6764 | True |
| hard-lead | 20 | 58.306 ± 0.236 | 58.145 ± 0.190 | -0.161 ± 0.299 | -0.301 … -0.021 | -2.407 (19) | 0.02644 | 0.3358 | False |
| idle-pad | 20 | 2.565 ± 0.154 | 2.533 ± 0.134 | -0.032 ± 0.199 | -0.125 … 0.061 | -0.7176 (19) | 0.4818 | 1 | True |
| auto-cutoff | 20 | 279.114 ± 1.604 | 278.954 ± 1.173 | -0.160 ± 2.117 | -1.150 … 0.831 | -0.3373 (19) | 0.7396 | 1 | True |
| auto-resonance | 20 | 302.428 ± 0.922 | 302.729 ± 1.088 | 0.301 ± 1.162 | -0.243 … 0.845 | 1.158 (19) | 0.261 | 1 | True |
| auto-drive | 20 | 517.920 ± 0.826 | 518.560 ± 0.731 | 0.640 ± 1.137 | 0.108 … 1.173 | 2.517 (19) | 0.02096 | 0.325 | True |
| auto-mix | 20 | 517.874 ± 0.943 | 519.425 ± 2.130 | 1.551 ± 2.220 | 0.512 … 2.590 | 3.125 (19) | 0.005572 | 0.1059 | True |
| auto-pan | 20 | 306.528 ± 2.693 | 307.603 ± 3.532 | 1.076 ± 4.354 | -0.962 … 3.114 | 1.105 (19) | 0.2829 | 1 | True |
| auto-volume | 20 | 293.364 ± 0.829 | 293.943 ± 0.543 | 0.579 ± 1.055 | 0.085 … 1.073 | 2.453 (19) | 0.02399 | 0.3358 | True |
| auto-width | 20 | 299.976 ± 2.421 | 301.620 ± 1.642 | 1.644 ± 2.780 | 0.343 … 2.945 | 2.645 (19) | 0.01598 | 0.2716 | True |
| auto-phase-mod | 20 | 175.297 ± 0.703 | 176.587 ± 0.875 | 1.290 ± 1.257 | 0.702 … 1.878 | 4.592 (19) | 0.0001991 | 0.003981 | True |
| extra-auto-detune | 20 | 609.773 ± 3.805 | 567.746 ± 3.068 | -42.027 ± 5.408 | -44.558 … -39.496 | -34.76 (19) | 1.16e-18 | 2.551e-17 | True |
| extra-auto-amp-sustain | 20 | 430.700 ± 2.490 | 377.630 ± 1.920 | -53.070 ± 2.498 | -54.239 … -51.900 | -95.01 (19) | 6.592e-27 | 1.516e-25 | True |
| extra-auto-osc-volume | 20 | 322.436 ± 1.550 | 324.193 ± 1.948 | 1.757 ± 2.709 | 0.489 … 3.025 | 2.9 (19) | 0.009169 | 0.165 | True |
| extra-auto-osc-tune | 20 | 335.885 ± 9.770 | 335.677 ± 1.605 | -0.208 ± 9.934 | -4.857 … 4.441 | -0.09348 (19) | 0.9265 | 1 | True |

## 波形比較

audio: 69条件、最大絶対誤差 2.35922393e-15。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R29-envelope-reuse/audio/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R29-envelope-reuse/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R29-envelope-reuse/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R29-envelope-reuse/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R29-envelope-reuse/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R29-envelope-reuse/audio/audio.json)
