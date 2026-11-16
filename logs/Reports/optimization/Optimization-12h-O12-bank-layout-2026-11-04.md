# O12: 位相ADAAのテーブル記述を共有参照にする

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

各ユニゾンの`Bank`は同じ静的テーブルの記述を複製している。2つの`Table`の値を、それぞれ静的参照へ置換した。`Bank`は80から32バイトへ縮小し、32 Voice×3 Oscillator×7 Unisonでは32,256バイト減る。原始関数の係数・演算は変えない。

## 速度

比較元`696e505`。48 kHz・256サンプル・4秒生成、Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。10ブロックの無作為化対応比較、各実行10ms以上burn-in、ブロック間5秒。両側t検定と3ケースのHolm補正。

| ケース | 平均時間変化 | Holm p |
|---|---:|---:|
| saw-chords |−1.32%|0.7800|
| phase-mod-bell |−0.003%|0.9911|
| auto-phase-mod |+0.46%|0.6220|

[[logs/assets/optimization-12h-2026-11-04/O12-bank-layout/bank-layout.png|alt=平均時間差と95%信頼区間]]

3ケースとも有意差を検出しなかった。全測定音声の指紋・ピーク・RMSは一致し、31テストも成功した。

## 結論

速度改善としては採用しない。メモリ使用量は減るが、今回の通常運用ケースでは処理時間の短縮へ結び付かなかった。

[全統計量・実行順序](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O12-bank-layout/bank-layout.json)・[候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O12-bank-layout/bank-layout.patch)
