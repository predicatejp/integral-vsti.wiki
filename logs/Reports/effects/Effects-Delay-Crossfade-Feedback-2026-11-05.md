# DM14：Crossfadeの重みを帰還内で変えた場合

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

2つのread headをequal-powerで混ぜ、その同じ合成値を帰還へ戻すと、同相のheadでは一時的なloop gainが増える。単発のfadeでは増幅後に減衰したが、周期を揃えて反復する条件ではゼロ入力でも出力が成長した。

[[logs/assets/effects-2026-11-05/delay_modulation/results/crossfade-feedback/crossfade-loop.png|alt=Crossfadeと共通帰還]]

## 式と仮定

2つの固定delayからの値を`r0, r1`とし、`wet=w0*r0+w1*r1`、書込みを`v=x+g*wet`とする。今回の出力はWetだけを観測した。

| 重み | w0 | w1 | 中点で同相の合成利得 |
|---|---|---|---:|
| linear | 1−α | α | 1 |
| equal-power | cos(πα/2) | sin(πα/2) | √2 |

同相なら二乗和ではなく重みの和が出力振幅を決める。中点を固定し、正のfeedbackを使う場合、DCのloop gainはlinearで`g`、equal-powerで`g√2`となる。後者は`g>1/√2`で1を超える。有限時間のfadeと、永久に中点へ留める系を同じものとは扱わない。

この実験のtapは整数delayで、補間器もlinearである。時間ごとにαが変わってもlinear重みは非負・和1なので、過去の最大絶対値を超えて合成しない。従って`|g|<1`なら有界入力に対するsup-normの上界を置ける。負の補間係数を持つLagrange／sincへ、この根拠をそのまま適用しない。

## 測定条件

48 kHz、125／250 msの整数tap、feedback 0.6／0.9／0.95、入力は振幅0.01のDCまたは128 Hzを1秒、続く19秒はゼロ。128 Hzは両tapの遅延が整数周期となるため、同相を作る解析的な対照でもある。3秒から次の3軌跡を実行し、2重み・2入力を合わせて36条件とした。

- 単発20 ms：αを0から1へ移し、その後1を保持。
- 反復50 ms：250 msごとに0↔1を50 msで移行。
- 中点保持：20 msで0から0.5へ移し、その後0.5を保持する安定性の対照。

## 結果

128 Hz・feedback 0.95の場合：

| 軌跡 | 重み | 変更後の最大Wet | 最終1秒の最大Wet |
|---|---|---:|---:|
| 単発20 ms | linear | 0.03119 | 0.001170 |
| 単発20 ms | equal-power | 0.04298 | 0.001613 |
| 反復50 ms | linear | 0.03119 | 0.0003359 |
| 反復50 ms | equal-power | 30908.5 | 30908.5 |
| 中点保持 | linear | 0.03041 | 0.0003856 |
| 中点保持 | equal-power | 2.264×10¹⁰ | 2.264×10¹⁰ |

単発でも重みの増幅が帰還へ入るため、fade終了後のtailに差が残る。反復はtap時間と操作周期を揃えたコヒーレントなストレス条件であり、任意の音源・操作で同じ倍率になるという結果ではない。高いfeedbackで「equal-powerだから一定音量」と扱えないことを示す。

独立したブロック漸化式 `v[n]=x[n]+g*y[n]`、`y[n]=w0*v[n−D0]+w1*v[n−D1]` でも36条件を計算し、Rust出力と全サンプルが数値として一致した。

従って、共通feedbackへ返すtap合成と、外へ出す音声のcrossfadeを区別して設計する必要がある。外側だけにequal-powerを置く場合、今回の帰還式とは別の系になる。既存[DM04](Effects-Delay-Time-Changes-2026-11-05)の試作は、帰還内・出力ともlinear重みを使用している。

再現：[独立Rust probe](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/analysis/crossfade_probe.rs)、[入力・軌跡・独立ブロック漸化式による照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/analysis/crossfade_feedback.py)、[36条件の数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/crossfade-feedback/metrics.json)、[ピークの系列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/crossfade-feedback/peak-curves.npz)。

[Delay](Effects-Delay-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05)
