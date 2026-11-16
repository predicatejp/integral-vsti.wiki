# O35: 無出力の帯域波形helperだけを省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

音声にも後続の位相変調にも使わない帯域波形は、位相とADAA履歴を進めるだけでよい。それでも通常波形用の非inline helperを毎サンプル呼んでいた。[O34](Optimization-12h-O34-muted-adaa-return-2026-11-04)から変更を分離し、この呼出しだけを省く対照実験を行った。

Waveformの分岐を2行へ分け、OUTPUT=falseの帯域波形を既存のgenerate_periodic_sampleへ直接渡す。ADAA helperを含む全helperのsignatureと戻り値は維持する。変更はsrc/oscillator.rsの+2／−1行である。

## 命令と精度

無出力bandlimited helperのシンボルが消えた。ADAAの無出力／出力ありは209／728命令、出力ありbandlimitedは299命令で、変更前と同じだった。一方、Voiceのscalarは2,081→2,075命令、系列生成は2,008→2,093命令、PM系列は2,349→2,407命令となった。関数呼出しを1つ省く変更も、inline後の呼出し側の生成コードへ影響する。

111テストとClippyが成功。120区間で全DSP Stateの全フィールドが一致し、78音声条件と12急変条件はf64／f32とも数値として全サンプル一致した。

## 条件と結果

比較元8c9754d、Intel Core i9-14900K、CPU0固定、Rust 1.99.1、48 kHz・256 frames・4秒分生成。通常23ケースとO34の無音補助発振器3ケースを、変更前後で26ケース×10ブロック実行した。各ブロック内の順序は無作為、各実行10 ms以上burn-in、ブロック間5秒、事前seed703643。対応のある両側t検定と26ケースのHolm補正を用いる。±は標準偏差。外れ値を含む全測定を保持した。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 12.988 ± 0.063 | 13.224 ± 0.078 | 0.236 ± 0.085 | +1.82% | 8.825 (9) | 0.0002405 |
| saw-bass | 35.282 ± 0.091 | 35.516 ± 0.138 | 0.235 ± 0.184 | +0.67% | 4.039 (9) | 0.06161 |
| triangle-pluck | 55.858 ± 0.288 | 56.138 ± 0.238 | 0.280 ± 0.436 | +0.50% | 2.035 (9) | 0.9512 |
| square-lead | 33.623 ± 0.133 | 33.786 ± 0.183 | 0.163 ± 0.248 | +0.48% | 2.074 (9) | 0.9512 |
| saw-chords | 188.097 ± 0.707 | 189.466 ± 1.174 | 1.369 ± 1.256 | +0.73% | 3.446 (9) | 0.139 |
| slow-pad | 282.732 ± 2.370 | 284.282 ± 1.198 | 1.550 ± 2.652 | +0.55% | 1.848 (9) | 1 |
| three-osc-keys | 185.016 ± 0.507 | 186.644 ± 0.797 | 1.628 ± 1.087 | +0.88% | 4.738 (9) | 0.02443 |
| phase-mod-bell | 83.147 ± 0.451 | 84.150 ± 0.600 | 1.003 ± 0.805 | +1.21% | 3.937 (9) | 0.06843 |
| soft-bass | 43.311 ± 0.291 | 43.484 ± 0.242 | 0.173 ± 0.181 | +0.40% | 3.012 (9) | 0.2642 |
| hard-lead | 35.839 ± 0.142 | 35.961 ± 0.132 | 0.122 ± 0.215 | +0.34% | 1.801 (9) | 1 |
| idle-pad | 0.963 ± 0.002 | 0.969 ± 0.013 | 0.007 ± 0.015 | +0.68% | 1.426 (9) | 1 |
| auto-cutoff | 220.175 ± 0.482 | 220.361 ± 0.772 | 0.186 ± 1.054 | +0.08% | 0.557 (9) | 1 |
| auto-resonance | 238.640 ± 1.081 | 239.003 ± 1.179 | 0.363 ± 0.911 | +0.15% | 1.260 (9) | 1 |
| auto-drive | 462.359 ± 5.055 | 460.201 ± 0.612 | -2.158 ± 4.738 | -0.47% | -1.440 (9) | 1 |
| auto-mix | 460.201 ± 2.110 | 460.672 ± 5.684 | 0.471 ± 6.576 | +0.10% | 0.227 (9) | 1 |
| auto-pan | 249.812 ± 1.165 | 249.781 ± 1.445 | -0.031 ± 1.077 | -0.01% | -0.090 (9) | 1 |
| auto-volume | 235.387 ± 0.685 | 235.305 ± 0.637 | -0.081 ± 0.998 | -0.03% | -0.257 (9) | 1 |
| auto-width | 242.888 ± 2.417 | 241.266 ± 0.597 | -1.622 ± 2.285 | -0.67% | -2.245 (9) | 0.7785 |
| auto-phase-mod | 150.631 ± 0.383 | 152.616 ± 1.522 | 1.985 ± 1.521 | +1.32% | 4.126 (9) | 0.05666 |
| extra-auto-detune | 494.310 ± 3.876 | 495.099 ± 4.014 | 0.789 ± 4.847 | +0.16% | 0.515 (9) | 1 |
| extra-auto-amp-sustain | 363.435 ± 3.386 | 360.270 ± 2.259 | -3.165 ± 4.392 | -0.87% | -2.279 (9) | 0.7785 |
| extra-auto-osc-volume | 264.119 ± 1.857 | 264.815 ± 1.032 | 0.696 ± 2.275 | +0.26% | 0.967 (9) | 1 |
| extra-auto-osc-tune | 292.092 ± 0.426 | 293.485 ± 1.230 | 1.393 ± 1.526 | +0.48% | 2.887 (9) | 0.3054 |
| muted-periodic-aux | 199.162 ± 0.955 | 189.133 ± 0.458 | -10.029 ± 0.993 | -5.04% | -31.930 (9) | 3.702e-09 |
| muted-modulated-square-aux | 37.956 ± 0.326 | 37.903 ± 0.059 | -0.053 ± 0.307 | -0.14% | -0.546 (9) | 1 |
| muted-modulated-sine-aux | 215.880 ± 0.441 | 217.022 ± 0.698 | 1.142 ± 0.396 | +0.53% | 9.114 (9) | 0.0001925 |

[[logs/assets/optimization-12h-2026-11-04/O35-muted-band-direct/muted-band-direct.png|alt=無出力の帯域波形helperを省く比較]]

対象のmuted-periodic-auxは5.04%短縮した。しかしSineは1.82%、3発振器のkeysは0.88%、変調を受ける無音Sine補助を持つ条件は0.53%有意に悪化した。残る22ケースは差を検出しなかった。通常の設定でも悪化が残るため、この変更は採用しない。

O34で同時に変更したADAAの戻り値を維持すると大きな悪化は減ったが、単一要因だけが実行時間を決めるという結果ではない。helperの命令削減と、音源全体の実測結果を分けて評価する。

[全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O35-muted-band-direct/muted-band-direct.json) / [差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O35-muted-band-direct/muted-band-direct.patch) / [ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O35-muted-band-direct/muted-return-harness.rs) / [命令集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O35-muted-band-direct/muted-band-direct-assembly.json) / [変更前命令](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O35-muted-band-direct/muted-band-direct-before.asm) / [変更後命令](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O35-muted-band-direct/muted-band-direct-after.asm) / [全State比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O35-muted-band-direct/muted-band-direct-state.json) / [78音声条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O35-muted-band-direct/muted-band-direct-standard/audio.json) / [12急変条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O35-muted-band-direct/muted-band-direct-stress/audio.json)
