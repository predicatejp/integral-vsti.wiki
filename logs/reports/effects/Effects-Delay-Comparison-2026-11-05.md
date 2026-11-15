# Delay：方式を選ぶための比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

| 重視する性質 | 比較対象 | 実験から読める交換条件 |
|---|---|---|
| 固定echoの小さいCPU | nearest / linear | 3秒burn-in確認で1.26 / 1.25 ns/stereo frame。nearestは時刻量子化、linearは高域減衰を持つ |
| 高域を含む小数時間の忠実度 | Lagrange / sinc | 48 kHz・半sample・18 kHzでLagrange3は−5.26 dB、sinc32は＋0.0028 dB |
| feedback内の振幅維持 | allpass / sinc | allpassは固定利得が平坦だが位相近似と時変状態が課題。sincも小さいリップルを持つ |
| Timeを即時反映 | step | 読出し波形が不連続になる |
| Timeを音程効果として動かす | read-head ramp | `1−dD/dt`で音程・読出し方向が変わる |
| 各read headの読出し速度を維持 | 2-head crossfade | fadeの重みと位相干渉で合成音の振幅・位相は変わる |
| 左右を往復するecho | cross-feedback | stereoを保ったまま各周回で左右を交換できる |

この表のCPUは[DM01](Effects-Delay-Performance-2026-11-05)、補間特性は[DM02](Effects-Delay-Interpolation-Static-2026-11-05)、Time操作は[DM04](Effects-Delay-Time-Changes-2026-11-05)、allpassは[DM05](Effects-Delay-Allpass-State-2026-11-05)の条件に対応する。異なる方式は意図した波形自体が異なるため、同一実装の最適化のような「波形一致のまま速い」という判定にはしない。

[DM06](Effects-Delay-Realizations-2026-11-05)の3秒確認では、同じ3次多項式の直接係数形が固定Delayで41.35%短縮する一方、Chorusで10.64%、Flangerで9.07%増加した。補間次数だけでなく、固定係数を再利用できる場面と毎sampleの更新を分ける。[DM10](Effects-Delay-Feedback-2026-11-05)では、補間の色付けがechoごとに累積することを確認した。Mixやfeedbackも含めた出力を比較する必要がある。

[方式](Effects-Delay-Methods-2026-11-05) · [Delayの一覧](Effects-Delay-2026-11-05)
