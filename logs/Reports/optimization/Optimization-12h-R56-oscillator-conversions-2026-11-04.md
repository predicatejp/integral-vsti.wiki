# R56-oscillator-conversions: 変わらないTune倍率と発振器音量の換算を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

Waveform・Tune・Volumeをまとめて更新する箇所で、変更されていないTune倍率とVolumeの指数換算も繰り返していた。Voice 0が保持する実単位を参照し、正規化値が変わった項目だけを再換算する。基点8c9754d、2ファイル17行追加・4行削除、追加Stateなし。

## 判断

採用しない。Osc2 Tuneは2.66%有意短縮したが、Sine +3.90%、Drive +0.79%が有意悪化した。20条件は差未検出。69通常・12急変条件はf64/f32の全出力差0、111テストに成功した。固定Sineの音声区間に設定換算は無いため、この差を指数演算の実行回数だけで説明しない。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## DSP系列生成・標準19＋追加操作4

23ケース、10ブロック、音声バッファ256サンプル、seed=120473。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R56-oscillator-conversions/performance/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 13.066 ± 0.158 | 13.576 ± 0.133 | 0.510 ± 0.264 | 0.321 … 0.699 | 6.104 (9) | 0.0001784 | 0.003746 | True |
| saw-bass | 10 | 35.364 ± 0.299 | 35.408 ± 0.229 | 0.044 ± 0.177 | -0.082 … 0.171 | 0.7909 (9) | 0.4493 | 1 | True |
| triangle-pluck | 10 | 56.029 ± 0.296 | 55.879 ± 0.121 | -0.150 ± 0.320 | -0.379 … 0.080 | -1.477 (9) | 0.1738 | 1 | True |
| square-lead | 10 | 33.715 ± 0.093 | 33.707 ± 0.411 | -0.009 ± 0.348 | -0.258 … 0.241 | -0.07811 (9) | 0.9395 | 1 | True |
| saw-chords | 10 | 188.135 ± 0.621 | 188.174 ± 1.012 | 0.039 ± 0.628 | -0.411 … 0.488 | 0.1954 (9) | 0.8495 | 1 | True |
| slow-pad | 10 | 281.491 ± 0.365 | 281.665 ± 0.607 | 0.175 ± 0.605 | -0.258 … 0.608 | 0.9127 (9) | 0.3852 | 1 | True |
| three-osc-keys | 10 | 185.464 ± 0.618 | 185.935 ± 1.929 | 0.470 ± 1.616 | -0.686 … 1.627 | 0.9204 (9) | 0.3814 | 1 | True |
| phase-mod-bell | 10 | 83.342 ± 1.523 | 83.534 ± 1.449 | 0.193 ± 0.350 | -0.057 … 0.443 | 1.743 (9) | 0.1153 | 1 | True |
| soft-bass | 10 | 43.087 ± 0.272 | 43.246 ± 0.218 | 0.159 ± 0.393 | -0.122 … 0.440 | 1.278 (9) | 0.2331 | 1 | True |
| hard-lead | 10 | 35.903 ± 0.241 | 35.899 ± 0.219 | -0.003 ± 0.129 | -0.096 … 0.089 | -0.07732 (9) | 0.9401 | 1 | True |
| idle-pad | 10 | 0.968 ± 0.010 | 0.967 ± 0.010 | -0.001 ± 0.015 | -0.012 … 0.010 | -0.2336 (9) | 0.8206 | 1 | True |
| auto-cutoff | 10 | 220.337 ± 0.346 | 220.653 ± 0.802 | 0.317 ± 0.830 | -0.277 … 0.910 | 1.207 (9) | 0.2583 | 1 | True |
| auto-resonance | 10 | 239.274 ± 1.500 | 239.217 ± 1.558 | -0.057 ± 2.439 | -1.802 … 1.687 | -0.074 (9) | 0.9426 | 1 | True |
| auto-drive | 10 | 459.785 ± 0.483 | 463.400 ± 0.683 | 3.615 ± 0.838 | 3.016 … 4.214 | 13.65 (9) | 2.553e-07 | 5.871e-06 | True |
| auto-mix | 10 | 459.324 ± 1.869 | 462.210 ± 1.618 | 2.887 ± 2.610 | 1.020 … 4.753 | 3.498 (9) | 0.006745 | 0.1349 | True |
| auto-pan | 10 | 249.428 ± 1.333 | 251.051 ± 2.710 | 1.623 ± 3.377 | -0.793 … 4.038 | 1.52 (9) | 0.1629 | 1 | True |
| auto-volume | 10 | 235.000 ± 0.520 | 235.390 ± 0.523 | 0.390 ± 0.575 | -0.021 … 0.801 | 2.146 (9) | 0.06039 | 1 | True |
| auto-width | 10 | 241.323 ± 0.920 | 241.512 ± 1.151 | 0.189 ± 1.390 | -0.805 … 1.184 | 0.431 (9) | 0.6766 | 1 | True |
| auto-phase-mod | 10 | 150.263 ± 0.274 | 150.218 ± 0.388 | -0.044 ± 0.306 | -0.263 … 0.175 | -0.4559 (9) | 0.6593 | 1 | True |
| extra-auto-detune | 10 | 492.621 ± 4.326 | 495.188 ± 3.854 | 2.566 ± 5.506 | -1.373 … 6.505 | 1.474 (9) | 0.1746 | 1 | True |
| extra-auto-amp-sustain | 10 | 362.623 ± 2.935 | 360.566 ± 2.828 | -2.058 ± 3.329 | -4.439 … 0.324 | -1.955 (9) | 0.08233 | 1 | True |
| extra-auto-osc-volume | 10 | 263.741 ± 0.785 | 263.816 ± 0.946 | 0.075 ± 1.370 | -0.905 … 1.055 | 0.1731 (9) | 0.8664 | 1 | True |
| extra-auto-osc-tune | 10 | 294.319 ± 3.386 | 286.485 ± 1.025 | -7.835 ± 3.583 | -10.398 … -5.272 | -6.915 (9) | 6.949e-05 | 0.001529 | True |

## 波形比較 audio

69条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R56-oscillator-conversions/audio/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R56-oscillator-conversions/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R56-oscillator-conversions/audio/audio.json)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R56-oscillator-conversions/before.patch)
- [performance.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R56-oscillator-conversions/performance.json)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R56-oscillator-conversions/stress/audio.json)
