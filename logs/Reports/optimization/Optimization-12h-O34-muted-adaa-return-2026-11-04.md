# O34: 無出力のADAA helperを空配列で返す

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

音声にも後続の位相変調にも使わない発振器は、位相とADAA履歴だけを更新する。それでも非inlineのADAA helperからは64-byteのOscillatorSampleを返し、呼出し元が捨てる値を書き込んでいた。

private helperをconst N=0／7の配列返却へ変えた。N=0は空配列なので戻り値バッファを持たず、N=7では7値を返して呼出し元が既存のrendered_countを添える。無出力の帯域波形は非inlineのbandlimited helperを通らず、既存のperiodic生成へ直接進む。出力付きbandlimited helperも呼出し側に合わせた形へ整理した。src/oscillator.rsは+17／−17行。公開OscillatorSampleとStateは同じである。

## 命令と精度

無出力ADAA helperの64-byte戻り値書込みが消え、無出力bandlimited helperのシンボルも消えた。一方、Voiceの系列生成は静的2,008→2,104命令、rspオペランド参照93→113へ増えた。PM系列も2,349→2,469命令になった。音を出すADAA helperの命令は728→636へ減ったため、単独helperの改善を全体の速度改善と扱うことはできない。

111テストとClippyが成功。120区間で全DSP Stateの全フィールドが一致し、追加ケースを含む78標準/control音声条件と12急変条件は、f64／f32とも全サンプルの数値が一致した。

## 条件

比較元8c9754d、Intel Core i9-14900K、CPU0固定、Rust 1.99.1、48 kHz・256 frames・4秒分生成。通常23ケースへ、音色調整中に補助発振器をmuteする3設定を加えた。

- muted-periodic-aux: Sawの和音に、無音のSquare／Triangle補助発振器を保持する。
- muted-modulated-square-aux: Sawのベース音に、Osc3のSineから変調を受ける無音Square補助を保持する。
- muted-modulated-sine-aux: Sawの和音に、Osc3のSawから変調を受ける無音Sine補助を保持する。

