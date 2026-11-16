# DM13：Chorus／Flangerのパラメーター変更が出力へ届く時刻

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

Depth・Rate・Mix・Feedbackは、同じsample位置で値を変更しても出力までの経路が異なる。LFO位相を保持したRate変更は現在の読出し位置を跳ばさず、Feedback変更は書込み後にdelayを通ってから聞こえる。

[[logs/assets/effects-2026-11-05/delay_modulation/results/modulation-controls/control-changes.png|alt=パラメーター変更と応答時刻]]

図は変更しない対照からの出力差であり、誤差や不要ノイズの量とは区別する。パラメーター変更で意図して変わる音も差に含まれる。

## 条件

48 kHz、stereoの997 Hz・振幅0.25の正弦波。右は位相を0.3 radずらした。Chorusは中心20 ms・2 taps、Flangerは中心2.5 ms・1 tap。初期Depth 1 ms、Rate 0.7 Hz、Feedback 0.2、Mix 50%。ChorusはDM01／DM07のfeedbackなしの基本構成へ帰還を加えた、操作応答用の派生条件である。Linear／Lagrange3／sinc32を使い、2秒のsample位置で次のいずれか1つを変更した。

| パラメーター | 初期値→変更値 | 変更する処理 |
|---|---|---|
| Depth | 1→2 ms | 保持したLFO値から計算するread位置 |
| Rate | 0.7→2 Hz | 当該sampleを生成した後のLFO位相増分 |
| Mix | 50→80% | 当該sampleのDry/Wet合成 |
| Feedback | 0.2→0.7 | 現在のWetをリングへ書き戻す量 |

stepと20 ms線形rampを比較した48条件と、変更しない6対照を生成した。rampはイベントsampleで旧値、20 ms後に新値となる。Rateでは位相をリセットしない。

## 変更が初めて現れたsample

出力差が1×10⁻¹²を超える最初のsampleを、変更位置から数えた。以下はLagrange3のstep、左右いずれかで最初に差が現れた時刻。

| パラメーター | Chorus | Flanger |
|---|---:|---:|
| Depth | 0 samples | 0 samples |
| Rate | 1 sample（0.0208 ms） | 1 sample（0.0208 ms） |
| Mix | 0 samples | 0 samples |
| Feedback | 916 samples（19.083 ms） | 146 samples（3.042 ms） |

Rateはそのsampleの保持位相を変えず、次の位相更新から差が出る。Depthはその時点のLFO値が0でなければread位置を即時移す。Mixは現在の合成式へ直ちに反映する。Feedbackは現在の出力を変えず、リングへ書かれた差がread位置へ届いた後に現れる。

Feedbackの時刻はLFO位相・tap・補間のsupportにも依存する。表の数値を固定latencyの仕様とはしない。sinc32の前方tapまで含めた最初の微小差と、中心read位置の遅延も同じ量ではない。

## 20 ms rampが変えるもの

Lagrange3のFlangerで、最初の5 msにおける対照差のsample間増分の最大値は、Depthがstep 0.223→ramp 0.0172、Mixが0.0519→0.00135だった。Rateは位相を保持するstep自体に読出し位置の瞬間的な飛びがなく、rampはその後の位相速度の変化を緩やかにする。Feedbackのrampは出力への到達時刻を消さず、遅れて届く変化の形を変える。

これらは異なる操作感であり、20 msをすべてのパラメーターへ一律に採用する根拠にはしない。TimeやDepthの滑らかな移動は[DM04](Effects-Delay-Time-Changes-2026-11-05)と同様に音程変化を伴う。必要な応答速度と、瞬間的な不連続の抑制を分けて選択する。

再現：[試験スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/analysis/modulation_controls.py)、[sample単位probe](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/analysis/modulation_probe.rs)、[全48条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/modulation-controls/metrics.json)、[出力差の窓](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/modulation-controls/residual-windows.npz)、[read位置の差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/modulation-controls/delay-windows.npz)。

[Chorus](Effects-Chorus-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05)
