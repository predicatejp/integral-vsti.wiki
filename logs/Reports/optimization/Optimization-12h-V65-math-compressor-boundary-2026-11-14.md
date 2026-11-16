# Envelope・プリワープ変更の下流境界検査

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

C36を基点に、Envelopeの準備済み傾き式と、SVFプリワープの5/9段有理式をそれぞれ独立に適用した。通常の音声出力に生じた差を、両側とも同じmain版Compressorへ通して調べた。**両案とも4秒間のチャンネル別絶対誤差RMSが1e−4を超える条件があるため、元の数式を維持する。**

![上流の微小差と下流Compressorの応答](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-math-compressor-boundary.svg)

| 候補 | 音声条件数 | RMS超過条件 | 全4秒の最大誤差RMS | 最大RMS（dBFS） | 対照Kneeの最大RMS |
|---|---:|---:|---:|---:|---:|
| envelope | 12 | 3 | 0.000188821838016 | -74.48 | 3.20919098428e-17 |
| prewarp | 12 | 3 | 0.000188821838016 | -74.48 | 1.20233227381e-11 |

最悪条件は44.1 kHzのSaw Bass、固定Threshold −28.03456969016035 dB、Ratio 4、Attack/Release 0 ms、Makeup 0 dB、Mix 100%、Knee 1e−200 dB。その直前の入力誤差RMSはEnvelope案が約1.17e−16、プリワープ案が約9.40e−17である。ピーク差約0.03965を含む出力全体のRMSは約1.89e−4（−74.48 dBFS）になる。Knee=0、1e−12、1e−6、0.1、6 dBの対照では、この検査の全条件がRMS目標内だった。

## 条件と再現

基点はC36 `e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80`。Saw Bass・Slow Pad・Cutoff Amount automation・Reverb Mix automationを44.1/48/96 kHzで各4秒、128 frameブロック、準備2秒として出力した。上流FX/EQ/LimiterはOff、Masterは0 dBとし、同じ初期乱数と演奏を与えた。Windows MSVC最適化バイナリをWine 11で実行した。

Thresholdは途中で変更しない。入力の左右最大振幅に差がある点（0.03〜1）から正規化Thresholdを求め、その近傍±4 ULPを走査し、瞬時差が大きい最大8個の異なるThresholdを選ぶ。それぞれを全4秒へ固定し、左右を分けてf64およびf32丸め後のRMS・peakを集計する。局所的な瞬時差をRMSの代用にしていない。波形ファイルは集計後に削除し、SHA-256・CSV・境界周辺17 frameのtraceを保存した。

- envelope: `01bc84a75b8c6cea33bea3a49bbe51f776bec08c`、492組の固定Threshold/Knee、うちRMS超過19組。入力記録`voice-envelope-compressor-boundary.json`、SHA-256 `ad07c48c01f346845ba8a07f62a9994cb5f7fd1a2fd86eff491f2753de1275d0`。
- prewarp: `c2b86ba7fded189134007737cd0972747112163e`、552組の固定Threshold/Knee、うちRMS超過19組。入力記録`voice-prewarp-compressor-boundary.json`、SHA-256 `a44ba051746c635cc64446b0747ee3cf5bebcbb7e2f45acff99f81ab7303c32e`。

## 実行品質

最初の2 driverを同じWine prefixで並行実行した際、片方のcleanupが他方へ干渉した可能性があり、終了コード0にもかかわらず一部CSVの行数が6の倍数にならなかった。初回結果を`-attempt1`として保存し、採否用の全12条件をそれぞれ独立prefix・順次実行で再取得した。再取得にはCSV完結行数のassertを追加し、全件成功した。このページは再取得結果だけを集計している。

## 再現資料

