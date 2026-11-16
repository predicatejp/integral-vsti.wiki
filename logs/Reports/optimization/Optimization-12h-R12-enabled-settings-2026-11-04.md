# R12-enabled-settings: 設定変更の配送先を有効なPolyphonyへ絞る

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

設定を全32Voiceへ配送していたため、Polyphonyが少ない音色でもオートメーションの負荷が32Voice分発生していた。現在のPolyphony範囲だけを更新し、Polyphonyを増やした時点で追加枠へ現在の全設定を同期する。状態フィールドは増やさない。

## 測定条件

標準19ケースにDetune・Amp Sustain・Osc2 Volume・Osc2 Tuneの連続変化4ケースを加えた。

23ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間は5秒。ブロック内の実装・ケース順をseed=120412で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。

比較パッチは固定基準27ecc45から適用する。ソースとバイナリの識別情報は生データに記録した。

## 結果と判断

採用候補として統合した。Detuneは7.16%、Amp Sustainは10.85%、Osc2 Volumeは7.41%、Osc2 Tuneは7.17%有意に短縮した。Resonanceは4.12%、Mixは0.97%、Modは3.44%短縮した。有意な悪化は検出しなかった。69標準・追加条件と、Polyphony増減・設定急変・Noiseを含む12比較は全サンプル一致した。無効枠に設定を配送しなかった後のPolyphony増加を検証する回帰テストを追加した。

[[logs/assets/optimization-12h-2026-11-04/R12-enabled-settings/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 37.741 ± 2.287 | 36.835 ± 0.148 | -0.906 ± 2.296 | -2.549 … 0.736 | -1.249 (9) | 0.2433 | 1 | True |
| saw-bass | 10 | 61.781 ± 0.253 | 64.526 ± 8.516 | 2.745 ± 8.572 | -3.387 … 8.877 | 1.013 (9) | 0.3377 | 1 | True |
| triangle-pluck | 10 | 115.263 ± 2.526 | 114.454 ± 0.444 | -0.809 ± 2.573 | -2.650 … 1.031 | -0.9947 (9) | 0.3459 | 1 | True |
| square-lead | 10 | 61.886 ± 2.554 | 61.156 ± 0.210 | -0.730 ± 2.599 | -2.589 … 1.129 | -0.8885 (9) | 0.3974 | 1 | True |
| saw-chords | 10 | 365.124 ± 1.710 | 372.709 ± 22.743 | 7.585 ± 22.914 | -8.807 … 23.977 | 1.047 (9) | 0.3225 | 1 | True |
| slow-pad | 10 | 466.540 ± 1.480 | 467.236 ± 0.611 | 0.696 ± 1.443 | -0.337 … 1.728 | 1.525 (9) | 0.1617 | 1 | True |
| three-osc-keys | 10 | 306.572 ± 3.042 | 305.109 ± 1.417 | -1.463 ± 3.767 | -4.157 … 1.232 | -1.228 (9) | 0.2506 | 1 | True |
| phase-mod-bell | 10 | 174.785 ± 0.553 | 175.036 ± 0.730 | 0.251 ± 1.126 | -0.555 … 1.056 | 0.7044 (9) | 0.499 | 1 | True |
| soft-bass | 10 | 86.466 ± 0.387 | 86.248 ± 0.181 | -0.218 ± 0.437 | -0.530 … 0.095 | -1.575 (9) | 0.1496 | 1 | True |
| hard-lead | 10 | 72.238 ± 0.525 | 71.702 ± 0.512 | -0.536 ± 0.746 | -1.069 … -0.002 | -2.271 (9) | 0.04928 | 0.7393 | True |
| idle-pad | 10 | 139.044 ± 1.606 | 140.070 ± 1.277 | 1.027 ± 1.747 | -0.223 … 2.276 | 1.859 (9) | 0.09601 | 1 | True |
| auto-cutoff | 10 | 379.384 ± 2.597 | 377.628 ± 0.890 | -1.756 ± 2.879 | -3.816 … 0.304 | -1.929 (9) | 0.08585 | 1 | True |
| auto-resonance | 10 | 420.859 ± 5.132 | 403.516 ± 2.472 | -17.343 ± 6.420 | -21.935 … -12.750 | -8.543 (9) | 1.305e-05 | 0.0002315 | True |
| auto-drive | 10 | 607.553 ± 6.665 | 598.824 ± 1.395 | -8.730 ± 7.293 | -13.947 … -3.513 | -3.785 (9) | 0.004313 | 0.06901 | True |
| auto-mix | 10 | 604.474 ± 0.580 | 598.612 ± 1.891 | -5.862 ± 2.073 | -7.345 … -4.378 | -8.94 (9) | 9.022e-06 | 0.0001714 | True |
| auto-pan | 10 | 410.785 ± 1.253 | 409.356 ± 2.409 | -1.429 ± 2.562 | -3.261 … 0.404 | -1.764 (9) | 0.1116 | 1 | True |
| auto-volume | 10 | 390.619 ± 1.279 | 391.329 ± 0.524 | 0.710 ± 1.599 | -0.434 … 1.854 | 1.404 (9) | 0.1937 | 1 | True |
| auto-width | 10 | 403.809 ± 1.670 | 402.179 ± 1.941 | -1.630 ± 2.857 | -3.674 … 0.413 | -1.805 (9) | 0.1046 | 1 | True |
| auto-phase-mod | 10 | 206.687 ± 0.939 | 199.577 ± 1.934 | -7.110 ± 2.627 | -8.989 … -5.230 | -8.559 (9) | 1.286e-05 | 0.0002315 | True |
| extra-auto-detune | 10 | 710.314 ± 2.623 | 659.443 ± 6.401 | -50.871 ± 6.670 | -55.642 … -46.100 | -24.12 (9) | 1.731e-09 | 3.462e-08 | True |
| extra-auto-amp-sustain | 10 | 507.877 ± 2.152 | 452.796 ± 1.888 | -55.081 ± 3.483 | -57.572 … -52.589 | -50.01 (9) | 2.562e-12 | 5.894e-11 | True |
| extra-auto-osc-volume | 10 | 443.307 ± 2.443 | 410.437 ± 1.602 | -32.870 ± 2.468 | -34.636 … -31.104 | -42.11 (9) | 1.197e-11 | 2.514e-10 | True |
| extra-auto-osc-tune | 10 | 459.068 ± 2.151 | 426.168 ± 1.098 | -32.901 ± 2.291 | -34.539 … -31.262 | -45.42 (9) | 6.085e-12 | 1.339e-10 | True |

## 波形比較

audio: 69条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R12-enabled-settings/audio/absolute-error.png|alt=最大絶対波形誤差]]

stress: 12条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R12-enabled-settings/stress/absolute-error.png|alt=最大絶対波形誤差]]

## 再現資料

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R12-enabled-settings/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R12-enabled-settings/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R12-enabled-settings/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R12-enabled-settings/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R12-enabled-settings/audio/audio.json)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R12-enabled-settings/stress/audio.json)
