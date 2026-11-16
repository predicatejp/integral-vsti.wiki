# O5: 浮動小数点の格子を使う周期除去

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

O3の整数変換が遅かったため、整数へ変換せずにADAAの`floor`を置き換えた。1.5×2⁵²を足すと、既存の受理範囲内では倍精度の表現間隔が正確に1となり、整数へ丸められる。定数を引いた後、元の値より大きければ1を引いて床関数を得る。

## 測定

比較元`696e505`、Intel Core i9-14900K CPU 0、Rust 1.99.1、48 kHz、256サンプル、4秒分生成。10ブロック無作為化対応比較、実行ごと10ms以上burn-in、ブロック間5秒。両側t検定と2ケースのHolm補正。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 変化率 | Holm p | 判定 |
|---|---:|---:|---:|---:|---|
| phase-mod-bell |177.5084|179.1594|+0.93%|0.003661|悪化|
| auto-phase-mod |209.3038|210.3796|+0.51%|0.296072|有意差を検出せず|

[[logs/assets/optimization-12h-2026-11-04/O5-magic-floor/magic-floor.png|alt=対応のある平均時間差]]

測定の波形指紋・ピーク・RMSは一致した。境界と固定seedの無作為値を含む200,006点では`floor`と結果が一致した。

## 結論

採用しない。このビルド条件では、整数変換を除いても既存の`floor`より速くならなかった。周期除去の式を複雑にする効果は得られない。

[全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O5-magic-floor/magic-floor.json)・[候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O5-magic-floor/magic-floor.patch)
