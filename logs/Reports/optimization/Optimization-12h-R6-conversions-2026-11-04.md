# R6-conversions: DistortionのMix変更でGainを再換算しない

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

Mix・Type・Gainのいずれかの変更で、Gainの10^(dB/20)を毎回再計算していた。Gain値が変わったときだけ換算し、MixとTypeを独立に更新する。

## 測定条件

標準スイートのsine-mono、soft-bass、hard-lead、auto-drive、auto-mixの5ケースを事前に選択した。

基準は`27ecc45`。5ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間は5秒。ブロック内で変更前後・ケース順をseed=120406で無作為化した。対応のある両側t検定と、今回の全ケースを1族とするHolm補正（α=0.05）を用いる。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。

## 結果と判断

auto-driveは0.68%短縮した。auto-mixは10ペアすべてで短縮したが、変更前の1ブロックに848.87 ns/frameの外れ値があり、対応t検定では差を検出できなかった。外れ値を除かず掲載する。変更前後の平均差だけで採用とは判断せず、統合候補で再評価する。57比較の全出力が完全一致した。

[[logs/assets/optimization-12h-2026-11-04/R6-conversions/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 36.942 ± 0.063 | 37.047 ± 0.335 | 0.105 ± 0.334 | -0.134 … 0.344 | 0.9913 (9) | 0.3474 | 0.6643 | True |
| soft-bass | 10 | 86.454 ± 0.607 | 86.212 ± 0.151 | -0.243 ± 0.509 | -0.607 … 0.122 | -1.507 (9) | 0.1661 | 0.6643 | True |
| hard-lead | 10 | 72.794 ± 2.531 | 71.743 ± 0.604 | -1.051 ± 2.532 | -2.862 … 0.760 | -1.313 (9) | 0.2218 | 0.6643 | True |
| auto-drive | 10 | 604.237 ± 2.848 | 600.147 ± 1.739 | -4.090 ± 3.182 | -6.366 … -1.814 | -4.065 (9) | 0.002822 | 0.01411 | True |
| auto-mix | 10 | 628.116 ± 77.585 | 591.242 ± 2.326 | -36.873 ± 78.238 | -92.841 … 19.094 | -1.49 (9) | 0.1703 | 0.6643 | True |

## 再現資料

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R6-conversions/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R6-conversions/statistics.md.txt)
- [candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R6-conversions/candidate.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R6-conversions/audio/audio.json)
