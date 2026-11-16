# Windowsのcutoff指数換算と音声誤差

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)／[速度とソース差分](Optimization-12h-V37-windows-cutoff-exp-2026-11-14)

## 改善すべき課題

Windows CRTの `exp2(x)` を `exp(x × ln(2))` に替えることで、カットオフAHDSRの倍率換算を短縮する。式の丸め差が音源の最終出力へ及ぼす影響を確認した。候補は `c3c811bdc28ce348f9aa6a90c4ffcb990ee20f80`、固定mainは `d937f28ad00e755a1aefd7c0c01dd967464a630a`。

Windows MSVCで構築しWine 11で実行。44.1／48／96 kHz、通常と追加条件は各4秒、同位相の高共振条件は各3秒。初期乱数seedだけを双方で固定し、時間・ゲイン・位相を合わせ直さず同時刻の左右出力を比較する。

## 結果

![誤差ピークとRMS](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/m2-audio/errors.svg)

| 条件 | 件数 | f64最大差 | f64誤差RMS最大 | f32最大差 | f32誤差RMS最大 | ピーク超過件数 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [Standard (123)](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/m2-audio/cutoff-exp-windows-standard.json) | 123 | 8.24097457e-11 | 3.23742751e-13 | 3.38813179e-21 | 3.86615877e-24 | 0 |
| [Extended (348)](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/m2-audio/cutoff-exp-windows-stress.json) | 348 | 9.33653155e-12 | 1.71242713e-12 | 9.53674316e-07 | 1.53898531e-09 | 0 |
| [Coherent high-Q (144)](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/m2-audio/cutoff-exp-windows-coherent.json) | 144 | 1.43670604e-08 | 6.67407981e-09 | 0.001953125 | 5.36970116e-06 | 2 |

すべての条件でRMS誤差は−80 dBFS以下。追加の保守的な最大絶対差条件では、44.1 kHz・HP2／BP2・Amount=0.001 centの2条件がfloat32変換後に1e−4を超えた。最大差は0.001953125（−54.19 dBFS）、誤差RMS最大は約−105.4 dBFS。

高共振条件は32 Voiceを同位相で発音し、3発振器とMasterを+12 dB、ノート127＋800 cent、Q=10とした数値境界試験。出力は約+100.6 dBFSに達する。微小なf64差がfloat32の丸め境界をまたぎ、1 ULPの差として現れた。通常音量での可聴差を示す結果ではない。

[評価基準の解釈訂正](Optimization-12h-Precision-policy-2026-11-14)に従い、保存した条件ではRMS精度試験に合格とする。[後段Compressorを含む追加検証](Optimization-12h-M3-cutoff-compressor-boundary-2026-11-14)では4秒の誤差RMSが最大1.8882e−4（−74.48 dBFS）となったため、この指数置換は採用しない。最終版は元の指数式を共有して回数を減らす方式とする。

## 再現資料

通常条件と追加条件は[共通の検証ハーネス](Optimization-12h-Audio-2026-11-14)を使用。高共振条件は下記ハーネスで、Amountを−4799／−2399／−1200／−0.001／0.001／1200／2280／2399 cent、基準Cutoffをその負値にする。LP2／HP2／BP2について固定または29 sampleごとにAmountを±0.001 cent変える48設定を各レートで比較する。

- [harness-coherent-cutoff-standard.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/m2-audio/harness-coherent-cutoff-standard.rs.txt)（23.6 KiB）。
- [harness-coherent-cutoff-audio-main.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/m2-audio/harness-coherent-cutoff-audio-main.rs.txt)（2.5 KiB）。
- [harness-coherent-cutoff-manifest.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/m2-audio/harness-coherent-cutoff-manifest.json)（7.2 KiB）。
- [harness-build-windows-audio.py.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/m2-audio/harness-build-windows-audio.py.txt)（1.0 KiB）。
- [harness-prepare-windows11-runner.py.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/m2-audio/harness-prepare-windows11-runner.py.txt)（0.9 KiB）。
