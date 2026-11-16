# R1: 未使用Voiceの処理省略

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 改善課題

Polyphonyの設定枠数すべてを毎サンプル処理している。まだNote Onを割り当てていない枠も、Envelope・Oscillator・Filterの入力確認を通っていた。

## 方法

SynthesizerStateに、停止後にNote Onを割り当てた範囲の上端を1個保持する。割当済み枠はリリース完了後も処理するため、フィルタ残響を途中で打ち切らない。Polyphony縮小時は上端を縮小し、処理停止時に0へ戻す。

## 結果

標準19ケース×10ブロック、48 kHz・256サンプル、seed=120401。初期無音のidle-padはCPU時間を97.57%削減し、半減目標を上回った。通常発音18ケースではHolm補正後の有意差を検出しなかった。Phase Mod bellの平均差は+1.15%、補正後p=0.0524だったため、組合せ最終候補で再確認する。

全19ケース×44.1/48/96 kHzの57比較で最大絶対差0、波形完全一致。Synthesizerの17テスト成功。

初期無音時の改善候補として保持する。発音中CPUの半減には別の改善が必要。

[[logs/assets/optimization-12h-2026-11-04/r1-unused-voices/performance.png|alt=未使用Voice省略による処理時間比と対応差の信頼区間]]

[[logs/assets/optimization-12h-2026-11-04/r1-unused-voices/audio/absolute-error.png|alt=57条件での出力サンプル最大絶対差。全条件完全一致]]

## 測定統計量

| Case | Before mean | After mean | Difference | SD(diff) | t | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 38.739 | 37.077 | -1.662 | 5.296 | -0.9920959239750983 | 1.0 | True |
| saw-bass | 61.724 | 62.923 | 1.198 | 3.029 | 1.2512496400771995 | 1.0 | True |
| triangle-pluck | 113.617 | 113.432 | -0.185 | 0.798 | -0.7348646797254157 | 1.0 | True |
| square-lead | 61.160 | 61.432 | 0.272 | 0.390 | 2.208728519365242 | 0.8729326657641407 | True |
| saw-chords | 364.748 | 366.870 | 2.122 | 9.522 | 0.7048306473070358 | 1.0 | True |
| slow-pad | 465.560 | 468.608 | 3.048 | 5.991 | 1.6087747073190792 | 1.0 | True |
| three-osc-keys | 309.022 | 304.556 | -4.466 | 6.550 | -2.15628181724958 | 0.8913905986880627 | True |
| phase-mod-bell | 174.868 | 176.874 | 2.007 | 1.569 | 4.0440901828106375 | 0.052391749860213485 | True |
| soft-bass | 86.481 | 88.984 | 2.504 | 6.423 | 1.2325024257107862 | 1.0 | True |
| hard-lead | 72.329 | 73.961 | 1.632 | 5.697 | 0.905981035648212 | 1.0 | True |
| idle-pad | 142.016 | 3.447 | -138.569 | 5.946 | -73.68972881992454 | 1.4997524060793396e-12 | True |
| auto-cutoff | 380.004 | 378.032 | -1.973 | 6.423 | -0.9713071938779945 | 1.0 | True |
| auto-resonance | 418.641 | 420.568 | 1.927 | 6.709 | 0.9083180806609245 | 1.0 | True |
| auto-drive | 605.153 | 604.730 | -0.423 | 4.826 | -0.27737036564753764 | 1.0 | True |
| auto-mix | 603.704 | 603.070 | -0.634 | 2.704 | -0.7416383738635045 | 1.0 | True |
| auto-pan | 410.578 | 410.374 | -0.204 | 6.010 | -0.1072759733480389 | 1.0 | True |
| auto-volume | 391.056 | 389.511 | -1.545 | 4.735 | -1.032072430218202 | 1.0 | True |
| auto-width | 405.740 | 403.723 | -2.017 | 5.859 | -1.0886200477336816 | 1.0 | True |
| auto-phase-mod | 206.201 | 207.846 | 1.646 | 2.073 | 2.5102578285096246 | 0.5660433330525021 | True |

## 生データと再現資料

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/r1-unused-voices/paired.json)
- [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/r1-unused-voices/candidate.patch)
- [tests.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/r1-unused-voices/tests.log)
- [performance.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/r1-unused-voices/performance.log)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/r1-unused-voices/audio/audio.json)
