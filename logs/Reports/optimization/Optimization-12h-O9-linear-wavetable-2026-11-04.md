# O9: 通常波形の2点線形補間

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

通常のSaw・Square・Triangleの4点補間を2点線形補間へ簡略化できるか評価した。まず既存の表密度を維持し、各区間の4係数から両端点をf64で求め、その間を線形補間した。これは同じ端点を保存した2点表の精度を評価するものである。

## 精度検証

比較元`696e505`。32 Voice・7 Unison・高いMaster/Gain・位相変調・波形/フィルタ切替・毎サンプルのオートメーションを含む4 stressケース×44.1/48/96 kHz×6秒。時刻・振幅の補正なし、同じ固定乱数seedで比較した。

最終出力の最大絶対誤差は**19.7868**（stress-overload）となり、目標0.001を大幅に上回った。

[[logs/assets/optimization-12h-2026-11-04/O9-linear-wavetable/linear-wavetable-stress/absolute-error.png|alt=最終出力の最大絶対誤差]]

[[logs/assets/optimization-12h-2026-11-04/O9-linear-wavetable/linear-wavetable-stress/worst-error.png|alt=最大誤差となった波形と差分]]

## 結論

既存の表密度のまま2点補間へ変更する案は採用しない。少ない演算回数へ置換するには、表の高密度化などで最終出力の誤差を抑える設計が必要になる。

[精度測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O9-linear-wavetable/linear-wavetable-stress/audio.json)・[候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O9-linear-wavetable/linear-wavetable.patch)
