# Chorus：方式を選ぶための比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05)

| 選択 | 得られる性質 | 判断する指標 |
|---|---|---|
| 1 / 2 / 4 taps | 重ねる音数と左右の独立性を変える | CPU、stereo相関、mono化したときの変化 |
| 周期LFO | 周期的な揺れと再現性 | depth/rate、瞬時ピッチ、sideband |
| 滑らかなrandom LFO | 反復の規則性を減らす | seed、変化速度分布、時間相関 |
| linear | 少ない演算と読出し | 高域減衰・補間誤差 |
| Lagrange3/5 | 低域で高い近似精度 | 高域で残る振幅差とCPU |
| sinc16/32 | 広帯域の波形近似 | 係数表・読出し数・CPU |
| allpass | 固定振幅平坦性 | 時変状態、整数read境界、位相誤差 |

2-tap・48 kHz・3秒burn-in確認ではlinear 14.54、Lagrange3 19.66、sinc32 76.05 ns/stereo frameだった。[DM01の全条件](Effects-Delay-Performance-2026-11-05)。20 ms±2 ms・0.5 Hzの軌跡で18 kHz入力を読む場合、参照に対する相対RMS誤差はそれぞれ−6.90、−9.69、−72.54 dBとなる。[DM03の帯域別比較](Effects-Delay-Interpolation-Varying-2026-11-05)。

randomの「rate」は新targetへ移る区間の頻度であり、sinusoidの周期と同じ数値を指定しても同じ変調スペクトルにはならない。試作ではその違いを仕様として明示する。[LFOと左右配置の式](Effects-Chorus-Methods-2026-11-05)。

[DM07](Effects-Chorus-Stereo-2026-11-05)では、tap平均の4-tapは2-tapよりWetが小さくなり、同じMixでもDryが相対的に強まることを確認した。1/√Nで補う場合は、同期tapや低域のgain増加とpeakも併せて評価する。[DM09](Effects-Delay-Modulation-Alias-2026-11-05)はNyquist付近の入力・速い変化では、補間の高精度化だけでaliasを除けないことを示す。

[Chorusの一覧](Effects-Chorus-2026-11-05) · [参考資料](Effects-Chorus-References-2026-11-05)
