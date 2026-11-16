# E64: Windows Phaserの指数換算と誤差

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

Windowsのexp2がexpより遅いという数学関数比較を受け、Phaserが64sampleごとに行う音程倍率の換算を調べた。Windowsだけexp2(x)をexp(x×ln2)へ置き換え、Linuxは従来式を維持する。これは**音声精度実験**で、DSP速度測定は行っていない。

![Phaser指数換算の精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/effects-e64-phaser-exp-audio.svg)

4sample rate（44.1/48/96/192kHz）×入力振幅1/1e5×EQ有無、16条件320万frameを各OSで比較した。Phaser全設定を97sampleごとに更新し、Feedbackは±0.95、resetも通す。最大EQは全帯域+18dB、Q=10、Master+12dB。Windows MSVCの静的CRTをWine11で実行し、FTZ/DAZを有効化した。

|入力と後段|f64 peak誤差|f32 peak誤差|最大f32 RMS誤差|
|---|---:|---:|---:|
|振幅1・EQなし|2.44e−12|2.91e−11|4.60e−14|
|振幅1・最大EQ|7.46e−10|0|0|
|振幅1e5・EQなし|2.43e−7|9.77e−4|1.54e−6|
|振幅1e5・最大EQ|7.32e−5|0.5|8.84e−4|

Linuxは全条件でbit一致。Windowsの通常振幅では十分小さい差だが、最大観測出力1.05e9の条件でf32 RMSも1e−4を超えた。64sampleに1回の数学関数を置換する利益上限は小さく、この案は不採用とした。係数だけの誤差ではなく、帰還状態と後段EQを通した値で判断した。

基準C23 `6ffe564`、候補`e8f09b2`。全ソース・binary hash、コンパイラflagsは測定情報にある。ソース差分は固定main d937f28へ適用する。

## 再現資料

- [全測定値・環境・ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/measurements.json)。
- [effects-c23-before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/effects-c23-before.patch)。
- [E64-phaser-exp-audio-candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/E64-phaser-exp-audio-candidate.patch)。
- [phaser-exp-audio-check.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/phaser-exp-audio-check.rs)。
- [build-phaser-exp-audio.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/build-phaser-exp-audio.py)。
- [run-phaser-exp-audio.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/run-phaser-exp-audio.py)。
- [prepare-phaser-exp-report.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/prepare-phaser-exp-report.py)。
- [effects-e64-phaser-exp-linux-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/effects-e64-phaser-exp-linux-audio.csv)。
- [effects-e64-phaser-exp-windows-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/effects-e64-phaser-exp-windows-audio.csv)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E64-phaser-exp-audio/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
