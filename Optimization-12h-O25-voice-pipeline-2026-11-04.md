# O25: 位相変調の一方向の依存関係に沿った区間処理

## 課題と方法

1サンプルごとにEnvelope・Osc3・Osc2・Osc1・Filterを往復すると、複数の発振器の状態へ交互にアクセスする。32サンプル区間の最初を通常経路で準備し、残り31サンプルでは両Envelopeの値を用意してからOsc3→Osc2→Osc1→Amp/Filterを区間ごとに処理した。

Mod用の32要素配列を上書きして使い、音声は同じ3→2→1順で加算する。各発振器・Voiceの履歴は独立し、固定長のstack配列だけを追加する。生波形の生成と音量/定位処理も分離したままにする。通常1サンプル経路を変えず、O22の呼出し境界版を比較元とした。

[[assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline-flow.png|alt=処理順]]

## 性能

Intel Core i9-14900K、CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256 samples、4秒分生成。20ブロックで変更前後を無作為順に実行し、各実行10 ms以上burn-in、ブロック間5秒。対応のある両側t検定と全19ケースのHolm補正、有意水準0.05。±は標準偏差。外れ値を除去しない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 15.829 ± 0.239 | 15.671 ± 0.078 | -0.159 ± 0.259 | -1.00% | -2.743 (19) | 0.09044 |
| saw-bass | 32.550 ± 0.069 | 33.573 ± 0.287 | 1.023 ± 0.282 | +3.14% | 16.206 (19) | 2.102e-11 |
| triangle-pluck | 60.660 ± 0.585 | 69.491 ± 0.377 | 8.830 ± 0.535 | +14.56% | 73.752 (19) | 1.442e-23 |
| square-lead | 33.640 ± 0.231 | 30.670 ± 0.294 | -2.970 ± 0.260 | -8.83% | -51.020 (19) | 1.445e-20 |
| saw-chords | 200.885 ± 0.485 | 201.006 ± 2.752 | 0.121 ± 2.780 | +0.06% | 0.194 (19) | 0.8482 |
| slow-pad | 288.230 ± 2.632 | 287.270 ± 0.507 | -0.960 ± 2.478 | -0.33% | -1.732 (19) | 0.3978 |
| three-osc-keys | 199.413 ± 1.314 | 203.455 ± 2.465 | 4.042 ± 2.605 | +2.03% | 6.938 (19) | 1.558e-05 |
| phase-mod-bell | 131.916 ± 1.828 | 99.925 ± 0.438 | -31.991 ± 1.913 | -24.25% | -74.771 (19) | 1.174e-23 |
| soft-bass | 42.370 ± 0.427 | 43.206 ± 0.211 | 0.836 ± 0.375 | +1.97% | 9.958 (19) | 7.887e-08 |
| hard-lead | 39.427 ± 0.214 | 36.473 ± 0.341 | -2.954 ± 0.305 | -7.49% | -43.389 (19) | 2.881e-19 |
| idle-pad | 0.964 ± 0.005 | 0.966 ± 0.006 | 0.003 ± 0.009 | +0.28% | 1.294 (19) | 0.5637 |
| auto-cutoff | 278.038 ± 0.573 | 279.356 ± 0.663 | 1.319 ± 0.927 | +0.47% | 6.361 (19) | 4.625e-05 |
| auto-resonance | 301.055 ± 0.650 | 301.443 ± 0.539 | 0.388 ± 0.776 | +0.13% | 2.234 (19) | 0.2261 |
| auto-drive | 518.743 ± 1.243 | 521.230 ± 2.719 | 2.487 ± 3.293 | +0.48% | 3.378 (19) | 0.0284 |
| auto-mix | 518.253 ± 0.664 | 520.277 ± 1.357 | 2.024 ± 1.683 | +0.39% | 5.378 (19) | 0.0003444 |
| auto-pan | 306.305 ± 2.308 | 307.100 ± 1.713 | 0.795 ± 2.603 | +0.26% | 1.366 (19) | 0.5637 |
| auto-volume | 293.254 ± 0.602 | 294.641 ± 3.076 | 1.387 ± 2.889 | +0.47% | 2.147 (19) | 0.2261 |
| auto-width | 299.522 ± 1.735 | 301.985 ± 3.416 | 2.463 ± 3.630 | +0.82% | 3.034 (19) | 0.05467 |
| auto-phase-mod | 175.133 ± 0.634 | 177.486 ± 1.058 | 2.353 ± 1.330 | +1.34% | 7.910 (19) | 2.577e-06 |

[[assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline.png|alt=区間パイプラインの速度]]

PMは24.25%、Squareは8.83%、Hardは7.49%短縮した。一方、Triangleは14.56%遅くなるなど全音色への一律適用は適さなかった。位相変調が有効な区間だけへ限定する構成を次の候補とする。

標準57条件、可変長・Random・Noise・再発音・Clipper切替を含む9条件の出力はf64/f32とも完全一致した。107テストとClippyも成功した。さらに系列入口の無効レートでは無音・状態保持とする境界検証を加えた。

[全ブロックと統計量](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline.json) / [測定ソース差分](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline.patch) / [入口検証を含む差分](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline-safe.patch) / [標準音声比較](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline-standard/audio.json) / [9境界条件](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline-stress/audio.json)
