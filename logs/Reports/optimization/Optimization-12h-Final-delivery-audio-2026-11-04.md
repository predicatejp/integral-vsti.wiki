# 最終配布版の音声直接比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

最終版 `4aa7f97` と変更前 `27ecc45` を直接比較した。105条件・90,288,000チャンネルサンプルの最大絶対誤差はfloat64で2.13163e-14、float32変換後で1.42109e-14だった。全条件で目標0.001（−60 dBFS）未満を満たした。 時間合わせ・振幅合わせ・ピーク正規化をせず、同じ時刻の左右サンプルを比較した。

[[logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-precision-summary.png|alt=最終配布版の絶対誤差]]

| 群 | 条件数 | bit一致条件 | 最大絶対差 f64 | 最大絶対差 f32 | 比較元の最大ピーク |
|---|---:|---:|---:|---:|---:|
|通常演奏|69|66|5.55112e-17|0|2.80978|
|急速な設定変化|12|0|2.13163e-14|1.42109e-14|3708.52|
|可変長区間|9|0|7.10543e-15|7.10543e-15|582.362|
|同位相・高ゲインAttack|15|15|0|0|107586|

±0の符号差は合計0。絶対誤差0.001以上のサンプルはfloat64で0、float32で0。float32は双方の最終DSP出力をfloat32へ変換してから比較した。

## 同じ条件での再比較

通常演奏は固定した23条件×44.1/48/96 kHz、各6秒、256sample系列。急変は32Voice・7Unison・3Osc・Mod・Filter/Clipper切替・毎sample automation・0msを含むAHDSR変更・Noise・停止/再開を含む4条件×3rate、各6秒。可変長はPhase3種×3rate、1/2/7/31/32/33/127sample区間で波形・Mod・Filter・Clipper・消音/復帰・ノート・停止を切り替え、各6秒比較した。

同位相条件は32Voice、3OscのSine/Tune0、Osc各VolとMaster+12dB、LP2/Q10/Cutoff0cent、PhaseZero、Attack10000ms。MIDI16/36/69/96/127の5音高（127だけtuning+800cent）×3rate、12秒、127sample系列で比較した。

入力fixture・初期seedの扱い・sample数は採用中心版の105条件から変えず、全4群のハーネスSHA256が旧記録と一致することを事前に確認した。急変と可変長だけは一時コピーの初期RNGシードを両側で同じ系列へ固定し、PRNGアルゴリズムとDSP更新は実装どおり使用した。性能測定終了後にCPU4で順次実行した数値検証である。

Envelope単体の576境界条件・900万サンプルのイベント照合は[採用中心版の独立試験](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-Final-audio-2026-11-04)に記録されている。R61による停止済みVoice省略は、このページの最終版との直接比較に反映されている。

## 再現資料

[再現コード・全src差分・結果一式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/final2-audio-reproduction.tar.gz)から、固定基準 `27ecc45e105abaab7497e26146ca5a6d0c68dce4` に最終src差分を適用して再実行できる。各音声JSONに前後のcommit・src SHA・harness SHA・binary SHAを保存し、[実行metadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-execution.json)にコンパイラー、CPU affinity、実行日時と所要時間を保持した。

[固定計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-reproduction/audio-validation-plan.json) / [集約JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-precision-summary.json) / [実行手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-reproduction/README.md.txt) / [ファイル指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-preservation-manifest.json)

| 群 | 全JSON | f64誤差図 | f32誤差図 | 最悪区間 | 実行ログ |
|---|---|---|---|---|---|
|通常演奏|[値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-standard/audio.json)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-standard/absolute-error.png)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-standard/absolute-error-f32.png)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-standard/worst-error.png)|[ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-standard.log)|
|急速な設定変化|[値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-stress/audio.json)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-stress/absolute-error.png)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-stress/absolute-error-f32.png)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-stress/worst-error.png)|[ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-stress.log)|
|可変長区間|[値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-variable-block/audio.json)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-variable-block/absolute-error.png)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-variable-block/absolute-error-f32.png)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-variable-block/worst-error.png)|[ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-variable-block.log)|
|同位相・高ゲインAttack|[値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-coherent-attack/audio.json)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-coherent-attack/absolute-error.png)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-coherent-attack/absolute-error-f32.png)|[図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-coherent-attack/worst-error.png)|[ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-delivery-audio/audio-coherent-attack.log)|
