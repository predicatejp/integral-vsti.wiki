# O25: 位相変調の一方向の依存関係に沿った区間処理

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と方法

1サンプルごとにEnvelope・Osc3・Osc2・Osc1・Filterを往復すると、複数の発振器の状態へ交互にアクセスする。32サンプル区間の最初を通常経路で準備し、残り31サンプルでは両Envelopeの値を用意してからOsc3→Osc2→Osc1→Amp/Filterを区間ごとに処理した。

Mod用の32要素配列を上書きして使い、音声は同じ3→2→1順で加算する。各発振器・Voiceの履歴は独立し、固定長のstack配列だけを追加する。生波形の生成と音量/定位処理も分離したままにする。通常1サンプル経路を変えず、O22の呼出し境界版を比較元とした。

[[logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline-flow.png|alt=処理順]]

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

[[logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline.png|alt=区間パイプラインの速度]]

PMは24.25%、Squareは8.83%、Hardは7.49%短縮した。一方、Triangleは14.56%遅くなるなど全音色への一律適用は適さなかった。位相変調が有効な区間だけへ限定する構成を次の候補とする。

標準57条件、可変長・Random・Noise・再発音・Clipper切替を含む9条件の出力はf64/f32とも数値として全サンプル一致した。107テストとClippyも成功した。さらに系列入口の無効レートでは無音・状態保持とする境界検証を加えた。

[全ブロックと統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline.json) / [測定ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline.patch) / [入口検証を含む差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline-safe.patch) / [標準音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline-standard/audio.json) / [9境界条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-pipeline-stress/audio.json)

## 位相変調がある区間だけへの限定

非変調時にはO22の準備済み生成を続け、Modが有効な区間のみ上記の処理順に切り替えた。さらに定常区間の発音中サンプルは先頭に連続するため、有効な長さだけOscillatorを進める。最初のサンプル以外で発音が再開することはなく、release完了後はFilterとEnvelopeだけを継続する。32個のbool配列も不要になる。

比較元は28c681c（O22採用版）。同じ条件の20ブロックで測定した。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 15.872 ± 0.326 | 15.284 ± 0.236 | -0.588 ± 0.387 | -3.70% | -6.784 (19) | 3.183e-05 |
| saw-bass | 32.793 ± 0.484 | 32.943 ± 0.505 | 0.150 ± 0.493 | +0.46% | 1.362 (19) | 1 |
| triangle-pluck | 60.845 ± 0.793 | 60.522 ± 0.785 | -0.324 ± 1.075 | -0.53% | -1.346 (19) | 1 |
| square-lead | 34.139 ± 1.747 | 33.860 ± 0.520 | -0.278 ± 1.825 | -0.81% | -0.682 (19) | 1 |
| saw-chords | 201.911 ± 1.725 | 202.736 ± 1.564 | 0.825 ± 0.695 | +0.41% | 5.306 (19) | 0.0006849 |
| slow-pad | 288.110 ± 1.897 | 289.294 ± 1.983 | 1.184 ± 1.228 | +0.41% | 4.313 (19) | 0.00562 |
| three-osc-keys | 200.098 ± 1.770 | 197.901 ± 1.360 | -2.197 ± 2.061 | -1.10% | -4.768 (19) | 0.002139 |
| phase-mod-bell | 133.182 ± 4.146 | 92.781 ± 0.717 | -40.401 ± 4.278 | -30.34% | -42.235 (19) | 5.68e-19 |
| soft-bass | 42.523 ± 0.515 | 42.491 ± 0.480 | -0.032 ± 0.336 | -0.08% | -0.426 (19) | 1 |
| hard-lead | 39.616 ± 0.386 | 39.589 ± 0.394 | -0.027 ± 0.348 | -0.07% | -0.349 (19) | 1 |
| idle-pad | 0.969 ± 0.010 | 0.971 ± 0.011 | 0.001 ± 0.015 | +0.14% | 0.415 (19) | 1 |
| auto-cutoff | 280.834 ± 4.014 | 279.238 ± 1.354 | -1.596 ± 4.141 | -0.57% | -1.724 (19) | 1 |
| auto-resonance | 303.245 ± 2.699 | 303.133 ± 2.787 | -0.112 ± 2.316 | -0.04% | -0.216 (19) | 1 |
| auto-drive | 519.313 ± 1.982 | 519.873 ± 1.242 | 0.560 ± 1.531 | +0.11% | 1.636 (19) | 1 |
| auto-mix | 520.180 ± 3.198 | 520.296 ± 2.781 | 0.115 ± 3.418 | +0.02% | 0.151 (19) | 1 |
| auto-pan | 306.221 ± 1.718 | 307.727 ± 2.411 | 1.505 ± 2.213 | +0.49% | 3.042 (19) | 0.09385 |
| auto-volume | 294.301 ± 2.092 | 295.503 ± 2.633 | 1.202 ± 2.708 | +0.41% | 1.985 (19) | 0.8028 |
| auto-width | 300.990 ± 3.922 | 301.477 ± 1.662 | 0.487 ± 4.042 | +0.16% | 0.539 (19) | 1 |
| auto-phase-mod | 176.897 ± 3.657 | 176.526 ± 1.536 | -0.371 ± 3.848 | -0.21% | -0.431 (19) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline.png|alt=Mod限定パイプライン]]

