# O8: 通常波形の補間演算をf32へ変更

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

帯域別波形の4点補間は、保存した4個のf32係数を毎回f64へ変換している。補間係数の型に合わせて補間演算をf32とし、最終結果だけf64へ変換することで、キャストを削減できるかを調べた。位相と位相更新はf64のままとした。

## 精度検証

比較元`696e505`。32 Voice・7 Unison・高いMaster/Gain・位相変調・波形/フィルタ切替・毎サンプルのオートメーションを含む4 stressケースを44.1/48/96 kHzで各6秒生成し、時刻合わせや振幅の補正をせず出力サンプルを比較した。乱数seedは両側で同じ固定値を使った。

発振器単体の既存31テストは成功したが、最終出力の最大絶対誤差は**0.0425105**（stress-overload）となり、目標0.001を42.5倍上回った。

[[logs/assets/optimization-12h-2026-11-04/O8-f32-wavetable/f32-wavetable-stress/absolute-error.png|alt=最終出力の最大絶対誤差]]

[[logs/assets/optimization-12h-2026-11-04/O8-f32-wavetable/f32-wavetable-stress/worst-error.png|alt=最大誤差となった波形と差分]]

## 結論

採用しない。発振器単体の小さい丸め誤差でも、後段の位相変調や高Qフィルタ・Gainを組み合わせた最終出力で大きくなる。通常波形の補間はf64を維持する。

[精度測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O8-f32-wavetable/f32-wavetable-stress/audio.json)・[候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O8-f32-wavetable/f32-wavetable.patch)
