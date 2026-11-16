# Flanger：方式を選ぶための比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

| 選択 | 変わる性質 | 比較上の注意 |
|---|---|---|
| 正 / 負のWet混合 | combの山と谷の位置 | feedbackの符号とは別のパラメーター |
| feedback量・符号 | 共振の鋭さと減衰 | 補間の振幅特性も周回ごとに作用する |
| 通常の正の遅延 | Dryを遅らせず処理できる | WetがDryを追い越す相対時間は作れない |
| through-zero | Dryより早い／遅いWetを連続して通る | Dryに固定遅延を加え、host latencyへ反映する |
| linear / Lagrange / sinc | combの高域・変調誤差 | 同じMix・feedback・軌跡で比べる |
| allpass | 固定利得は平坦 | 時間変化する整数readと状態を別に検証する |

今回の48 kHz・中心2.5 ms・深さ2 ms・0.25 Hz・feedback＋0.7・Mix 50%では、3秒burn-in確認のlinear 7.48、Lagrange3 10.07、sinc32 38.39 ns/stereo frameだった。[CPU・メモリの全表](Effects-Delay-Performance-2026-11-05)。through-zero試作はDryを5 ms遅らせ、全補間に共通なWet最小17 samplesを保つ。

allpassの「振幅平坦」は固定係数の性質である。[DM05](Effects-Delay-Allpass-State-2026-11-05)では、状態の直交化でsection energyを保存しても、整数readの時間変化と分割境界の位相差は独立に残ることを確認した。

[DM08](Effects-Flanger-Comb-2026-11-05)では固定comb 72条件と動くFlanger 32条件を比較し、Wet符号とfeedback符号の違い、およびthrough-zeroの打消しとDry latencyを図示した。[DM09](Effects-Delay-Modulation-Alias-2026-11-05)では補間と変調aliasを分離した。

[方式とcombの式](Effects-Flanger-Methods-2026-11-05) · [Flangerの一覧](Effects-Flanger-2026-11-05) · [参考資料](Effects-Flanger-References-2026-11-05)
