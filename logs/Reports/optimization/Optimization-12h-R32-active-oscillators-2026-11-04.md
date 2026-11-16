# R32-active-oscillators: 音量Envelope停止後の発振器呼出しを省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

音量Envelopeが停止したVoiceは発振器の位相を進めないが、従来は3つの発振器を呼び出してそれぞれ停止状態を確認していた。Voiceで一度確認し、発振器ループ全体を省く。フィルタの残響処理と両Envelopeの更新は継続する。

## 条件

統合候補b82bbb1との23ケース、10ブロック比較。

23ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120441で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

18ケースで1.23〜14.59%有意に短縮し、有意な悪化は検出しなかった。12急変条件はf64/f32とも完全一致した。追加Stateはなく、次のNote Onで既存の世代管理が発振器履歴を更新する。b0c9eeaへ統合し、ノート通知整理との組合せでも12急変条件の出力完全一致を確認した。

[[logs/assets/optimization-12h-2026-11-04/R32-active-oscillators/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 22.289 ± 0.234 | 21.628 ± 0.157 | -0.661 ± 0.180 | -0.790 … -0.533 | -11.61 (9) | 1.023e-06 | 8.187e-06 | True |
| saw-bass | 10 | 44.187 ± 0.442 | 43.953 ± 0.633 | -0.234 ± 0.624 | -0.681 … 0.212 | -1.186 (9) | 0.266 | 0.5676 | True |
| triangle-pluck | 10 | 77.090 ± 0.400 | 65.846 ± 0.515 | -11.244 ± 0.251 | -11.423 … -11.064 | -141.8 (9) | 2.189e-16 | 5.035e-15 | True |
| square-lead | 10 | 45.480 ± 0.557 | 44.920 ± 0.503 | -0.561 ± 0.329 | -0.796 … -0.325 | -5.393 (9) | 0.0004371 | 0.002623 | True |
| saw-chords | 10 | 255.492 ± 1.912 | 237.685 ± 1.794 | -17.807 ± 1.019 | -18.536 … -17.078 | -55.26 (9) | 1.047e-12 | 2.303e-11 | True |
| slow-pad | 10 | 355.462 ± 3.502 | 339.094 ± 3.227 | -16.369 ± 2.604 | -18.232 … -14.505 | -19.87 (9) | 9.599e-09 | 1.344e-07 | True |
| three-osc-keys | 10 | 241.530 ± 2.705 | 219.398 ± 2.150 | -22.132 ± 3.147 | -24.383 … -19.881 | -22.24 (9) | 3.554e-09 | 5.332e-08 | True |
| phase-mod-bell | 10 | 150.462 ± 1.585 | 138.320 ± 1.416 | -12.142 ± 1.290 | -13.065 … -11.219 | -29.76 (9) | 2.669e-10 | 4.804e-09 | True |
| soft-bass | 10 | 70.797 ± 2.076 | 69.683 ± 0.743 | -1.113 ± 2.170 | -2.666 … 0.439 | -1.622 (9) | 0.1392 | 0.5676 | True |
| hard-lead | 10 | 57.697 ± 0.453 | 57.729 ± 0.624 | 0.033 ± 0.416 | -0.264 … 0.330 | 0.2508 (9) | 0.8076 | 0.8076 | True |
| idle-pad | 10 | 2.604 ± 0.125 | 2.514 ± 0.129 | -0.090 ± 0.162 | -0.206 … 0.026 | -1.753 (9) | 0.1135 | 0.5676 | True |
| auto-cutoff | 10 | 272.065 ± 3.935 | 251.412 ± 2.042 | -20.653 ± 4.294 | -23.725 … -17.581 | -15.21 (9) | 1e-07 | 1.1e-06 | True |
| auto-resonance | 10 | 293.436 ± 2.584 | 269.095 ± 2.119 | -24.341 ± 1.576 | -25.469 … -23.214 | -48.83 (9) | 3.178e-12 | 6.673e-11 | True |
| auto-drive | 10 | 514.895 ± 5.330 | 496.247 ± 6.710 | -18.648 ± 6.477 | -23.281 … -14.015 | -9.105 (9) | 7.764e-06 | 5.435e-05 | True |
| auto-mix | 10 | 514.193 ± 3.894 | 495.350 ± 4.156 | -18.843 ± 3.593 | -21.414 … -16.273 | -16.58 (9) | 4.703e-08 | 5.643e-07 | True |
| auto-pan | 10 | 297.975 ± 2.754 | 280.098 ± 4.577 | -17.877 ± 3.770 | -20.574 … -15.180 | -15 (9) | 1.13e-07 | 1.13e-06 | True |
| auto-volume | 10 | 284.860 ± 2.150 | 267.012 ± 2.523 | -17.848 ± 1.730 | -19.086 … -16.611 | -32.62 (9) | 1.175e-10 | 2.233e-09 | True |
| auto-width | 10 | 291.879 ± 2.451 | 272.041 ± 2.442 | -19.839 ± 1.635 | -21.008 … -18.670 | -38.38 (9) | 2.747e-11 | 5.495e-10 | True |
| auto-phase-mod | 10 | 174.364 ± 1.316 | 162.937 ± 1.951 | -11.427 ± 1.559 | -12.542 … -10.312 | -23.18 (9) | 2.462e-09 | 3.94e-08 | True |
| extra-auto-detune | 10 | 575.311 ± 5.396 | 554.457 ± 3.738 | -20.854 ± 3.913 | -23.654 … -18.055 | -16.85 (9) | 4.085e-08 | 5.311e-07 | True |
| extra-auto-amp-sustain | 10 | 427.239 ± 4.862 | 413.494 ± 24.270 | -13.745 ± 25.298 | -31.842 … 4.352 | -1.718 (9) | 0.1199 | 0.5676 | True |
| extra-auto-osc-volume | 10 | 320.611 ± 2.841 | 300.027 ± 2.568 | -20.584 ± 2.274 | -22.210 … -18.957 | -28.63 (9) | 3.77e-10 | 6.408e-09 | True |
| extra-auto-osc-tune | 10 | 332.627 ± 4.679 | 311.118 ± 3.523 | -21.509 ± 5.059 | -25.128 … -17.890 | -13.44 (9) | 2.909e-07 | 2.618e-06 | True |

## 波形比較

stress: 12条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R32-active-oscillators/stress/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R32-active-oscillators/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R32-active-oscillators/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R32-active-oscillators/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R32-active-oscillators/after.patch)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R32-active-oscillators/stress/audio.json)