26ケース×10ブロックで変更前後を無作為順に実行し、各実行10 ms以上burn-in、ブロック間5秒。事前seed703631。対応のある両側t検定と26ケースのHolm補正。±は標準偏差。全測定を保持し、外れた値も除外しない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 12.977 ± 0.083 | 15.962 ± 0.181 | 2.985 ± 0.213 | +23.00% | 44.235 (9) | 1.849e-10 |
| saw-bass | 35.388 ± 0.205 | 35.447 ± 0.216 | 0.059 ± 0.183 | +0.17% | 1.021 (9) | 1 |
| triangle-pluck | 55.833 ± 0.164 | 56.955 ± 0.579 | 1.122 ± 0.565 | +2.01% | 6.279 (9) | 0.001879 |
| square-lead | 33.567 ± 0.080 | 34.429 ± 0.255 | 0.862 ± 0.252 | +2.57% | 10.815 (9) | 3.157e-05 |
| saw-chords | 187.913 ± 0.896 | 191.498 ± 0.860 | 3.585 ± 1.352 | +1.91% | 8.388 (9) | 0.0002421 |
| slow-pad | 281.441 ± 0.573 | 284.881 ± 0.430 | 3.440 ± 0.824 | +1.22% | 13.207 (9) | 6.781e-06 |
| three-osc-keys | 184.981 ± 0.332 | 196.845 ± 1.080 | 11.865 ± 1.125 | +6.41% | 33.352 (9) | 2.219e-09 |
| phase-mod-bell | 83.394 ± 0.701 | 95.703 ± 0.315 | 12.309 ± 0.860 | +14.76% | 45.268 (9) | 1.566e-10 |
| soft-bass | 43.210 ± 0.150 | 43.425 ± 0.362 | 0.215 ± 0.345 | +0.50% | 1.976 (9) | 0.6368 |
| hard-lead | 35.848 ± 0.080 | 36.491 ± 0.168 | 0.644 ± 0.168 | +1.80% | 12.092 (9) | 1.371e-05 |
| idle-pad | 0.965 ± 0.011 | 0.967 ± 0.005 | 0.002 ± 0.014 | +0.17% | 0.365 (9) | 1 |
| auto-cutoff | 220.315 ± 0.691 | 218.976 ± 0.213 | -1.339 ± 0.737 | -0.61% | -5.748 (9) | 0.003048 |
| auto-resonance | 237.947 ± 0.500 | 242.385 ± 15.034 | 4.438 ± 15.081 | +1.87% | 0.931 (9) | 1 |
| auto-drive | 461.978 ± 1.334 | 459.394 ± 2.310 | -2.584 ± 2.763 | -0.56% | -2.958 (9) | 0.1441 |
| auto-mix | 459.718 ± 1.544 | 458.673 ± 4.148 | -1.045 ± 4.842 | -0.23% | -0.683 (9) | 1 |
| auto-pan | 249.845 ± 0.619 | 248.480 ± 0.726 | -1.365 ± 0.606 | -0.55% | -7.119 (9) | 0.0007871 |
| auto-volume | 235.346 ± 0.548 | 233.809 ± 0.311 | -1.536 ± 0.678 | -0.65% | -7.171 (9) | 0.0007871 |
| auto-width | 241.147 ± 0.947 | 241.564 ± 2.981 | 0.418 ± 3.263 | +0.17% | 0.405 (9) | 1 |
| auto-phase-mod | 150.681 ± 0.598 | 175.667 ± 0.551 | 24.986 ± 0.860 | +16.58% | 91.867 (9) | 2.828e-13 |
| extra-auto-detune | 493.719 ± 4.278 | 498.143 ± 19.319 | 4.424 ± 21.486 | +0.90% | 0.651 (9) | 1 |
| extra-auto-amp-sustain | 361.744 ± 3.116 | 364.070 ± 2.744 | 2.326 ± 4.138 | +0.64% | 1.778 (9) | 0.764 |
| extra-auto-osc-volume | 263.939 ± 0.752 | 267.968 ± 0.846 | 4.029 ± 1.094 | +1.53% | 11.647 (9) | 1.787e-05 |
| extra-auto-osc-tune | 292.805 ± 0.628 | 298.442 ± 0.959 | 5.637 ± 1.157 | +1.93% | 15.409 (9) | 1.875e-06 |
| muted-periodic-aux | 199.251 ± 1.075 | 191.211 ± 0.263 | -8.039 ± 1.173 | -4.03% | -21.678 (9) | 9.805e-08 |
| muted-modulated-square-aux | 38.043 ± 0.420 | 39.035 ± 0.224 | 0.992 ± 0.519 | +2.61% | 6.040 (9) | 0.002313 |
| muted-modulated-sine-aux | 216.110 ± 1.269 | 217.798 ± 0.519 | 1.688 ± 1.103 | +0.78% | 4.842 (9) | 0.009186 |

[[logs/assets/optimization-12h-2026-11-04/O34-muted-adaa-return/muted-return.png|alt=空配列を返すADAAと無出力wrapper回避]]

無変調の無音補助では4.03%短縮した。しかし通常Sineは23.00%、PMは14.76%、Mod自動化は16.58%悪化するなど、13ケースで有意に遅くなった。無音ADAAを狙った2ケースも0.78%／2.61%悪化したため、この構成は採用しない。

SineはADAAを呼ばないため、戻り値ABIだけで悪化を説明することはできない。出力付きhelperのsignature、呼出し元の生成コード、関数配置も同時に変わっており、観測した静的命令・stack参照の増加と実時間の結果を区別する。

[全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O34-muted-adaa-return/muted-return.json) / [差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O34-muted-adaa-return/muted-return.patch) / [ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O34-muted-adaa-return/muted-return-harness.rs) / [helper命令](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O34-muted-adaa-return/muted-return-assembly.json) / [Voice等の命令集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O34-muted-adaa-return/muted-return-code-shape.json) / [全State比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O34-muted-adaa-return/muted-return-state.json) / [78音声条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O34-muted-adaa-return/muted-return-standard/audio.json) / [12急変条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O34-muted-adaa-return/muted-return-stress/audio.json)
