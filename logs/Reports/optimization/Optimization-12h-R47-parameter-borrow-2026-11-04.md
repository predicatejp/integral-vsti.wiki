# R47-parameter-borrow: 設定更新の変更前配列を借用する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

設定更新時に変更前の34個の正規化値を別の配列へコピーしていた。既存Stateの配列を比較中は借用し、必要なVoice更新を終えてから新しい値へ置換する。Clipper履歴のリセットは配列置換後に行う。基点ba2b8f2。

## 判断

採用する。Sustain −0.97%、Oscillator Volume −1.36%、Tune −0.46%の連続変更で有意短縮した。残る20ケースは差未検出、有意悪化0。69音声条件は完全一致し、110テストに成功した。Stateを増やさず、差分は10行追加・9行削除。設定更新関数は2464→2329命令、入口のスタック確保は568→392バイトとなった。09c41b3へ統合した。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## DSP系列生成・標準19＋追加操作4

23ケース、10ブロック、音声バッファ256サンプル、seed=120460。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R47-parameter-borrow/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 13.213 ± 0.092 | 13.344 ± 0.146 | 0.131 ± 0.101 | 0.059 … 0.203 | 4.103 (9) | 0.002664 | 0.05328 | True |
| saw-bass | 10 | 35.655 ± 0.573 | 35.528 ± 0.424 | -0.127 ± 0.377 | -0.397 … 0.143 | -1.065 (9) | 0.3146 | 1 | True |
| triangle-pluck | 10 | 56.014 ± 0.431 | 56.216 ± 0.421 | 0.201 ± 0.476 | -0.139 … 0.542 | 1.338 (9) | 0.2137 | 1 | True |
| square-lead | 10 | 33.878 ± 0.227 | 34.141 ± 0.728 | 0.263 ± 0.601 | -0.166 … 0.693 | 1.386 (9) | 0.199 | 1 | True |
| saw-chords | 10 | 188.852 ± 1.354 | 189.176 ± 1.449 | 0.323 ± 1.154 | -0.502 … 1.149 | 0.8858 (9) | 0.3988 | 1 | True |
| slow-pad | 10 | 282.769 ± 0.793 | 283.106 ± 1.978 | 0.338 ± 1.798 | -0.949 … 1.624 | 0.5936 (9) | 0.5674 | 1 | True |
| three-osc-keys | 10 | 185.986 ± 1.831 | 186.143 ± 2.356 | 0.157 ± 2.542 | -1.662 … 1.976 | 0.1955 (9) | 0.8493 | 1 | True |
| phase-mod-bell | 10 | 86.033 ± 0.805 | 85.928 ± 0.806 | -0.105 ± 0.194 | -0.243 … 0.034 | -1.704 (9) | 0.1226 | 1 | True |
| soft-bass | 10 | 45.113 ± 0.593 | 45.045 ± 0.396 | -0.068 ± 0.293 | -0.278 … 0.141 | -0.7357 (9) | 0.4806 | 1 | True |
| hard-lead | 10 | 39.281 ± 0.379 | 39.337 ± 0.500 | 0.056 ± 0.331 | -0.181 … 0.293 | 0.5362 (9) | 0.6048 | 1 | True |
| idle-pad | 10 | 0.973 ± 0.008 | 0.965 ± 0.009 | -0.008 ± 0.008 | -0.014 … -0.002 | -3.046 (9) | 0.01388 | 0.2499 | True |
| auto-cutoff | 10 | 243.861 ± 1.948 | 244.148 ± 1.599 | 0.287 ± 1.115 | -0.510 … 1.085 | 0.815 (9) | 0.4361 | 1 | True |
| auto-resonance | 10 | 263.012 ± 2.011 | 262.671 ± 0.771 | -0.341 ± 1.693 | -1.552 … 0.870 | -0.6367 (9) | 0.5402 | 1 | True |
| auto-drive | 10 | 482.488 ± 3.187 | 483.068 ± 2.633 | 0.580 ± 2.548 | -1.243 … 2.402 | 0.7196 (9) | 0.4901 | 1 | True |
| auto-mix | 10 | 481.281 ± 2.436 | 480.961 ± 2.545 | -0.319 ± 3.161 | -2.581 … 1.942 | -0.3194 (9) | 0.7567 | 1 | True |
| auto-pan | 10 | 272.529 ± 1.772 | 273.770 ± 3.602 | 1.241 ± 3.964 | -1.595 … 4.077 | 0.99 (9) | 0.348 | 1 | True |
| auto-volume | 10 | 259.216 ± 2.028 | 260.507 ± 3.625 | 1.291 ± 3.519 | -1.227 … 3.808 | 1.16 (9) | 0.2759 | 1 | True |
| auto-width | 10 | 266.687 ± 2.482 | 266.247 ± 2.105 | -0.440 ± 2.180 | -1.999 … 1.119 | -0.6388 (9) | 0.5389 | 1 | True |
| auto-phase-mod | 10 | 160.218 ± 6.966 | 157.008 ± 1.197 | -3.210 ± 6.644 | -7.963 … 1.543 | -1.528 (9) | 0.1609 | 1 | True |
| extra-auto-detune | 10 | 537.111 ± 4.053 | 533.231 ± 2.669 | -3.880 ± 3.370 | -6.291 … -1.469 | -3.641 (9) | 0.005394 | 0.1025 | True |
| extra-auto-amp-sustain | 10 | 397.929 ± 2.172 | 394.074 ± 2.588 | -3.856 ± 1.551 | -4.965 … -2.746 | -7.863 (9) | 2.539e-05 | 0.0005841 | True |
| extra-auto-osc-volume | 10 | 294.471 ± 1.337 | 290.464 ± 1.649 | -4.007 ± 2.140 | -5.538 … -2.476 | -5.921 (9) | 0.0002232 | 0.004911 | True |
| extra-auto-osc-tune | 10 | 304.447 ± 2.245 | 303.037 ± 1.843 | -1.410 ± 1.054 | -2.164 … -0.657 | -4.233 (9) | 0.002197 | 0.04613 | True |

## 波形比較 audio

69条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R47-parameter-borrow/audio/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after-assembly.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R47-parameter-borrow/after-assembly.txt)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R47-parameter-borrow/after.patch)
- [assembly.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R47-parameter-borrow/assembly.json)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R47-parameter-borrow/audio/audio.json)
- [before-assembly.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R47-parameter-borrow/before-assembly.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R47-parameter-borrow/before.patch)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R47-parameter-borrow/paired.json)
