# DM10：feedbackを周回する補間の色付け

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

小数補間の振幅特性はechoのたびに繰り返される。linearの高域減衰は明瞭に蓄積し、allpassは固定時の振幅を保つ。どちらを音色として選ぶかと、単に遅延を忠実に保つかは別の判断になる。

[[logs/assets/effects-2026-11-05/delay_modulation/results/delay-feedback/echo-colour.png|alt=周回ごとの帯域減衰]]

## 条件

44.1/48/96 kHz、125/375 ms＋0.5 sample、feedback 0.6/0.85/0.95、7補間の126条件。impulseを入力し、最初の12 echoを各1024-sample窓で分離した。1/8/18 kHzの複素振幅を各窓から直接求め、−120 dBより大きいechoの振幅dBをecho番号へ線形fitした。

固定遅延の補間器をFとすれば、第k echoの振幅は`|g|^(k−1)|F|^k`。したがって1周のdB変化は `20 log10(|gF|)` となる。以下は48 kHz、375 ms＋0.5 sample、feedback 0.85の結果。

| 補間 | 1 kHz：dB/echo | 8 kHz：dB/echo | 18 kHz：dB/echo |
|---|---:|---:|---:|
| nearest | −1.412 | −1.412 | −1.412 |
| linear | −1.430 | −2.661 | −9.755 |
| Lagrange3 | −1.412 | −1.638 | −6.668 |
| Lagrange5 | −1.412 | −1.459 | −5.146 |
| sinc16 | −1.412 | −1.414 | −1.602 |
| sinc32 | −1.412 | −1.412 | −1.409 |
| allpass1 | −1.412 | −1.412 | −1.412 |

この傾きを60 dBまで外挿すると、18 kHzのecho振幅減衰はallpass1で約15.94秒、linearで約2.31秒となる。これは分離したechoの帯域振幅からの外挿であり、短い測定を15秒間の残響測定と表記しない。

nearestはここで利得を保つが、指定時間を整数sampleへ丸める。allpassは位相・群遅延を近似し、時間を動かす場合には[DM05](Effects-Delay-Allpass-State-2026-11-05)の別の問題もある。

## 微小なリップルとほぼ1のfeedback

[DM02](Effects-Delay-Interpolation-Static-2026-11-05)の小数位置7値・周波数16385点の走査で、sinc16の最大利得は約1.000234、sinc32は約1.000328だった。DC係数和を1にしても全帯域の利得上限が1になるとは限らない。

固定ループの十分条件 `|g|×sup|F|<1` を使う場合は、この振幅リップルも考慮する必要がある。上記の数値は離散走査結果であり、すべての小数位置・周波数に対する厳密な上限証明ではない。feedback 0.95までの今回の測定では余裕を持って減衰した。

## Ping-pong

[[logs/assets/effects-2026-11-05/delay_modulation/results/delay-feedback/pingpong-routing.png|alt=左右を往復するecho]]

左だけのimpulse、375 ms＋0.37 sample、feedback 0.6、Mix 50%で確認した。最初のWetは左、次は右、その後も交互に現れ、echo窓の積分値は`0.5×0.6^(k−1)`となった。linear/Lagrange3の12 echoずつ、期待値との差は1×10⁻¹³未満。stereoをmono化せずに左右交換する構造の動作を確認できる。

再現：`analysis/delay_feedback.py`、固定ソース` snapshots/DM01/`。[全126条件・24 echo・走査利得](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/delay-feedback/metrics.json)。

[Delayの方式](Effects-Delay-Methods-2026-11-05) · [CPU](Effects-Delay-Performance-2026-11-05) · [Delayの一覧](Effects-Delay-2026-11-05)
