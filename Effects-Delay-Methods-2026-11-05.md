# Delayの方式

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

同じ「Delay」でも、繰返しのつながりと時間変更時の振舞いを別に選ぶ必要がある。ここでは素のfeedback delay、左右を往復するping-pong、Time変更時の3方式を比較する。

## 基本構造

過去のループ入力を読む値を `r[n]=delay_D{u}[n]` とし、`u[n]=x[n]+g r[n]`、`y[n]=(1-m)x[n]+m r[n]` とした。xは入力、gはfeedback、mはMixである。固定の純遅延ならWet伝達関数は `z^(-D)/(1-g z^(-D))`。0<|g|<1の場合、同じ帯域の振幅は1周ごとに|g|倍となり、理想T60は `-3 D/log10(|g|)` 秒になる（ここでDは秒）。g=0では帰還による繰返しを伴わない遅延音になる。

小数遅延の補間器をF(z)と書くと `F(z)/(1-gF(z))` となる。したがって、補間器の振幅減衰も各周回で累積する。小さい1回分の差を「遅延線を通るだけ」として無視できない。[補間の方式](Effects-Delay-Interpolation-Methods-2026-11-05)

Stereo feedbackは左右独立。Ping-pongは遅延読出し後に左右を交換して戻す。片側からのimpulseなら、繰返しのたびに反対側へ移る。これはmono化してから左右へ交互に出す方式とは異なり、stereo入力の情報を保持する。

## Timeを変える方式

| 方式 | 実装 | 主な交換条件 |
|---|---|---|
| 即時切替 | 次のsampleから別位置を読む | CPUが小さく応答が速いが、波形の連続性を保たない |
| read-head移動 | 現在の遅延から目標へ20/50msの線形ramp | 波形の読出し位置を滑らかに動かすため、音程も動く |
| 2-head crossfade | 古い時間と新しい時間を同時に読み20/50msで線形混合 | 読出し速度を変えない一方、2経路の干渉と移行中の二重読出しがある |

連続時間の `y(t)=x(t-D(t))` にsinusoidを代入すると、瞬時周波数は `f_out=f_in(1-dD/dt)`。例えば遅延を50ms増やす動作を50msの直線rampで行うと、その間の読出し時刻は停止する。滑らかさだけではTime操作の音楽的な適切さを決められない。

crossfadeの重みはaと1−aで、同じ音が完全相関の場合のgainを一定にする。二つの音が逆相なら打消しも起こる。equal-power crossfadeなら非相関音の平均powerを扱いやすいが、相関時のgainが上がるため、今回の同一条件比較は線形へ固定する。

今回の試作ではcrossfade中の再指定を最新targetとして保留し、現在のfade終了後に次のfadeを始める。rampは現在位置から新しいtargetへ移行し直す。目標追従時間も方式の結果として記録する。feedbackへ戻すのは二つのtapを混ぜたWetであり、別々のfeedback loopを二つ持つ構成ではない。allpassの新tap履歴はfade開始時にゼロから充填する。

静的な整数DelayはDryを遅らせる必要がなく、hostへの追加latencyは0とできる。Wetの125/375/750msは効果そのものの時間である。低遅延の補間器やthrough-zeroなど別の構造に必要なlatencyと混同しない。

[比較](Effects-Delay-Comparison-2026-11-05) · [参考資料](Effects-Delay-References-2026-11-05)
