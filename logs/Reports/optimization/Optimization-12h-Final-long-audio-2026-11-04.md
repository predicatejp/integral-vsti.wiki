# 最終実装の96 kHz・60分連続差分検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

このページは採用中心版 `4b310e3` の比較記録である。最終配布版 `4aa7f97` で追加した停止済みVoiceの省略は、[R61の独立差分比較](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-R61-post-release-cold-2026-11-04)に出力・全状態の一致検証を記録した。比較対象のコミットと測定データは各試験ごとに保持する。

変更前`27ecc45`と採用中心版`4b310e3`を96 kHzで60分相当、345,600,000ステレオframe（691,200,000チャンネルサンプル）にわたって全点比較した。最大絶対差はfloat64で7.11×10⁻¹⁵、float32変換後で1.82×10⁻¹²、誤差RMSは8.22×10⁻¹⁷だった。両精度とも目標0.001（−60 dBFS）未満で、非有限出力も発生しなかった。

[[logs/assets/optimization-12h-2026-11-04/Final-long-audio/audio-long-96k/error.png|alt=1秒ごとの最大絶対差]]

| 指標 | 結果 |
|---|---:|
|最大絶対差 f64|7.1054273576e-15|
|最大絶対差 f32|1.81898940355e-12|
|誤差RMS|8.21683969678e-17|
|比較元RMS|12.513741712|
|f64最大差のsample|99938092（右、約17.350分）|

## 演奏・設定

1つの音源を連続処理し、30秒ごとの120区間で設定を変えた。波形5種、Unison1/3/7、Detune0/9/25/100cent、Polyphony1/4/8/16/32、Filter7種、Q0.5/1/3/10、Phase3種、3Oscの消音から+12dB、Tune−2400〜2400cent、Mod0〜200%、Clipper3種、Gain0〜48dB、Mix0/25/100%を含む。AHDSRの時間は0〜10000msを含め、音量用とCutoff用の履歴を継続した。

各区間ではCutoff/Resonance/Amount/Pan/Mod/Gain/Mixのいずれかを127sampleごとに3秒周期の三角形で変えた。9973sampleごとにランダムな音高・velocityでNote Onを送り、その周期の5000sample位置で過去IDへNote Offを送った。601秒ごとにstopした。新実装の最大32sample系列は、全ての設定・ノート・停止境界で区切っている。

元実装は1sample生成、最終実装は系列生成で比較した。初期RNGシードだけを一時コピー上で同じ系列へ固定し、位相用とNoise用の状態進行は実装どおりに使用した。時間合わせ・音量合わせ・正規化は行わず、float32は各DSP出力の変換後に比較した。測定対象は数値の差であり、実行時間の性能指標とは分けて扱う。

## 再現資料

[結果JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-long-audio/audio-long-96k/result.json)・[毎秒の誤差CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-long-audio/audio-long-96k/error.csv)・[最大差の設定とサンプル](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-long-audio/audio-long-96k/worst.txt)・[ソース/コンパイラー情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-long-audio/audio-long-96k/metadata.json)を保存した。[再現コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-long-audio/final-long-audio-reproduction.tar.gz)には最終src差分、比較プログラム、ビルド手順、図生成コードを収録した。
