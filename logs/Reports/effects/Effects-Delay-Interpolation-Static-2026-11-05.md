# DM02：固定小数遅延の周波数応答

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

同じ小数遅延でも、linearは高域を減衰させ、allpassは振幅を保つ代わりに位相遅延を近似する。32点sincは今回の比較で広い帯域の振幅・遅延を最もよく近似した。用途を決める際にはCPUと併せてこの差を扱う。

[[logs/assets/effects-2026-11-05/delay_modulation/results/interpolation-static/frequency-response-48k.png|alt=固定小数遅延の周波数応答]]

## 条件

7方式 × 小数部分7値（0.01、0.1、0.25、0.5、0.75、0.9、0.99）へ4096 samplesのimpulseを入力した。FFTは32768点。正規化周波数の応答を44.1、48、96 kHzへ換算し、20 Hzから各上限までの利得・群遅延を記録した。左右は同じimpulse。FIRとallpassの独立した伝達関数計算との最大複素誤差は4.04×10⁻¹⁴以下だった。

48 kHz、小数部分0.5、18 kHzでの振幅は以下となる。

| 補間 | 利得 |
|---|---:|
| nearest | 0 dB |
| linear | −8.343 dB |
| Lagrange3 | −5.256 dB |
| Lagrange5 | −3.734 dB |
| sinc16 | −0.190 dB |
| sinc32 | ＋0.0028 dB |
| allpass1 | 0 dB |

nearestの0 dBは時間精度の良さを意味しない。この条件では要求時刻と0.5 sampleずれる。allpass1も20 Hz〜18 kHzの群遅延誤差は最大0.8895 sampleであり、振幅だけで純遅延と同一とは評価できない。

[[logs/assets/effects-2026-11-05/delay_modulation/results/interpolation-static/fraction-dependence-48k.png|alt=小数位置による特性の変化]]

feedback delayではこの振幅差が周回ごとに累積する。Chorus/Flangerでは時刻が動くため、この固定応答に加えて[時間変化の試験](Effects-Delay-Interpolation-Varying-2026-11-05)を参照する。

再現：`analysis/fractional_response.py`、固定ソース` snapshots/DM01/`。全数値は[metrics.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/interpolation-static/metrics.json)、応答配列は[response.npz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/interpolation-static/response.npz)。

[補間式](Effects-Delay-Interpolation-Methods-2026-11-05) · [CPU比較](Effects-Delay-Performance-2026-11-05) · [Delay](Effects-Delay-2026-11-05)
