# E58: Distortion Gain換算と後段EQの丸め誤差

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

Gainの10^(dB/20)をexpまたはexp2で計算したときの音声誤差を調べた。これは**精度実験**で、時間のグラフではない。[数学関数の速度比較](Optimization-12h-E57-compressor-math-2026-11-14)と[exp2の標準速度試験](Optimization-12h-E55-drive-exp2-2026-11-14)は独立した資料である。

![Gain換算の誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/effects-e58-drive-exp-eq-audio.svg)

Soft/Hard、振幅0〜1e5、入力・Gain変化を各方式144条件288万frameで比較した。さらにSoft→最大Gain EQ→Masterを2方式合計24条件480万frameで検証した。後者は4sample rate（44.1/48/96/192kHz）×3つのEQ形状×2方式、Gainを0〜48dBへ連続変更。EQは全帯域+18dB、Mid Q=10、Master+12dB。resetも通した。

|方式|f64最大絶対誤差|f32最大絶対誤差|最大f32 RMS誤差|f32誤差1e−4超のchannel-sample数|
|---|---:|---:|---:|---:|
|exp|2.163e−6|2.441e−4|5.544e−7|13|
|exp2|1.949e−6|2.441e−4|5.131e−7|12|

最大観測出力は2304（約+67.3dBFS）。両方式とも、測定した全条件でabsolute error RMSが1e−4（−80dBFS）以下となり、今回のRMS精度条件を通過した。f32の単発peakが1ULPだけ1e−4を超えることは診断情報として残すが、RMS不合格の理由とはしない。当初追加したpeakによる保留判断は、このRMS基準で訂正する。expの標準DSP性能は別の評価項目であり、精度通過だけを採用根拠にはしない。

元ソース・コンパイラ・binary SHA、全CSVのSHAは測定情報に保存した。ソース差分は固定main d937f28へ適用する。

## 再現資料

- [全測定値・環境・ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/measurements.json)。
- [effects-c23-before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/effects-c23-before.patch)。
- [E58-drive-exp-audio-candidate.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/E58-drive-exp-audio-candidate.patch)。
- [distortion-gain-exp-check.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/distortion-gain-exp-check.rs)。
- [distortion-gain-eq-check.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/distortion-gain-eq-check.rs)。
- [plot-drive-gain-eq.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/plot-drive-gain-eq.py)。
- [effects-e58-drive-exp-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/effects-e58-drive-exp-audio.csv)。
- [effects-e58-drive-exp-eq-audio.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/effects-e58-drive-exp-eq-audio.csv)。
- [effects-e58-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/effects-e58-summary.json)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E58-drive-exp-audio/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
