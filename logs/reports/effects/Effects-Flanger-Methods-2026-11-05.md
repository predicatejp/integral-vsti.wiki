# Flangerの方式

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

Flangerは短い遅延音と原音を混ぜ、周波数に規則的な山と谷を作る。固定時間なら `H(ω)=(1-m)+m s exp(-jωD)`（sはWetの符号）。Dを動かすとnotchも動く。今回の主条件は中心2.5ms、幅±2ms、rate0.25Hz、mix50%、feedback+0.7で、補間方法を同じ条件で替える。[SmithのFlanging](https://www.dsprelated.com/freebooks/pasp/Flanging.html)

feedbackを別係数gで入れるとWetは `F(z)/(1-gF(z))` となり、混合出力は `(1-m)+m s F(z)/(1-gF(z))`。sを変える操作とgを変える操作は異なり、どちらも単に「位相反転」とまとめない。正負feedbackは共鳴の並びを変え、Wetの負符号はDryとの打消し位置を変える。

| 方式 | Dry | Wet | 比較する点 |
|---|---|---|---|
| 通常Flanger | 現在の入力 | 0.5〜4.5ms | moving notch、feedbackの強さ、補間による色付け |
| through-zero | 固定5ms遅延 | 17 samples〜約10ms | Dryに対する相対遅延が正負を跨ぐ、追加latency |

through-zeroでWetがDryより早い区間は、未来の入力を読む実装ではない。Dryを遅らせて、両経路を過去のサンプルで構成する。試作ではWetの最小遅延を17 samplesに保ち、feedbackの代数ループを避ける。48kHzではDryに240 samples（5ms）が加わる。WetがDryと同じ時刻を参照する交点は全方式で残る。

正のWetを50%混ぜ、feedbackなしで相対遅延が0なら原音へ戻る。負のWetなら同じ条件で打ち消す。feedbackがあるとloopの過去音も出るため、この単純な完全一致/完全相殺とは異なる。through-zeroを評価する際は両条件を分ける。

[補間](Effects-Delay-Interpolation-Methods-2026-11-05) · [比較](Effects-Flanger-Comparison-2026-11-05) · [参考資料](Effects-Flanger-References-2026-11-05)