- [全12条件・固定Threshold/Kneeの結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/measurements.json)。
- [check-voice-compressor-boundary.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/check-voice-compressor-boundary.py)。
- [report-voice-compressor-boundary.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/report-voice-compressor-boundary.py)。
- [cutoff-exp-compressor-boundary.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/cutoff-exp-compressor-boundary.rs)。
- [build-voice-math-audio.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/build-voice-math-audio.py)。
- [voice-envelope-compressor-boundary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-envelope-compressor-boundary.json)。
- [voice-prewarp-compressor-boundary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-prewarp-compressor-boundary.json)。
- [envelope-96000-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-auto-reverb-mix.csv)。
- [envelope-48000-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-auto-cutoff-amount-trace.csv)。
- [envelope-44100-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-auto-reverb-mix-trace.csv)。
- [envelope-44100-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-auto-cutoff-amount.log)。
- [envelope-44100-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-auto-reverb-mix.csv)。
- [envelope-96000-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-auto-cutoff-amount.log)。
- [envelope-96000-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-slow-pad.csv)。
- [envelope-44100-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-slow-pad.csv)。
- [envelope-48000-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-slow-pad.log)。
- [envelope-48000-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-saw-bass.csv)。
- [envelope-96000-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-saw-bass.log)。
- [envelope-44100-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-saw-bass.csv)。
- [envelope-44100-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-auto-cutoff-amount.csv)。
- [envelope-48000-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-slow-pad.csv)。
- [envelope-48000-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-auto-cutoff-amount.log)。
- [envelope-44100-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-auto-cutoff-amount-trace.csv)。
- [envelope-96000-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-saw-bass-trace.csv)。
- [envelope-96000-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-slow-pad-trace.csv)。
- [envelope-48000-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-auto-cutoff-amount.csv)。
- [envelope-48000-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-slow-pad-trace.csv)。
- [envelope-48000-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-auto-reverb-mix.csv)。
- [envelope-48000-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-saw-bass.log)。
- [envelope-96000-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-auto-cutoff-amount-trace.csv)。
- [envelope-48000-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-saw-bass-trace.csv)。
- [envelope-96000-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-saw-bass.csv)。
- [envelope-96000-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-slow-pad.log)。
- [envelope-96000-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-auto-cutoff-amount.csv)。
- [envelope-44100-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-slow-pad-trace.csv)。
- [envelope-48000-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-auto-reverb-mix.log)。
- [envelope-96000-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-auto-reverb-mix-trace.csv)。
- [envelope-44100-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-saw-bass-trace.csv)。
- [envelope-44100-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-auto-reverb-mix.log)。
- [envelope-44100-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-slow-pad.log)。
- [envelope-96000-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-96000-auto-reverb-mix.log)。
- [envelope-44100-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-44100-saw-bass.log)。
- [envelope-48000-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-48000-auto-reverb-mix-trace.csv)。
- [envelope-attempt1-96000-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-auto-reverb-mix.csv)。
- [envelope-attempt1-48000-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-auto-cutoff-amount-trace.csv)。
- [envelope-attempt1-44100-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-auto-reverb-mix-trace.csv)。
- [envelope-attempt1-44100-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-auto-cutoff-amount.log)。
- [envelope-attempt1-44100-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-auto-reverb-mix.csv)。
- [envelope-attempt1-96000-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-auto-cutoff-amount.log)。
- [envelope-attempt1-96000-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-slow-pad.csv)。
- [envelope-attempt1-44100-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-slow-pad.csv)。
- [envelope-attempt1-48000-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-slow-pad.log)。
- [envelope-attempt1-48000-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-saw-bass.csv)。
- [envelope-attempt1-96000-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-saw-bass.log)。
- [envelope-attempt1-44100-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-saw-bass.csv)。
- [envelope-attempt1-44100-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-auto-cutoff-amount.csv)。
- [envelope-attempt1-48000-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-slow-pad.csv)。
- [envelope-attempt1-48000-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-auto-cutoff-amount.log)。
- [envelope-attempt1-44100-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-auto-cutoff-amount-trace.csv)。
- [envelope-attempt1-96000-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-saw-bass-trace.csv)。
- [envelope-attempt1-96000-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-slow-pad-trace.csv)。
- [envelope-attempt1-48000-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-auto-cutoff-amount.csv)。
- [envelope-attempt1-48000-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-slow-pad-trace.csv)。
- [envelope-attempt1-48000-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-auto-reverb-mix.csv)。
- [envelope-attempt1-48000-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-saw-bass.log)。
- [envelope-attempt1-96000-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-auto-cutoff-amount-trace.csv)。
- [envelope-attempt1-48000-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-saw-bass-trace.csv)。
- [envelope-attempt1-96000-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-saw-bass.csv)。
- [envelope-attempt1-96000-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-slow-pad.log)。
- [envelope-attempt1-96000-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-auto-cutoff-amount.csv)。
- [envelope-attempt1-44100-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-slow-pad-trace.csv)。
- [envelope-attempt1-48000-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-auto-reverb-mix.log)。
- [envelope-attempt1-96000-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-auto-reverb-mix-trace.csv)。
- [envelope-attempt1-44100-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-saw-bass-trace.csv)。
- [envelope-attempt1-44100-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-auto-reverb-mix.log)。
- [envelope-attempt1-44100-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-slow-pad.log)。
- [envelope-attempt1-96000-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-96000-auto-reverb-mix.log)。
- [envelope-attempt1-44100-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-44100-saw-bass.log)。
- [envelope-attempt1-48000-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-attempt1-48000-auto-reverb-mix-trace.csv)。
- [voice-envelope-compressor-boundary-attempt1.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-envelope-compressor-boundary-attempt1.json)。
- [voice-envelope-compressor-boundary.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-envelope-compressor-boundary.wallclock.json)。
- [voice-envelope-compressor-boundary-run.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-envelope-compressor-boundary-run.log)。
- [voice-c36-envelope-rms.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-c36-envelope-rms.patch)。
- [envelope-windows-build.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/envelope-windows-build.json)。
- [prewarp-96000-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-auto-reverb-mix.csv)。
- [prewarp-48000-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-auto-cutoff-amount-trace.csv)。
- [prewarp-44100-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-auto-reverb-mix-trace.csv)。
- [prewarp-44100-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-auto-cutoff-amount.log)。
- [prewarp-44100-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-auto-reverb-mix.csv)。
- [prewarp-96000-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-auto-cutoff-amount.log)。
- [prewarp-96000-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-slow-pad.csv)。
- [prewarp-44100-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-slow-pad.csv)。
- [prewarp-48000-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-slow-pad.log)。
- [prewarp-48000-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-saw-bass.csv)。
- [prewarp-96000-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-saw-bass.log)。
- [prewarp-44100-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-saw-bass.csv)。
- [prewarp-44100-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-auto-cutoff-amount.csv)。
- [prewarp-48000-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-slow-pad.csv)。
- [prewarp-48000-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-auto-cutoff-amount.log)。
- [prewarp-44100-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-auto-cutoff-amount-trace.csv)。
- [prewarp-96000-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-saw-bass-trace.csv)。
- [prewarp-96000-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-slow-pad-trace.csv)。
- [prewarp-48000-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-auto-cutoff-amount.csv)。
- [prewarp-48000-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-slow-pad-trace.csv)。
- [prewarp-48000-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-auto-reverb-mix.csv)。
- [prewarp-48000-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-saw-bass.log)。
- [prewarp-96000-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-auto-cutoff-amount-trace.csv)。
- [prewarp-48000-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-saw-bass-trace.csv)。
- [prewarp-96000-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-saw-bass.csv)。
- [prewarp-96000-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-slow-pad.log)。
- [prewarp-96000-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-auto-cutoff-amount.csv)。
- [prewarp-44100-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-slow-pad-trace.csv)。
- [prewarp-48000-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-auto-reverb-mix.log)。
- [prewarp-96000-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-auto-reverb-mix-trace.csv)。
- [prewarp-44100-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-saw-bass-trace.csv)。
- [prewarp-44100-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-auto-reverb-mix.log)。
- [prewarp-44100-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-slow-pad.log)。
- [prewarp-96000-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-96000-auto-reverb-mix.log)。
- [prewarp-44100-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-44100-saw-bass.log)。
- [prewarp-48000-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-48000-auto-reverb-mix-trace.csv)。
- [prewarp-attempt1-96000-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-auto-reverb-mix.csv)。
- [prewarp-attempt1-48000-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-auto-cutoff-amount-trace.csv)。
- [prewarp-attempt1-44100-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-auto-reverb-mix-trace.csv)。
- [prewarp-attempt1-44100-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-auto-cutoff-amount.log)。
- [prewarp-attempt1-44100-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-auto-reverb-mix.csv)。
- [prewarp-attempt1-96000-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-auto-cutoff-amount.log)。
- [prewarp-attempt1-96000-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-slow-pad.csv)。
- [prewarp-attempt1-44100-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-slow-pad.csv)。
- [prewarp-attempt1-48000-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-slow-pad.log)。
- [prewarp-attempt1-48000-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-saw-bass.csv)。
- [prewarp-attempt1-96000-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-saw-bass.log)。
- [prewarp-attempt1-44100-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-saw-bass.csv)。
- [prewarp-attempt1-44100-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-auto-cutoff-amount.csv)。
- [prewarp-attempt1-48000-slow-pad.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-slow-pad.csv)。
- [prewarp-attempt1-48000-auto-cutoff-amount.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-auto-cutoff-amount.log)。
- [prewarp-attempt1-44100-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-auto-cutoff-amount-trace.csv)。
- [prewarp-attempt1-96000-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-saw-bass-trace.csv)。
- [prewarp-attempt1-96000-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-slow-pad-trace.csv)。
- [prewarp-attempt1-48000-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-auto-cutoff-amount.csv)。
- [prewarp-attempt1-48000-slow-pad-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-slow-pad-trace.csv)。
- [prewarp-attempt1-48000-auto-reverb-mix.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-auto-reverb-mix.csv)。
- [prewarp-attempt1-48000-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-saw-bass.log)。
- [prewarp-attempt1-96000-auto-cutoff-amount-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-auto-cutoff-amount-trace.csv)。
- [prewarp-attempt1-48000-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-saw-bass-trace.csv)。
- [prewarp-attempt1-96000-saw-bass.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-saw-bass.csv)。
- [prewarp-attempt1-96000-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-slow-pad.log)。
- [prewarp-attempt1-96000-auto-cutoff-amount.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-auto-cutoff-amount.csv)。
- [prewarp-attempt1-48000-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-auto-reverb-mix.log)。
- [prewarp-attempt1-96000-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-auto-reverb-mix-trace.csv)。
- [prewarp-attempt1-44100-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-saw-bass-trace.csv)。
- [prewarp-attempt1-44100-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-auto-reverb-mix.log)。
- [prewarp-attempt1-44100-slow-pad.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-slow-pad.log)。
- [prewarp-attempt1-96000-auto-reverb-mix.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-96000-auto-reverb-mix.log)。
- [prewarp-attempt1-44100-saw-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-44100-saw-bass.log)。
- [prewarp-attempt1-48000-auto-reverb-mix-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-attempt1-48000-auto-reverb-mix-trace.csv)。
- [voice-prewarp-compressor-boundary-attempt1.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-prewarp-compressor-boundary-attempt1.json)。
- [voice-prewarp-compressor-boundary.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-prewarp-compressor-boundary.wallclock.json)。
- [voice-prewarp-compressor-boundary-run.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-prewarp-compressor-boundary-run.log)。
- [voice-c36-prewarp-rms.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/voice-c36-prewarp-rms.patch)。
- [prewarp-windows-build.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/prewarp-windows-build.json)。
- [before-windows-build.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/before-windows-build.json)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V65-math-compressor-boundary/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
