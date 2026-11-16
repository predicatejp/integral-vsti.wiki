# Envelope・プリワープの誤差指標の再評価

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

音声波形は、今回の目標である**絶対誤差RMSが−80 dBFS以下（1e−4以下）**で判定し、ピーク誤差を別に示す。以前の追加peakゲートによる判定を保存済みデータから監査した。基準波形は全件mainの`d937f28ad00e755a1aefd7c0c01dd967464a630a`。参照RMSで除した相対値への置換や、波形の正規化は行っていない。

![絶対誤差RMSの再評価](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V64-rms-policy-audit/voice-rms-policy-audit.svg)

| 比較 | 条件数 | f64最大RMS（dBFS） | f32出力最大RMS（dBFS） | f32最大peak（dBFS） | 旧peak超過 | RMS超過 |
|---|---:|---:|---:|---:|---:|---:|
| Envelope傾き・追加条件 | 348 | -227.85 | -233.45 | -174.60 | 0 | 0 |
| Envelope傾き・高振幅条件 | 24 | -184.52 | -93.36 | -42.14 | 1 | 0 |
| Envelope元式へ戻した対照 | 24 | 0（完全一致） | 0（完全一致） | 0（完全一致） | 0 | 0 |
| プリワープ9段有理式・追加条件 | 348 | -206.66 | -160.81 | -108.37 | 0 | 0 |
| プリワープ5/9段有理式・高振幅条件 | 18 | -124.09 | -84.10 | -42.14 | 12 | 0 |
| Windows cutoff exp・高振幅条件 | 144 | -163.51 | -105.40 | -54.19 | 2 | 0 |

保存された上記比較では、**絶対RMSも超えた条件は0件**だった。F1b・C09・M2の旧不合格はpeakだけによるものである。高振幅条件では参照信号が約+100 dBFSまで増幅され、f64の小差がf32への丸め境界を越えると、少数点に大きい絶対差が現れる。RMSとpeakは別々の意味を持つ指標として示す。

C09は元のtanを使用しEnvelopeの傾き変更を含む統合版、C10はそこからEnvelopeを元式へ戻した対照版である。C09の高振幅24条件で生じた最大f32 RMSは−93.36 dBFS、C10は全24条件で完全一致だった。E1b単独の追加348条件も目標を満たしている。

有理式F1の追加348条件とF1bの高振幅18条件は実装が異なるため、1つの試験集合へ混ぜて集計していない。これらは音声誤差の再評価であり、各実装の速度・複雑さ・統合後の結果は個別の性能実験で判断する。

## 最大値の条件と出典

- **Envelope傾き・追加条件**：候補`e228892bc87d2f94b50a2bf397dca5b1126defe9`、f32 RMS最大`filter-4-q10-n24` / 96000 Hz、2.12544326013e-12。記録`envelope-stress-audio.json`、SHA-256 `5ff520adc2e1aa70b28d081e00828b33268b70c55103645aac5976d1e7c79692`。
- **Envelope傾き・高振幅条件**：候補`35565996c789b326635a6fec7ac0af038726d84d`、f32 RMS最大`lp2-fixed-attack-100ms` / 44100 Hz、2.14788046574e-05。記録`voice-c09-coherent.json`、SHA-256 `e168a7a9e069c10e0f9a7258d1cd8d202192e1c36566fc793117e4cfd74174c6`。
- **Envelope元式へ戻した対照**：候補`e3f05fc0742ae0722344400e2a175a127baff09e`、f32 RMS最大`lp2-fixed` / 44100 Hz、0。記録`voice-c10-coherent.json`、SHA-256 `04740334d7fcb26d7919dc5caa7167958cf0f0172d9e0a6fec22bae5c2f918bd`。
- **プリワープ9段有理式・追加条件**：候補`bd444e774f19354d24ae843fbe4c23ecb69b2c1d`、f32 RMS最大`envelope-0` / 44100 Hz、9.1058658519e-09。記録`prewarp-stress-audio.json`、SHA-256 `96f99a619c252cc5b65272603890b38d7a529cc82f0b6c72f04008af14208339`。
- **プリワープ5/9段有理式・高振幅条件**：候補`29eda1570d1d843da424137b726b3dfc4b99e0cf`、f32 RMS最大`hp2-fixed` / 44100 Hz、6.23915352759e-05。記録`voice-prewarp-coherent.json`、SHA-256 `540d8a83846b1608dd2ea38340247f57f43dc2fe746ff239555ac61ec54c969b`。
- **Windows cutoff exp・高振幅条件**：候補`c3c811bdc28ce348f9aa6a90c4ffcb990ee20f80`、f32 RMS最大`hp2-fixed-amount0.001` / 44100 Hz、5.36970116434e-06。記録`cutoff-exp-windows-coherent.json`、SHA-256 `bbfde6dca567717fbbc34d619c11d7888c972d324aecc0a19018381752ee520a`。

上表のRMSは旧記録にある左右結合値である。チャンネル別RMSは結合RMSの√2倍以下なので、最大6.23915e−5から求まる上限8.82349e−5も1e−4未満となり、各チャンネルの条件も満たす。最終統合版はチャンネル別RMSを直接記録する。

後段にCompressorを接続した新しい境界検査では、E1b・F1bとも別途RMS超過の反例が見つかった。この表は保存済みの比較条件における指標監査であり、近似式の最終採用を意味しない。

元JSONの`passed`と`peak_limit`は初回の判定記録として保持した。再評価は`voice-rms-policy-audit.json`へ別保存し、入力ファイルのSHA-256・最大値・全超過条件を記録した。

## 再現資料

- [検証条件・全結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V64-rms-policy-audit/measurements.json)。
- [audit-voice-rms.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V64-rms-policy-audit/audit-voice-rms.py)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V64-rms-policy-audit/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