PMは30.34%短縮し、Sineは3.70%、3発振器keysは1.10%短縮した。コードとpadはそれぞれ0.41%有意に悪化した。本表の8種類の自動化では有意差が検出されなかった。非変調時に追加された入口の判定とコード配置の影響を分け、統合版で判断する。

57標準条件と9可変長条件はf64/f32とも数値として全サンプル一致した。統合途中のcbdd7d2へ移植しても、同じ66条件で全サンプルの数値が一致した。移植版は110テストとClippyが成功し、Windows MSVC向けDSPオブジェクトも生成できた。追加の固定長配列を持つ関数のstack領域は1,432 bytesである。

[20ブロック全結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline.json) / [測定差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline.patch) / [cbdd7d2への移植差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-cbdd.patch) / [移植後57標準条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-cbdd-standard/audio.json) / [移植後9境界条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-cbdd-stress/audio.json) / [Windows命令列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-windows.asm)

## 命令数と模擬cacheの確認

20ブロックの実測に使った同じバイナリを、CPU4でCallgrindへ渡した。48 kHz、256 samples、2秒の準備音声と4秒の測定音声を含む全実行の計数である。各条件の計数は1回であり、実CPUの速度・ハードウェアの分岐予測失敗回数とは区別する。

[[logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-profile.png|alt=命令と模擬cacheの変化]]

PMの動的命令数は10.83%、書込みは15.37%、条件分岐数は10.67%減少した。模擬分岐予測の失敗は63.47%減ったが、模擬L1D読出しmissは1.00%増えた。従ってL1D missの削減という説明はこの模擬結果には当てはまらない。

chordsの命令数は0.0446%、条件分岐数は0.1403%増え、模擬L1D読出しmissは0.0787%減った。これだけで実CPU時間の0.408%増加の原因を断定できない。

[全計数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/mod-pipeline-profiles/summary.json)

## 絶対時刻エンベロープ統合版での比較

