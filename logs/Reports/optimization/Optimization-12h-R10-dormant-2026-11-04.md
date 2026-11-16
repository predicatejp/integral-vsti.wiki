# R10: 完全な無音になったVoiceの休止

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と実装

ノートのreleaseが終わっても、割当済みVoiceはEnvelope・Oscillator・Filter・Distortionを毎サンプル呼んでいる。両Envelopeが終了し、SVFの全積分器とADAAの遅延入力が厳密に0になったVoiceを休止する。微小な残響を閾値で切り捨てない。Note Onで再開し、stop後は次の1サンプルで既存の遅延リセットを完了する。

初案は各サンプルで休止条件を代入した。改良案は、音量Envelopeが終了した後だけ残響を調べ、完全無音へ到達した時点だけフラグを書き込む。初案のstop直後に休止すると変調キャッシュのリセットが残ったため、改良案では1サンプルの遅延リセットを維持する。各Filter・ClipperとSustain=0/0.5を組み合わせ、発音数・残響・stop・再発音を強制継続処理と比較するテストを追加した。

## 条件

固定基準27ecc45との比較。標準19ケース、48 kHz、256サンプル、4秒分生成。各案10ブロック、各実行は演奏を最低1周かつ10 ms以上burn-inし、ブロック間5秒。各ブロックで実装とケース順を無作為化する。初案seed=120420、改良案seed=120422。対応のある両側t検定、19ケースを1族とするHolm補正、α=0.05。CPUはIntel Core i9-14900KのCPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。

## 結果

初案はPMベルで16.20%、Softで3.59%、Modオートメーションで13.11%有意に短縮したが、Triangle・Square・3Osc音色などで有意に悪化した。

改良案はPMベルで16.24%、Softで3.53%、Modオートメーションで12.44%有意に短縮した。Triangleは1.71%、Squareは1.15%、3Osc音色は1.65%有意に悪化した。発音中の入口判定とコード生成への影響が残るため、サンプル単位の休止案は採用を保留する。系列処理の区間境界で判定する案を次の課題とする。

### 初案

