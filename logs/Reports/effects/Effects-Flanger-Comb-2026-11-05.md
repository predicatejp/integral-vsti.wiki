# DM08：combの極性・feedback・through-zero

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

Wetの符号とfeedbackの符号は異なる効果を持つ。through-zeroはDryにも固定遅延を置き、Wetの相対遅延を正負に跨がせる方式である。遅延0付近の打消しとhost latencyを一緒に評価する。

[[logs/assets/effects-2026-11-05/delay_modulation/results/flanger-comb/fixed-comb.png|alt=固定combの周波数応答]]

固定応答は48 kHz、0.5/2.5/4.5 ms＋0.37 sample、feedback −0.7/0/＋0.7、Wet符号±、4補間（linear/Lagrange3/sinc32/allpass1）の72条件。32768-sample impulseから65536点FFTを求めた。図は遅延120.37 samples、Mix 50%。

feedback 0で負のWetにすると、正のWetの山と谷が入れ替わる。feedbackを加える場合の式は `(1−Mix)+Mix×sign×F/(1−gF)` である。Wetの符号を変えても分母はそのままで、feedbackの符号変更とは同じ操作にならない。補間器の高域振幅・位相もcombの深さと位置へ現れる。

## 動く遅延とthrough-zero

[[logs/assets/effects-2026-11-05/delay_modulation/results/flanger-comb/through-zero-crossing.png|alt=through-zeroの打消し]]

mono noiseを8秒入力し、次の2構成、符号±、feedback 0/＋0.7、4補間の32条件を比較した。

| 構成 | Dry | Wet中心 | Wet深さ | LFO |
|---|---:|---:|---:|---:|
| 通常 | 0 ms | 2.5 ms | 2 ms | 0.25 Hz |
| through-zero | 5 ms | 5 ms | 223 samples＝約4.646 ms | 0.25 Hz |

through-zeroはWetを17〜463 samplesで動かす。Dryより早い側も遅い側も過去のサンプルから生成し、未来を参照しない。Dryの240 samplesは追加latencyとなる。

図はfeedback 0、Mix 50%、Lagrange3。負のWetでは相対遅延0で強く打ち消し、正なら同じ入力へ戻る。2秒の交点そのもののsampleは全4補間で絶対値1.39×10⁻¹⁰以下となった。有限の2 ms RMS窓には交点前後も含まれるので、図の谷は必ずしも0まで下がらない。feedbackありでは遅延線へ戻った過去の音も混じるため、同じ完全相殺を期待しない。

聴取：[通常Flanger・負Wet](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/flanger-comb/regular_s-1_g0_lagrange3.wav)、[through-zero・負Wet](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/flanger-comb/through-zero_s-1_g0_lagrange3.wav)。共通0.8倍、48 kHz・16-bit stereo、4秒。入力はmono noise、feedback 0。

再現：`analysis/flanger_comb.py`、`analysis/modulation_probe.rs`。[全104条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/flanger-comb/metrics.json)、[固定応答](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/flanger-comb/fixed-responses.npz)。

[方式の式](Effects-Flanger-Methods-2026-11-05) · [CPUとlatency](Effects-Delay-Performance-2026-11-05) · [Flangerの一覧](Effects-Flanger-2026-11-05)
