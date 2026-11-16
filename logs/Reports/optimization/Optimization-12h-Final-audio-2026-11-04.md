# 最終実装の音声精度検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

このページは採用中心版 `4b310e3` の比較記録である。最終配布版 `4aa7f97` で追加した停止済みVoiceの省略は、[R61の独立差分比較](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-R61-post-release-cold-2026-11-04)に出力・全状態の一致検証を記録した。比較対象のコミットと測定データは各試験ごとに保持する。

変更前`27ecc45`と採用中心版`4b310e3`を比較した。105条件・90,288,000チャンネルサンプルの最大絶対誤差はfloat64で2.13×10⁻¹⁴、float32変換後で1.42×10⁻¹⁴となり、全条件で目標0.001（−60 dBFS）未満だった。時間合わせ・振幅合わせ・ピーク正規化は行わず、同じ時刻のサンプルを直接比較した。

[[logs/assets/optimization-12h-2026-11-04/Final-audio/audio-precision-summary.png|alt=最終誤差の集約]]

| 群 | 条件数 | bit一致条件 | 最大絶対差 f64 | 最大絶対差 f32 | 比較元の最大ピーク |
|---|---:|---:|---:|---:|---:|
|通常演奏|69|66|5.55112e-17|0|2.80978|
|急速な設定変化|12|0|2.13163e-14|1.42109e-14|3708.52|
|可変長区間|9|0|7.10543e-15|7.10543e-15|582.362|
|同位相・高ゲインAttack|15|15|0|0|107586|

全群で±0の符号差は0。float32は、双方の最終DSP出力をfloat32へ変換した後の比較である。絶対誤差0.001以上のサンプルは両精度とも0。

## 条件

通常演奏は固定した23条件×44.1/48/96 kHz、各6秒。急変は32Voice・7Unison・3Osc・Mod・Filter/Clipper切替・毎sample automation・0msを含むAHDSR変更・Noise・停止/再開を含む4条件×3rate、各6秒。可変長はPhase3種×3rate、1/2/7/31/32/33/127sample区間で波形・Mod・Filter・Clipper・消音/復帰・ノート・停止を切り替え、各6秒比較した。

同位相条件は32Voice、3OscのSine/Tune0、Osc各VolとMaster+12dB、LP2/Q10/Cutoff0cent、PhaseZero、Attack10000ms。MIDI16/36/69/96/127の5音高（127だけtuning+800cent）×3rate、12秒、127sample系列で比較した。最大ピーク107586.10の条件もfloat64/float32ともbit一致だった。

急変と可変長では、一時コピーの初期RNGシードだけを両側同じ系列へ固定した。PRNGアルゴリズムとDSPの更新処理は実装どおりに使用した。

## Envelopeの独立照合

44,100 / 44,100.1 / 44,100.5 / 48,000 / 48,000.1 / 96,000 Hzの6rateで、1/2/3/10/100/441/480/960sampleの段境界を時間値へ換算し、その値・next_down・next_upを使った。0msのHold/Decay、極短Decay、段途中Note Offを含む4設定、計576条件で出力bit・float32 bit・active状態が全て一致した。

さらに同じ6rate×5設定×300,000sample＝900万sampleで、同位置の1〜5個のNote On/Off/Stop、29sampleごとまたは毎sampleの設定変更、±0・subnormal・epsilon・1e−14msの時間、±0/1のpeakとsustain、10000ms、途中rate変更を走査した。出力bit・float32 bit・active状態は全て一致した。

## 再現資料

[再現ソースと手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-audio/final-audio-reproduction.tar.gz)に固定fixture、追加harness、最終src差分、集計コードを収録した。通常・急変・可変長・高ゲインの各ディレクトリに全条件のaudio.jsonと誤差図を、Envelopeの各ディレクトリに全行CSVとJSONを保存している。入力は既存VST3パラメーターの範囲に沿い、Envelope境界の独立試験ではUI量子化を経ず有限の実単位を設定した。

[集約JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-audio/audio-precision-summary.json) / [通常](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-audio/audio-standard/audio.json) / [急変](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-audio/audio-stress/audio.json) / [可変長](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-audio/audio-variable-block/audio.json) / [高ゲイン](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-audio/audio-coherent-attack/audio.json) / [Envelope境界](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-audio/audio-envelope-boundary/boundary.json) / [Envelopeイベント](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-audio/audio-envelope-events/boundary.json)