[[logs/assets/optimization-12h-2026-11-04/R10-dormant/performance.png|alt=処理時間比と対応差]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 37.204 ± 0.453 | 37.261 ± 0.171 | 0.057 ± 0.506 | -0.304 … 0.419 | 0.3593 (9) | 0.7277 | 1 | True |
| saw-bass | 10 | 61.849 ± 0.501 | 61.572 ± 0.211 | -0.277 ± 0.598 | -0.704 … 0.151 | -1.464 (9) | 0.1772 | 0.6394 | True |
| triangle-pluck | 10 | 114.455 ± 0.301 | 116.383 ± 0.225 | 1.928 ± 0.206 | 1.780 … 2.076 | 29.55 (9) | 2.838e-10 | 4.257e-09 | True |
| square-lead | 10 | 60.974 ± 0.048 | 62.149 ± 0.362 | 1.175 ± 0.365 | 0.914 … 1.435 | 10.19 (9) | 3.061e-06 | 3.674e-05 | True |
| saw-chords | 10 | 364.971 ± 1.044 | 366.897 ± 1.350 | 1.926 ± 2.116 | 0.413 … 3.440 | 2.879 (9) | 0.01821 | 0.1274 | True |
| slow-pad | 10 | 467.216 ± 2.533 | 467.322 ± 1.022 | 0.106 ± 2.681 | -1.812 … 2.024 | 0.1245 (9) | 0.9037 | 1 | True |
| three-osc-keys | 10 | 305.845 ± 3.185 | 310.570 ± 0.721 | 4.725 ± 3.450 | 2.257 … 7.193 | 4.331 (9) | 0.001903 | 0.01713 | True |
| phase-mod-bell | 10 | 175.182 ± 0.842 | 146.796 ± 0.408 | -28.385 ± 0.975 | -29.083 … -27.688 | -92.1 (9) | 1.064e-14 | 1.808e-13 | True |
| soft-bass | 10 | 86.322 ± 0.201 | 83.224 ± 0.054 | -3.098 ± 0.221 | -3.257 … -2.940 | -44.28 (9) | 7.637e-12 | 1.222e-10 | True |
| hard-lead | 10 | 71.923 ± 0.217 | 72.285 ± 0.095 | 0.362 ± 0.219 | 0.205 … 0.518 | 5.219 (9) | 0.0005502 | 0.005502 | True |
| idle-pad | 10 | 138.998 ± 0.915 | 11.809 ± 0.185 | -127.190 ± 0.858 | -127.803 … -126.576 | -469 (9) | 4.635e-21 | 8.806e-20 | True |
| auto-cutoff | 10 | 377.870 ± 1.263 | 380.277 ± 0.911 | 2.407 ± 1.824 | 1.102 … 3.711 | 4.172 (9) | 0.002404 | 0.01923 | True |
| auto-resonance | 10 | 419.632 ± 2.206 | 428.759 ± 11.131 | 9.127 ± 10.792 | 1.407 … 16.848 | 2.674 (9) | 0.02544 | 0.1526 | True |
| auto-drive | 10 | 603.059 ± 1.544 | 583.109 ± 1.834 | -19.951 ± 2.535 | -21.764 … -18.137 | -24.89 (9) | 1.311e-09 | 1.836e-08 | True |
| auto-mix | 10 | 604.462 ± 3.297 | 583.213 ± 2.764 | -21.249 ± 5.007 | -24.830 … -17.667 | -13.42 (9) | 2.952e-07 | 3.838e-06 | True |
| auto-pan | 10 | 409.647 ± 1.713 | 413.787 ± 1.470 | 4.139 ± 1.745 | 2.891 … 5.388 | 7.501 (9) | 3.69e-05 | 0.0004059 | True |
| auto-volume | 10 | 390.087 ± 0.594 | 392.366 ± 2.904 | 2.279 ± 2.815 | 0.265 … 4.293 | 2.559 (9) | 0.03072 | 0.1536 | True |
| auto-width | 10 | 404.217 ± 3.811 | 406.572 ± 2.185 | 2.355 ± 4.861 | -1.122 … 5.833 | 1.532 (9) | 0.1599 | 0.6394 | True |
| auto-phase-mod | 10 | 206.115 ± 0.578 | 179.100 ± 0.370 | -27.015 ± 0.708 | -27.521 … -26.509 | -120.7 (9) | 9.347e-16 | 1.682e-14 | True |

### 改良案

[[logs/assets/optimization-12h-2026-11-04/R10-dormant/refined/performance.png|alt=処理時間比と対応差]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 37.188 ± 0.280 | 37.207 ± 0.278 | 0.019 ± 0.233 | -0.147 … 0.186 | 0.2639 (9) | 0.7978 | 1 | True |
| saw-bass | 10 | 62.034 ± 0.541 | 61.536 ± 0.528 | -0.498 ± 0.285 | -0.702 … -0.295 | -5.538 (9) | 0.0003618 | 0.003618 | True |
| triangle-pluck | 10 | 115.220 ± 1.516 | 117.192 ± 1.525 | 1.972 ± 1.556 | 0.859 … 3.085 | 4.007 (9) | 0.003078 | 0.02154 | True |
| square-lead | 10 | 61.418 ± 0.568 | 62.127 ± 0.707 | 0.708 ± 0.450 | 0.386 … 1.031 | 4.975 (9) | 0.0007649 | 0.006884 | True |
| saw-chords | 10 | 368.008 ± 5.373 | 362.453 ± 2.766 | -5.555 ± 5.370 | -9.396 … -1.714 | -3.271 (9) | 0.009662 | 0.05797 | True |
| slow-pad | 10 | 467.843 ± 3.317 | 462.070 ± 3.032 | -5.773 ± 1.685 | -6.979 … -4.568 | -10.83 (9) | 1.832e-06 | 2.565e-05 | True |
| three-osc-keys | 10 | 305.673 ± 2.287 | 310.723 ± 4.007 | 5.049 ± 2.706 | 3.114 … 6.985 | 5.901 (9) | 0.0002288 | 0.002516 | True |
| phase-mod-bell | 10 | 176.004 ± 1.311 | 147.414 ± 1.028 | -28.590 ± 1.031 | -29.327 … -27.852 | -87.71 (9) | 1.649e-14 | 2.968e-13 | True |
| soft-bass | 10 | 86.718 ± 0.650 | 83.653 ± 0.736 | -3.065 ± 0.334 | -3.303 … -2.826 | -29.06 (9) | 3.303e-10 | 5.616e-09 | True |
| hard-lead | 10 | 72.328 ± 0.523 | 72.416 ± 0.563 | 0.087 ± 0.353 | -0.165 … 0.340 | 0.783 (9) | 0.4538 | 1 | True |
| idle-pad | 10 | 139.132 ± 1.467 | 14.413 ± 2.056 | -124.719 ± 2.797 | -126.720 … -122.718 | -141 (9) | 2.304e-16 | 4.377e-15 | True |
| auto-cutoff | 10 | 380.907 ± 5.010 | 377.132 ± 3.846 | -3.774 ± 5.306 | -7.570 … 0.021 | -2.249 (9) | 0.05105 | 0.2552 | True |
| auto-resonance | 10 | 423.977 ± 5.869 | 425.154 ± 2.828 | 1.177 ± 6.349 | -3.365 … 5.718 | 0.5862 (9) | 0.5722 | 1 | True |
| auto-drive | 10 | 606.708 ± 5.648 | 586.569 ± 6.114 | -20.138 ± 7.136 | -25.243 … -15.033 | -8.924 (9) | 9.154e-06 | 0.0001099 | True |
| auto-mix | 10 | 605.541 ± 4.785 | 585.888 ± 5.908 | -19.653 ± 3.130 | -21.892 … -17.414 | -19.86 (9) | 9.672e-09 | 1.548e-07 | True |
| auto-pan | 10 | 411.981 ± 3.910 | 408.712 ± 2.857 | -3.269 ± 2.332 | -4.937 … -1.600 | -4.433 (9) | 0.001641 | 0.01313 | True |
| auto-volume | 10 | 392.064 ± 3.158 | 388.604 ± 3.108 | -3.460 ± 1.085 | -4.236 … -2.684 | -10.09 (9) | 3.326e-06 | 4.324e-05 | True |
| auto-width | 10 | 405.611 ± 3.514 | 403.606 ± 3.429 | -2.005 ± 2.923 | -4.097 … 0.086 | -2.169 (9) | 0.05819 | 0.2552 | True |
| auto-phase-mod | 10 | 207.390 ± 2.368 | 181.581 ± 6.689 | -25.809 ± 6.256 | -30.284 … -21.333 | -13.04 (9) | 3.77e-07 | 5.655e-06 | True |

## 波形と状態

最終案は標準・追加tailの75比較（44.1/48/96 kHz）で全サンプル一致した。全7Filter×3Clipper×2Sustainの状態テストを含む87テストに成功した。ADAAの履歴が完全に空になるまでWetを継続する。

[[logs/assets/optimization-12h-2026-11-04/R10-dormant/final-audio/absolute-error.png|alt=75条件の絶対波形誤差]]

## Release後の無音区間に限定した比較

別途、200 msでNote Offし、次のNote Onまで10秒空ける6ケース（None/LP/HP/BP/Soft/Hard）を測定した。2秒の準備演奏後、残響が消えた区間を含む4秒分を生成する。10ブロック、seed=120423、その他の無作為化・burn-in・cooldown・検定条件は上記と同じ。

Noneは90.67%、LP/HP/BPは39.41〜40.77%、Softは39.84%、Hardは37.88%有意に短縮した。休止が主目的の条件では大きな効果があるが、発音中の既報の悪化を相殺して採用とはしない。

初回は既存ハーネスの「発音ケースは非無音」のassertが、準備後に完全消音する今回のケースへ適用されて中断した。ShortChordのみ無音を許容する修正後に、事前に定めた10ブロックを開始した。

[[logs/assets/optimization-12h-2026-11-04/R10-dormant/tail/performance.png|alt=休止中の処理時間比と対応差]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| tail-none | 10 | 129.279 ± 1.821 | 12.066 ± 0.509 | -117.213 ± 1.821 | -118.516 … -115.910 | -203.5 (9) | 8.499e-18 | 5.099e-17 | True |
| tail-lowpass | 10 | 156.384 ± 2.189 | 94.754 ± 0.925 | -61.630 ± 2.198 | -63.202 … -60.058 | -88.67 (9) | 1.496e-14 | 2.993e-14 | True |
| tail-highpass | 10 | 150.418 ± 2.071 | 90.327 ± 0.572 | -60.091 ± 1.656 | -61.276 … -58.906 | -114.7 (9) | 1.476e-15 | 5.904e-15 | True |
| tail-bandpass | 10 | 153.582 ± 1.793 | 90.960 ± 0.740 | -62.622 ± 1.917 | -63.993 … -61.250 | -103.3 (9) | 3.79e-15 | 1.137e-14 | True |
| tail-soft | 10 | 302.228 ± 2.597 | 181.824 ± 1.096 | -120.404 ± 2.330 | -122.071 … -118.737 | -163.4 (9) | 6.127e-17 | 3.064e-16 | True |
| tail-hard | 10 | 220.616 ± 3.283 | 137.037 ± 0.997 | -83.579 ± 2.982 | -85.713 … -81.446 | -88.63 (9) | 1.502e-14 | 2.993e-14 | True |

[全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R10-dormant/tail-paired.json)

## 再現資料

- [initial.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R10-dormant/initial.patch)
- [refined.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R10-dormant/refined.patch)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R10-dormant/paired.json)
- [refined-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R10-dormant/refined-paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R10-dormant/statistics.md.txt)
- [refined/statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R10-dormant/refined/statistics.md.txt)
- [final-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R10-dormant/final-audio/audio.json)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R10-dormant/stress/audio.json)
