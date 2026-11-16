# エフェクト精度実験のRMS判定監査

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

今回のユーザー指定は音声誤差−80 dBFS以下である。AGENTSの波形比較におけるRMS評価の原則に従い、この監査ではfull scale=1に対する**ケースごとのabsolute error RMS ≤ 1e−4**を主判定とする。参照音声の音量で正規化し直さない。追加していたpeak条件は主判定から外し、単発誤差を診断する数値として残す。

![既測定ケースの最大RMS](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Effects-RMS-audit/effects-rms-audit.svg)

## 結果

下表の最大値は条件ごとのRMSの最大で、複数ケースの連結RMSではない。f64/f32の測定数が異なるのは、Distortion単体144条件ではf64だけを記録し、後段EQの各12条件で両精度を記録したため。全ケースの入力条件、元CSV行、RMS、合否は同梱CSV/JSONへ残した。

| 候補 | f64 / f32測定ケース | 最大absolute RMS f64 | 最大absolute RMS f32 | RMS不合格 f64 / f32 |
| --- | ---: | ---: | ---: | ---: |
| E24 EQ prewarp | 48 / 48 | 5.01393414e-09 (-166.00 dBFS) | 2.32547253e-06 (-112.67 dBFS) | 0 / 0 |
| E55 Gain exp2 | 156 / 12 | 9.45190968e-09 (-160.49 dBFS) | 5.13109814e-07 (-125.80 dBFS) | 0 / 0 |
| E58 Gain exp | 156 / 12 | 8.58848886e-09 (-161.32 dBFS) | 5.5437985e-07 (-125.12 dBFS) | 0 / 0 |
| E62 Reverb balanced | 64 / 64 | 6.61280056e-08 (-143.59 dBFS) | 3.93980278e-07 (-128.09 dBFS) | 0 / 0 |
| E63 Reverb mix | 64 / 64 | 1.71203904e-07 (-135.33 dBFS) | 4.40483299e-08 (-147.12 dBFS) | 0 / 0 |
| E60 Compressor exp linux | 16 / 16 | 0 (−∞ dBFS) | 0 (−∞ dBFS) | 0 / 0 |
| E60 Compressor exp windows | 17 / 17 | 0.00642759413 (-43.84 dBFS) | 0.00642759432 (-43.84 dBFS) | 1 / 1 |
| E61 Compressor log2 linux | 17 / 17 | 0.000866384416 (-61.25 dBFS) | 0.00086638446 (-61.25 dBFS) | 1 / 1 |
| E61 Compressor log2 windows | 16 / 16 | 0 (−∞ dBFS) | 0 (−∞ dBFS) | 0 / 0 |
| E64 Phaser exp linux | 16 / 16 | 0 (−∞ dBFS) | 0 (−∞ dBFS) | 0 / 0 |
| E64 Phaser exp windows | 16 / 16 | 1.74607704e-06 (-115.16 dBFS) | 0.000883883476 (-61.07 dBFS) | 0 / 1 |

E24、E55、E58、E62、E63は既測定ケースのRMS条件を通過した。peakだけを理由にRMS精度不合格とは扱わない。E58/E62/E63のDSP性能は別の評価項目であり、ここでの精度通過を採用決定には置き換えない。E64 Windows、E60 Windows、E61 LinuxはRMSの反例があるため撤回・不採用を維持する。

## RMS超過の条件

- E64 Phaser exp windows: `effects-e64-phaser-exp-windows-audio.csv` 行 `17`、条件 `{"rate": "192000", "amplitude": "100000", "eq": "true", "frames": "200000", "output_peak": "6.94472509105721593e8"}`。f64 RMS=4.35961848e-07、f32 RMS=0.000883883476。
- E60 Compressor exp windows: `effects-e73-compressor-chain-wave.csv` 行 `all`、条件 `{"signal": "known tiny-Knee boundary repeated for96 of128 frames", "frames": 128}`。f64 RMS=0.00642759413、f32 RMS=0.00642759432。
- E61 Compressor log2 linux: `effects-e61-compressor-boundary-wave-limited.csv` 行 `all`、条件 `{"signal": "known tiny-Knee boundary repeated for96 of128 frames", "frames": 128}`。f64 RMS=0.000866384416、f32 RMS=0.00086638446。

E60は2段Compressorへ128sampleの矩形を入力した記録を用いた。E61は既知の境界入力を128sample中96sample連続させ、同じCompressor状態で実行してRMSを追加記録した。いずれもKnee≈1e−200、Attack/Release=0で、単発peakだけによる判定ではない。

## 集計の区別

各元probeは左右を含む全channel-sampleについて二乗誤差の平均平方根を計算する。既存CSVのover_limit_samplesやabove32はpeak閾値を超えたsample数であり、RMS不合格のケース数ではない。元の数値・比較ソース・コンパイラー情報は保持し、この監査で判定の解釈を訂正した。精度走査の条件やサンプルを除外していない。

図のexactは誤差0。横軸の−325 dBFSは表示用の下端で、測定値ではない。各入力CSVのSHAを監査JSONへ保存し、ケース別CSVを再生成できる監査スクリプトを添付した。

## 再現資料

- [ケース別absolute RMSの監査結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Effects-RMS-audit/measurements.json)。
- [audit-effects-rms.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Effects-RMS-audit/audit-effects-rms.py)。
- [prepare-effects-rms-audit-report.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Effects-RMS-audit/prepare-effects-rms-audit-report.py)。
- [effects-rms-audit-cases.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Effects-RMS-audit/effects-rms-audit-cases.csv)。
- [compressor-log2-boundary-wave.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Effects-RMS-audit/compressor-log2-boundary-wave.rs)。
- [check-compressor-log2-boundary-wave-limited.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Effects-RMS-audit/check-compressor-log2-boundary-wave-limited.py)。
- [effects-e61-compressor-boundary-wave-limited.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Effects-RMS-audit/effects-e61-compressor-boundary-wave-limited.csv)。
- [effects-e61-compressor-boundary-wave-limited.metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Effects-RMS-audit/effects-e61-compressor-boundary-wave-limited.metadata.json)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/Effects-RMS-audit/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