エンベロープを絶対時刻から評価する0f73c89へ移植し、標準19ケースにDetune・Amp Sustain・Osc Volume・Osc Tuneの連続変化4ケースを加え、23ケース×20ブロックで再評価した。burn-in・cooldown・検定方法は上記と同じで、Holm補正は全23ケースへ適用した。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 16.498 ± 0.229 | 16.749 ± 0.263 | 0.251 ± 0.316 | +1.52% | 3.557 (19) | 0.03579 |
| saw-bass | 35.649 ± 0.610 | 35.775 ± 0.595 | 0.126 ± 0.487 | +0.35% | 1.158 (19) | 1 |
| triangle-pluck | 56.660 ± 0.900 | 57.907 ± 3.906 | 1.247 ± 4.082 | +2.20% | 1.366 (19) | 1 |
| square-lead | 34.133 ± 0.577 | 34.679 ± 2.212 | 0.546 ± 1.908 | +1.60% | 1.280 (19) | 1 |
| saw-chords | 189.449 ± 1.966 | 189.577 ± 1.796 | 0.129 ± 0.973 | +0.07% | 0.591 (19) | 1 |
| slow-pad | 284.075 ± 2.682 | 284.532 ± 2.643 | 0.457 ± 1.406 | +0.16% | 1.452 (19) | 1 |
| three-osc-keys | 186.671 ± 1.878 | 186.986 ± 2.133 | 0.315 ± 2.259 | +0.17% | 0.624 (19) | 1 |
| phase-mod-bell | 113.891 ± 1.326 | 91.668 ± 1.120 | -22.222 ± 0.825 | -19.51% | -120.443 (19) | 1.686e-27 |
| soft-bass | 45.077 ± 0.622 | 45.447 ± 0.813 | 0.370 ± 0.655 | +0.82% | 2.524 (19) | 0.3305 |
| hard-lead | 39.882 ± 0.687 | 39.896 ± 0.610 | 0.014 ± 0.491 | +0.04% | 0.128 (19) | 1 |
| idle-pad | 0.980 ± 0.035 | 0.975 ± 0.012 | -0.005 ± 0.037 | -0.51% | -0.618 (19) | 1 |
| auto-cutoff | 244.238 ± 2.246 | 246.052 ± 2.145 | 1.813 ± 0.876 | +0.74% | 9.259 (19) | 3.761e-07 |
| auto-resonance | 264.301 ± 3.683 | 264.306 ± 2.387 | 0.004 ± 4.157 | +0.00% | 0.004 (19) | 1 |
| auto-drive | 489.823 ± 4.611 | 483.540 ± 3.037 | -6.283 ± 2.789 | -1.28% | -10.075 (19) | 1.026e-07 |
| auto-mix | 488.364 ± 3.459 | 483.986 ± 4.526 | -4.378 ± 3.013 | -0.90% | -6.499 (19) | 6.327e-05 |
| auto-pan | 274.292 ± 2.634 | 274.937 ± 3.186 | 0.645 ± 2.573 | +0.24% | 1.121 (19) | 1 |
| auto-volume | 259.929 ± 2.327 | 261.261 ± 2.447 | 1.333 ± 1.283 | +0.51% | 4.645 (19) | 0.003174 |
| auto-width | 268.121 ± 2.827 | 268.312 ± 2.650 | 0.192 ± 3.402 | +0.07% | 0.252 (19) | 1 |
| auto-phase-mod | 162.772 ± 1.378 | 160.896 ± 1.497 | -1.877 ± 1.379 | -1.15% | -6.085 (19) | 0.0001426 |
| extra-auto-detune | 538.787 ± 5.539 | 539.165 ± 4.807 | 0.378 ± 4.555 | +0.07% | 0.371 (19) | 1 |
| extra-auto-amp-sustain | 398.917 ± 3.561 | 399.793 ± 3.911 | 0.876 ± 3.894 | +0.22% | 1.006 (19) | 1 |
| extra-auto-osc-volume | 295.239 ± 3.529 | 295.622 ± 3.765 | 0.383 ± 3.961 | +0.13% | 0.432 (19) | 1 |
| extra-auto-osc-tune | 305.267 ± 3.077 | 305.048 ± 2.683 | -0.219 ± 1.037 | -0.07% | -0.946 (19) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-e8.png|alt=E8統合版からの速度比較]]

PMは19.51%、Drive自動化は1.28%、Mix自動化は0.90%、Mod自動化は1.15%短縮した。Sineは1.52%、Cutoff自動化は0.74%、Volume自動化は0.51%悪化した。旧比較のchords/padの悪化は差未検出となったが、他の3ケースで悪化が残るため、この形を無条件には採用しない。

標準/controlの69条件と可変長9条件は、f64/f32とも最終波形の全サンプルの数値が一致した。110テストとClippyも成功した。

[全測定・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-e8.json) / [測定ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-e8.patch) / [69条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-e8-standard/audio.json) / [9境界条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-e8-stress/audio.json)

## 先頭の通常生成とMod判定を共有する

区間の最初の1サンプルを先に通常経路で生成し、そこで設定済みとなるOsc1/2のphase_modulatedを見て、残りの経路を選ぶ形へ簡略化した。連続する32サンプル小区間でも定常入力は同じなので、区間全体の先頭以外で再度validated入口へ戻す処理も除いた。追加Stateはなく、前案より2行減る。

