# C3: 第3統合候補

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題

独立した改善が組合せでも有効か、固定した最初の実装27ecc45から比較する。C2へ、極小Decayの境界処理修正、VST3キューの一度だけの列挙、Resonance単独変更の換算省略、Polyphony範囲への設定配送を加えた70acdf8が対象。

## 条件

標準19ケースにDetune・Amp Sustain・Osc2 Volume・Osc2 Tuneの連続操作4ケースを加えた23ケース。48 kHz、256サンプル、4秒分生成、20ブロック。各実行は演奏を最低1周かつ10 ms以上burn-inし、ブロック間5秒。seed=120430で各ブロックのケース・実装順を無作為化した。対応のある両側t検定、23ケースを1族とするHolm補正、α=0.05。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。

## 結果

全23ケースで有意に短縮した。固定発音は6.72〜31.39%、オートメーションは8.18〜21.46%短縮した。未発音のidle-padは98.13%短縮した。発音中の半減には届いておらず、発振器の系列処理とADAA・Filter内部の算術を次の改善対象とする。

[[logs/assets/optimization-12h-2026-11-04/C3-combined/performance.png|alt=基準からの処理時間比と対応差]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 37.288 ± 0.855 | 25.584 ± 0.245 | -11.705 ± 0.907 | -12.129 … -11.280 | -57.69 (19) | 8.347e-23 | 5.843e-22 | False |
| saw-bass | 20 | 61.933 ± 0.383 | 50.615 ± 0.262 | -11.318 ± 0.447 | -11.528 … -11.109 | -113.2 (19) | 2.387e-28 | 4.058e-27 | False |
| triangle-pluck | 20 | 115.242 ± 1.690 | 87.938 ± 0.278 | -27.303 ± 1.685 | -28.092 … -26.514 | -72.44 (19) | 1.124e-24 | 1.124e-23 | False |
| square-lead | 20 | 61.271 ± 0.320 | 50.441 ± 0.279 | -10.830 ± 0.445 | -11.038 … -10.622 | -108.9 (19) | 4.936e-28 | 7.898e-27 | False |
| saw-chords | 20 | 364.477 ± 1.477 | 297.382 ± 1.589 | -67.096 ± 2.460 | -68.247 … -65.944 | -122 (19) | 5.786e-29 | 1.042e-27 | False |
| slow-pad | 20 | 466.736 ± 3.766 | 397.057 ± 0.715 | -69.679 ± 3.806 | -71.460 … -67.898 | -81.88 (19) | 1.106e-25 | 1.217e-24 | False |
| three-osc-keys | 20 | 304.963 ± 1.462 | 264.202 ± 2.079 | -40.761 ± 2.655 | -42.004 … -39.518 | -68.66 (19) | 3.107e-24 | 2.486e-23 | False |
| phase-mod-bell | 20 | 175.598 ± 1.275 | 159.790 ± 1.175 | -15.808 ± 1.659 | -16.584 … -15.031 | -42.62 (19) | 2.516e-20 | 1.007e-19 | False |
| soft-bass | 20 | 86.582 ± 0.560 | 80.763 ± 0.458 | -5.819 ± 0.739 | -6.165 … -5.473 | -35.22 (19) | 9.038e-19 | 1.808e-18 | False |
| hard-lead | 20 | 72.149 ± 0.422 | 64.952 ± 0.436 | -7.197 ± 0.349 | -7.361 … -7.034 | -92.23 (19) | 1.158e-26 | 1.506e-25 | False |
| idle-pad | 20 | 138.771 ± 1.057 | 2.590 ± 0.083 | -136.181 ± 1.032 | -136.664 … -135.698 | -590.3 (19) | 5.676e-42 | 1.305e-40 | True |
| auto-cutoff | 20 | 379.592 ± 2.294 | 309.575 ± 1.895 | -70.017 ± 3.249 | -71.537 … -68.497 | -96.39 (19) | 5.016e-27 | 7.023e-26 | False |
| auto-resonance | 20 | 420.714 ± 1.999 | 330.442 ± 1.599 | -90.272 ± 2.329 | -91.362 … -89.182 | -173.3 (19) | 7.326e-32 | 1.612e-30 | False |
| auto-drive | 20 | 605.057 ± 0.924 | 555.538 ± 4.705 | -49.519 ± 4.730 | -51.732 … -47.305 | -46.82 (19) | 4.29e-21 | 2.574e-20 | False |
| auto-mix | 20 | 605.666 ± 2.816 | 555.431 ± 3.614 | -50.235 ± 5.031 | -52.590 … -47.881 | -44.65 (19) | 1.049e-20 | 5.246e-20 | False |
| auto-pan | 20 | 413.930 ± 15.100 | 338.001 ± 1.744 | -75.929 ± 15.186 | -83.037 … -68.822 | -22.36 (19) | 4.153e-15 | 4.153e-15 | False |
| auto-volume | 20 | 390.429 ± 1.282 | 323.720 ± 0.864 | -66.709 ± 1.740 | -67.523 … -65.895 | -171.5 (19) | 8.953e-32 | 1.88e-30 | False |
| auto-width | 20 | 404.532 ± 1.788 | 332.700 ± 3.008 | -71.832 ± 3.733 | -73.579 … -70.085 | -86.05 (19) | 4.312e-26 | 5.174e-25 | False |
| auto-phase-mod | 20 | 207.708 ± 2.388 | 184.304 ± 1.739 | -23.403 ± 2.741 | -24.686 … -22.121 | -38.19 (19) | 1.986e-19 | 5.957e-19 | False |
| extra-auto-detune | 20 | 713.749 ± 6.765 | 607.561 ± 2.848 | -106.188 ± 6.667 | -109.309 … -103.068 | -71.23 (19) | 1.546e-24 | 1.392e-23 | False |
| extra-auto-amp-sustain | 20 | 508.063 ± 4.139 | 410.093 ± 2.372 | -97.970 ± 4.494 | -100.073 … -95.867 | -97.49 (19) | 4.047e-27 | 6.071e-26 | True |
| extra-auto-osc-volume | 20 | 443.596 ± 3.047 | 351.824 ± 1.832 | -91.772 ± 2.754 | -93.061 … -90.483 | -149 (19) | 1.29e-30 | 2.45e-29 | False |
| extra-auto-osc-tune | 20 | 459.352 ± 1.793 | 367.070 ± 1.427 | -92.282 ± 2.517 | -93.460 … -91.104 | -164 (19) | 2.096e-31 | 4.191e-30 | False |

## 波形と検証

69標準・追加条件の最大絶対誤差は3.24696×10⁻¹⁰。Polyphonyの増減・Noise・急変を含む12条件の最大絶対誤差は6.45904×10⁻⁸。いずれも44.1/48/96 kHzで比較し、時間・位相・振幅の位置合わせを行わない。104テスト、clippy、fmtに成功した。

[[logs/assets/optimization-12h-2026-11-04/C3-combined/audio/absolute-error.png|alt=audioの最大絶対誤差]]

[[logs/assets/optimization-12h-2026-11-04/C3-combined/stress/absolute-error.png|alt=stressの最大絶対誤差]]

## 再現資料

- [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C3-combined/candidate.patch)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C3-combined/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C3-combined/statistics.md.txt)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C3-combined/audio/audio.json)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/C3-combined/stress/audio.json)
