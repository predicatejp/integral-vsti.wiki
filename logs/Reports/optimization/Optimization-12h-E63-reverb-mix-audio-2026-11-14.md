# E63: ReverbのMix差分形と丸め誤差

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

これは**精度実験**で、処理時間は測定していない。基準C23 `6ffe564`、候補`28ba5f8`を比較した。

![Reverb算術の精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/effects-e62-e63-reverb-arithmetic.svg)

ReverbのDry/Wet混合をinput×(1−Mix)+wet×Scale×Mixからinput+Mix×(wet×Scale−input)へ変える案。左右合計2乗算と1−Mixを省ける。Stateは増やさない。Mix=0/1/0.37と2001sample周期の連続変更を比較した。

|入力と後段|f64 peak誤差|f32 peak誤差|最大f32 RMS誤差|
|---|---:|---:|---:|
|振幅1・EQなし|8.88e−16|0|0|
|振幅1・最大EQ|3.73e−11|0|0|
|振幅1e5・EQなし|5.82e−11|0|0|
|振幅1e5・最大EQ|3.34e−6|1.22e−4|4.40e−8|

Mix=0はf64/f32ともbit一致。Mix=1はf64丸め差を生じたが、f32は全16条件で一致した。最大観測出力4.68e8、192kHz、Mix連続変更の1 channel-sampleでf32 peakが1e−4を超えたが、全64条件のf64/f32 absolute RMSは1e−4以下で、今回のRMS精度条件を通過した。当初のpeakによる保留判断は訂正し、単発peakは診断情報として残す。性能は別に評価する。

各方式64条件・121632000 stereo frame。4sample rate（44.1/48/96/192kHz）、入力振幅1/1e5、最大Gain EQ+Masterの有無を網羅した。EQは全帯域+18dB、Mid Q=10、Master+12dB。FTZ/DAZを有効化。前後それぞれの独立した状態から同じ信号を処理し、f64出力およびf32変換後のpeak/RMSを保存した。各候補の既存Reverb4テストも合格した。

全ソースhash・binary hash・compiler flagsは測定情報、各条件の結果はrate別CSVにある。再現ソースの引数はsample rate。差分は固定main d937f28へ適用する。

## 再現資料

- [全測定値・環境・ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/measurements.json)。
- [effects-c23-before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/effects-c23-before.patch)。
- [E63-reverb-mix-audio-candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/E63-reverb-mix-audio-candidate.patch)。
- [reverb-mix-audio-check.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/reverb-mix-audio-check.rs)。
- [build-reverb-arithmetic.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/build-reverb-arithmetic.py)。
- [run-reverb-arithmetic-audio.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/run-reverb-arithmetic-audio.py)。
- [summarize-reverb-arithmetic.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/summarize-reverb-arithmetic.py)。
- [effects-e63-reverb-mix-44100-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/effects-e63-reverb-mix-44100-audio.csv)。
- [effects-e63-reverb-mix-48000-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/effects-e63-reverb-mix-48000-audio.csv)。
- [effects-e63-reverb-mix-96000-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/effects-e63-reverb-mix-96000-audio.csv)。
- [effects-e63-reverb-mix-192000-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/effects-e63-reverb-mix-192000-audio.csv)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E63-reverb-mix-audio/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