比較元はFilterのバイパス処理等を統合した8123d26。標準/controlの23ケース×10ブロックで比較し、検定と設定は上記と同じとした。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 14.655 ± 0.165 | 13.297 ± 0.142 | -1.358 ± 0.146 | -9.27% | -29.495 (9) | 6.358e-09 |
| saw-bass | 35.412 ± 0.248 | 35.438 ± 0.234 | 0.026 ± 0.331 | +0.07% | 0.244 (9) | 1 |
| triangle-pluck | 56.248 ± 0.600 | 56.306 ± 0.611 | 0.059 ± 0.423 | +0.10% | 0.439 (9) | 1 |
| square-lead | 33.934 ± 0.250 | 33.911 ± 0.243 | -0.023 ± 0.244 | -0.07% | -0.303 (9) | 1 |
| saw-chords | 188.826 ± 1.273 | 188.641 ± 1.429 | -0.185 ± 1.970 | -0.10% | -0.298 (9) | 1 |
| slow-pad | 283.000 ± 2.492 | 282.476 ± 0.831 | -0.524 ± 2.768 | -0.19% | -0.599 (9) | 1 |
| three-osc-keys | 186.110 ± 1.491 | 185.637 ± 0.674 | -0.473 ± 1.608 | -0.25% | -0.930 (9) | 1 |
| phase-mod-bell | 106.684 ± 0.812 | 86.266 ± 0.629 | -20.418 ± 0.964 | -19.14% | -66.954 (9) | 4.296e-12 |
| soft-bass | 44.871 ± 0.207 | 44.856 ± 0.237 | -0.015 ± 0.139 | -0.03% | -0.339 (9) | 1 |
| hard-lead | 39.314 ± 0.360 | 39.081 ± 0.024 | -0.233 ± 0.358 | -0.59% | -2.057 (9) | 1 |
| idle-pad | 0.966 ± 0.005 | 0.987 ± 0.040 | 0.020 ± 0.038 | +2.11% | 1.718 (9) | 1 |
| auto-cutoff | 244.951 ± 5.292 | 243.771 ± 1.315 | -1.180 ± 5.741 | -0.48% | -0.650 (9) | 1 |
| auto-resonance | 262.691 ± 1.150 | 262.870 ± 2.170 | 0.178 ± 2.293 | +0.07% | 0.246 (9) | 1 |
| auto-drive | 488.481 ± 4.935 | 481.822 ± 1.246 | -6.659 ± 4.660 | -1.36% | -4.519 (9) | 0.03042 |
| auto-mix | 487.698 ± 7.113 | 480.267 ± 1.017 | -7.430 ± 7.158 | -1.52% | -3.283 (9) | 0.1898 |
| auto-pan | 272.791 ± 1.625 | 272.697 ± 2.267 | -0.094 ± 2.324 | -0.03% | -0.128 (9) | 1 |
| auto-volume | 259.449 ± 1.500 | 260.611 ± 3.692 | 1.161 ± 3.672 | +0.45% | 1.000 (9) | 1 |
| auto-width | 266.224 ± 0.745 | 268.491 ± 4.155 | 2.267 ± 4.442 | +0.85% | 1.614 (9) | 1 |
| auto-phase-mod | 156.520 ± 1.520 | 156.363 ± 0.996 | -0.157 ± 2.118 | -0.10% | -0.235 (9) | 1 |
| extra-auto-detune | 536.203 ± 4.481 | 534.855 ± 1.819 | -1.349 ± 4.006 | -0.25% | -1.064 (9) | 1 |
| extra-auto-amp-sustain | 398.514 ± 2.628 | 397.146 ± 2.345 | -1.368 ± 1.573 | -0.34% | -2.750 (9) | 0.4268 |
| extra-auto-osc-volume | 294.481 ± 3.008 | 295.485 ± 2.801 | 1.005 ± 2.126 | +0.34% | 1.495 (9) | 1 |
| extra-auto-osc-tune | 302.817 ± 1.872 | 303.678 ± 0.876 | 0.861 ± 2.039 | +0.28% | 1.336 (9) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-common-first.png|alt=共通の先頭生成とbool判定]]

PMは19.14%、Sineは9.27%、Drive自動化は1.36%短縮し、他20ケースでは有意差を検出しなかった。有意な悪化はなかった。

[全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-common-first.json) / [測定差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-common-first.patch) / [9可変長条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-common-first-current-stress/audio.json)

最終候補はコミット`9f620a49fdee4704faa4bca97bc9a2c81360084c`（基点8123d26）へ固定した。Voiceの本体100行・境界テスト29行を追加する。110テスト・Clippyが成功し、69標準/control条件と9可変長条件の最終波形はf64/f32とも数値として全サンプル一致した。固定seedで3 Phase×40区間の全DSP Stateフィールドを比較した場合も一致した。

[69条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-common-first-current-standard/audio.json) / [全State比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O25-voice-pipeline/voice-mod-pipeline-common-first-state.json)
