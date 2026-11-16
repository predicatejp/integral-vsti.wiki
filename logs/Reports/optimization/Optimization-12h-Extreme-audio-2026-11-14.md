# 大振幅とfloat32出力の誤差

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)／[通常・追加波形比較](Optimization-12h-Audio-2026-11-14)

## 改善すべき課題

近似式や計算順の変更は、通常音量で十分小さい差でも、強い共振を含む大振幅信号ではfloat32への丸め境界をまたぐ可能性がある。係数の精度、出力の最大誤差、誤差RMSを分けて確認した。

音声誤差の目標は−80 dBFS（振幅1を0 dBFSとした1e−4）。判定は各条件・各チャンネルの絶対誤差RMSとし、ピーク差は別途記録する。初期調査で追加したピーク上限は採用条件から外した。以下の条件では全候補がRMS条件を通過した。判定方針の訂正と再評価は[精度基準](Optimization-12h-Precision-policy-2026-11-14)を参照。

## 音源全体の条件

- main `d937f28`を固定基準とし、44.1／48／96 kHz、127 samples/block、3秒を比較。時刻・位相・ゲインの補正は行わない。
- 同位相の32 Voice、3台のSine、各OscとMasterを+12 dB、ノート127＋800 cent、Q=10。LP2／HP2／BP2を固定、または29 sample周期でCutoffを切り替える。
- F1bは上記18条件。C09／C10はLP2のAttack=100ms／10000msを加えた24条件。音声のピークは条件によって約+100 dBFSとなる数値境界試験である。
- F1bは近似プリワープ、C09は元のプリワープ＋変更したエンベロープ計算順、C10は両方の計算順をmainへ戻した統合候補。その他の変更・ソースhashは結果JSONと各実験ページに記録する。

## 結果

![大振幅での誤差比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/extreme-errors.svg)

exactは全サンプルの数値差0。図の−330 dBFSは表示上の下端。各列は条件群内の最大値であり、必ずしも同一条件で発生した値ではない。

| 候補 | 条件数 | ピーク条件を超えた条件 | f64最大差 | f32最大差 | f32誤差RMS最大 |
| --- | ---: | ---: | ---: | ---: | ---: |
| [F1b](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/voice-prewarp-coherent.json) | 18 | 12 | 8.87753231e-07 | 0.0078125 | 6.23915353e-05 |
| [C09](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/voice-c09-coherent.json) | 24 | 1 | 3.31783667e-09 | 0.0078125 | 2.14788047e-05 |
| [C10](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/voice-c10-coherent.json) | 24 | 0 | 0 | 0 | 0 |

F1bでは44.1／48 kHzの12条件でfloat32のピーク差が0.0078125となった。C09では44.1 kHz・Attack=100msの1ステレオフレームだけが同じ差を生んだ。C10は24条件すべてでf64・f32とも数値差0だった。

float32では65536〜131072の範囲で隣接値の間隔が0.0078125となる。f64の微小差が丸め境界をまたぐと、この1段分の差として現れる。この試験は高出力時の丸め感度を示しており、通常音量における可聴ノイズを示すものではない。

## EQ単体の近似プリワープ

E24は同じ近似をEQへ適用した候補。44.1／48／96／192 kHz、固定設定・高周波固定・29 sampleごとの設定跳躍・Mid周波数連続掃引の4方式、入力倍率1／128／1024を組み合わせた48条件。各2秒、合計18,244,800 channel-samplesを比較した。3帯域Gain=+18 dB、Mid Q=10を基本とし、跳躍条件では設定範囲の端点へ切り替える。入力は997／3751／1601 Hzの正弦波の組合せ。

| 入力倍率 | 条件数 | f32ピーク超過条件 | f64最大差 | f32最大差 | f32誤差RMS最大 |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 16 | 0 | 4.03161948e-11 | 9.53674316e-07 | 2.27096927e-09 |
| 128 | 16 | 1 | 5.16047294e-09 | 0.000122070312 | 2.90684067e-07 |
| 1024 | 16 | 1 | 4.12837835e-08 | 0.0009765625 | 2.32547253e-06 |

全出力は有限値。入力倍率128／1024ではそれぞれ1 channel-sampleがピーク条件を超え、RMSは全条件で目標以下だった。この結果だけを理由に近似プリワープを除外しない。E76では最終候補への移植とLimiterを含む96条件でRMS基準を満たしたが、LinuxのEQ連続変更が1.267ns悪化したため採用しない。EnvelopeとSVFの式については[V65](Optimization-12h-V65-math-compressor-boundary-2026-11-14)の下流Compressor検査でRMS上限を超えたため元式を維持する。

- [全48条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/effects-e24-eq-prewarp-audio.json)／[ソース・コンパイラ・バイナリの検証情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/effects-e24-eq-prewarp-audio.metadata.json)。

## 再現資料

音源検査は下記standard.rsとaudio-main.rsを組み合わせ、共通のbuild-audio.pyで双方を作成し、check.pyとmanifest.jsonで照合する。EQは固定mainからbefore／afterディレクトリを作り、対応patchを適用する。EQ probeの.txt拡張子を外し、`rustc --edition=2024 -O eq-prewarp-check.rs`で構築する。公開用probeはimport先だけ相対パスへ変更した。元probeのhashはmetadata、公開用のhashは下記一覧で区別する。

- [eq-after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/eq-after.patch)（40.5 KiB）。
- [eq-before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/eq-before.patch)（39.8 KiB）。
- [eq-prewarp-check.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/eq-prewarp-check.rs.txt)（2.2 KiB）。
- [harness-coherent-attack-audio-main.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/harness-coherent-attack-audio-main.rs.txt)（2.4 KiB）。
- [harness-coherent-attack-check.py.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/harness-coherent-attack-check.py.txt)（4.1 KiB）。
- [harness-coherent-attack-standard.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/harness-coherent-attack-standard.rs.txt)（23.6 KiB）。
- [harness-coherent-audio-main.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/harness-coherent-audio-main.rs.txt)（2.2 KiB）。
- [harness-coherent-check.py.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/harness-coherent-check.py.txt)（4.1 KiB）。
- [harness-coherent-standard.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/harness-coherent-standard.rs.txt)（23.6 KiB）。
- [reproduction-sha256.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/extreme-audio/reproduction-sha256.json)（0.9 KiB）。
