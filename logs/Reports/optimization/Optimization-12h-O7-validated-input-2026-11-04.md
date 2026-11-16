# O7: 検証済み発振器入力の内部入口

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

Voiceは親が範囲検証した定常設定を受け取り、ノート周波数・レートも検証する。それでも3基のOscillatorが同じ範囲検証を毎サンプル繰り返していた。検証後の処理を内部入口へ分離し、Voiceからそこへ直接進む。単体ベンチマーク向けの検証付き入口は共通処理へ合流する。

内部入口は18行追加（`84ba0f1`＋`aff6dcb`）。Voice側は呼出先と入力の根拠を変更する5行追加・1行削除。

## 前提

- Unison・Detune・Mod深度は親のパラメータ受理時に範囲を検証する。
- Note Onは有限の周波数だけを受理し、Tune適用時の積は有限値へ制限する。
- Modは内部で生成した生波形と0〜2周期の深度の積で、i32の受理範囲内に収まる。
- Voiceの入口でレートを検証する。内部入口はunsafe fnとして安全条件を宣言し、呼出し元に根拠を記す。debug_assertでも契約を検証する。

## 速度

比較元は`696e505`（基準`27ecc45`へ消音状態更新APIを追加）。Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。10ブロックで変更前後の実行を無作為化し、各実行10ms以上のburn-in、ブロック間5秒。対応のある両側t検定と19ケースのHolm補正（有意水準0.05）を使った。表の±は標準偏差。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 変化率 | t | Holm p |
|---|---:|---:|---:|---:|---:|
| sine-mono | 37.221 ± 0.347 | 34.998 ± 0.349 | -5.97% | -14.555 | 1.465e-06 |
| saw-bass | 61.986 ± 0.583 | 59.974 ± 0.398 | -3.25% | -9.983 | 2.034e-05 |
| triangle-pluck | 113.946 ± 1.289 | 105.830 ± 0.551 | -7.12% | -19.198 | 1.953e-07 |
| square-lead | 61.481 ± 0.703 | 59.613 ± 0.525 | -3.04% | -10.065 | 2.034e-05 |
| saw-chords | 363.446 ± 2.037 | 345.851 ± 3.515 | -4.84% | -17.219 | 4.401e-07 |
| slow-pad | 465.825 ± 3.765 | 445.461 ± 2.940 | -4.37% | -20.998 | 1.004e-07 |
| three-osc-keys | 305.591 ± 1.935 | 289.549 ± 1.135 | -5.25% | -23.887 | 3.583e-08 |
| phase-mod-bell | 175.173 ± 1.285 | 167.650 ± 0.903 | -4.29% | -16.020 | 7.635e-07 |
| soft-bass | 86.662 ± 0.753 | 84.708 ± 0.308 | -2.26% | -9.363 | 2.469e-05 |
| hard-lead | 72.498 ± 0.691 | 70.047 ± 0.613 | -3.38% | -13.015 | 3.075e-06 |
| idle-pad | 139.744 ± 2.024 | 121.156 ± 1.183 | -13.30% | -21.970 | 7.125e-08 |
| auto-cutoff | 378.712 ± 4.642 | 357.805 ± 2.345 | -5.52% | -13.673 | 2.264e-06 |
| auto-resonance | 419.413 ± 2.795 | 397.254 ± 3.355 | -5.28% | -20.102 | 1.389e-07 |
| auto-drive | 605.137 ± 3.689 | 585.000 ± 4.525 | -3.33% | -12.420 | 4.02e-06 |
| auto-mix | 606.001 ± 5.156 | 601.241 ± 56.854 | -0.79% | -0.258 | 0.8023 |
| auto-pan | 410.242 ± 4.090 | 390.009 ± 3.712 | -4.93% | -9.349 | 2.469e-05 |
| auto-volume | 393.513 ± 4.418 | 369.358 ± 2.030 | -6.14% | -18.739 | 2.256e-07 |
| auto-width | 402.986 ± 2.278 | 385.670 ± 3.784 | -4.30% | -15.241 | 1.08e-06 |
| auto-phase-mod | 206.228 ± 1.635 | 198.146 ± 1.927 | -3.92% | -9.086 | 2.469e-05 |

[[logs/assets/optimization-12h-2026-11-04/O7-validated-input/validated.png|alt=標準19ケースの速度差]]

19ケース中18ケースで有意な短縮を検出した。発音中の短縮幅は約2.3〜7.1%、idle-padは13.3%。

## 精度と結論

全100テストが成功した。標準測定の全ケースで音声指紋・ピーク・RMSが一致し、4 stressケース×3レート×6秒でも全サンプルの数値が一致した。

[[logs/assets/optimization-12h-2026-11-04/O7-validated-input/validated-stress/absolute-error.png|alt=stressの最大絶対サンプル誤差]]

採用候補。数式を変えず、呼出し元が既に保証した条件の重複検証を取り除ける。

[全統計量・実行順序](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O7-validated-input/validated.json)・[stress精度測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O7-validated-input/validated-stress/audio.json)・[内部入口差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O7-validated-input/validated-api.patch)・[Voice接続差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O7-validated-input/validated-voice.patch)
