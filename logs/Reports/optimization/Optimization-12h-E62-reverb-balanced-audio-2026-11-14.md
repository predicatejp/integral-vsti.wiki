# E62: Reverbの帰還加算木と丸め誤差

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

これは**精度実験**で、処理時間は測定していない。基準C23 `6ffe564`、候補`b5fe71b`を比較した。

![Reverb算術の精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/effects-e62-e63-reverb-arithmetic.svg)

8項のHouseholder帰還和を平衡した加算木へ変更し、依存する加算の深さを8段相当から3段へ短縮する案。State・確保量は増やさない。帰還状態へ丸め差が蓄積するため、Decay=10秒、0.5秒の入力後に合計20秒までtailを生成した。Size=0.5/2、Damping=500/20000Hzを組み合わせた。

|入力と後段|f64 peak誤差|f32 peak誤差|最大f32 RMS誤差|
|---|---:|---:|---:|
|振幅1・EQなし|7.36e−16|3.64e−12|1.86e−15|
|振幅1・最大EQ|1.89e−11|1.91e−6|9.73e−10|
|振幅1e5・EQなし|7.28e−11|7.63e−6|3.89e−9|
|振幅1e5・最大EQ|1.92e−6|9.77e−4|3.94e−7|

最大観測出力1.76e8の条件で4 channel-sampleだけf32 peak誤差が1e−4を超えたが、全64条件のf64/f32 absolute RMSは1e−4以下で、今回のRMS精度条件を通過した。当初追加したpeakによる保留判断は訂正する。単発peakは診断情報とし、性能を別に評価する候補として保持する。

各方式64条件・121632000 stereo frame。4sample rate（44.1/48/96/192kHz）、入力振幅1/1e5、最大Gain EQ+Masterの有無を網羅した。EQは全帯域+18dB、Mid Q=10、Master+12dB。FTZ/DAZを有効化。前後それぞれの独立した状態から同じ信号を処理し、f64出力およびf32変換後のpeak/RMSを保存した。各候補の既存Reverb4テストも合格した。

全ソースhash・binary hash・compiler flagsは測定情報、各条件の結果はrate別CSVにある。再現ソースの引数はsample rate。差分は固定main d937f28へ適用する。

## 再現資料

- [全測定値・環境・ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/measurements.json)。
- [effects-c23-before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/effects-c23-before.patch)。
- [E62-reverb-balanced-audio-candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/E62-reverb-balanced-audio-candidate.patch)。
- [reverb-balanced-audio-check.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/reverb-balanced-audio-check.rs)。
- [build-reverb-arithmetic.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/build-reverb-arithmetic.py)。
- [run-reverb-arithmetic-audio.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/run-reverb-arithmetic-audio.py)。
- [summarize-reverb-arithmetic.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/summarize-reverb-arithmetic.py)。
- [effects-e62-reverb-balanced-44100-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/effects-e62-reverb-balanced-44100-audio.csv)。
- [effects-e62-reverb-balanced-48000-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/effects-e62-reverb-balanced-48000-audio.csv)。
- [effects-e62-reverb-balanced-96000-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/effects-e62-reverb-balanced-96000-audio.csv)。
- [effects-e62-reverb-balanced-192000-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/effects-e62-reverb-balanced-192000-audio.csv)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E62-reverb-balanced-audio/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
