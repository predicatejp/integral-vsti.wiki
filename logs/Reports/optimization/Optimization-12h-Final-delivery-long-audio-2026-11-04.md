# 最終採用版の96 kHz・60分連続差分検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

最終採用版`4aa7f97eb39324644ef9dd13d0eba16ff00f8f51`を基準`27ecc45e105abaab7497e26146ca5a6d0c68dce4`と直接比較した。96kHzで60分相当、345,600,000ステレオframe（691,200,000チャンネルサンプル）の全点を照合し、最大絶対差はfloat64で7.10543e-15、float32変換後で1.81899e-12だった。両精度とも目標0.001（−60dBFS）未満で、非有限出力は発生しなかった。

[[logs/assets/optimization-12h-2026-11-04/Final-delivery-long-audio/audio-long-96k/error.png|alt=1秒ごとのf64最大絶対差]]

| 指標 | 結果 |
|---|---:|
|最大絶対差 f64|7.1054273576e-15|
|最大絶対差 f32|1.81898940355e-12|
|誤差RMS|8.21683969678e-17|
|比較元RMS|12.513741712|
|f64最大差のsample|99938092（右、約17.350分）|

この試験は採用中心版`4b310e3`の既存60分試験と同じharness・固定seed・演奏条件を使い、R61追加後の最終コミットを1回だけ検証した。旧版の資料を保持し、今回の直接比較結果と区別する。

## 演奏・設定


1つの音源を連続処理し、30秒ごとの120区間で設定を変えた。波形5種、Unison1/3/7、Detune0/9/25/100cent、Polyphony1/4/8/16/32、Filter7種、Q0.5/1/3/10、Phase3種、3Oscの消音から+12dB、Tune−2400〜2400cent、Mod0〜200%、Clipper3種、Gain0〜48dB、Mix0/25/100%を含む。AHDSRの時間は0〜10000msを含め、音量用とCutoff用の履歴を継続した。

各区間ではCutoff/Resonance/Amount/Pan/Mod/Gain/Mixのいずれかを127sampleごとに3秒周期の三角形で変えた。9973sampleごとにランダムな音高・velocityでNote Onを送り、その周期の5000sample位置で過去IDへNote Offを送った。601秒ごとにstopした。新実装の最大32sample系列は、全ての設定・ノート・停止境界で区切っている。

元実装は1sample生成、最終実装は系列生成で比較した。初期RNGシードだけを一時コピー上で同じ系列へ固定し、位相用とNoise用の状態進行は実装どおりに使用した。時間合わせ・音量合わせ・正規化は行わず、float32は各DSP出力の変換後に比較した。測定対象は数値の差であり、実行時間の性能指標とは分けて扱う。

## 再現資料

[結果JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-long-audio/audio-long-96k/result.json)・[毎秒の誤差CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-long-audio/audio-long-96k/error.csv)・[最大差の設定とサンプル](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-long-audio/audio-long-96k/worst.txt)・[ソース/コンパイラー/seed情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-long-audio/audio-long-96k/metadata.json)を保存した。[再現コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-long-audio/final2-long-audio-reproduction.tar.gz)には最終src差分、同じ比較プログラム、ビルド手順、図生成コードを収録した。

比較はCPU8に固定しRust1.99.1、最適化3・codegen-units16で実行した。harness SHA256は`ea2b64dcdf1a8390e63daadc4f3b2cffd408621b4c272b73cc9fe4a42c8afe7d`、archive SHA256は`6b530653b64708323f1ed53bcd386a9265dbdd9597c4decfc44a901b2c0b81cd`。
