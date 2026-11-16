# O3: 位相の整数周期除去を整数変換へ置換

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

ADAAテーブルで位相を周期内へ戻す`floor`は、標準x86_64向けアセンブリで外部関数の呼出しになる。既存の位相変調の受理範囲（i32範囲の有限値）を利用し、i64への切捨て変換と負の小数部の補正へ置換して、関数呼出しを取り除いた。

## 測定

比較元は`696e505`（基準実装へ消音時の状態更新APIだけを追加した版）。48 kHz・256サンプル・4秒分生成。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。10ブロックで実行順序を無作為化し、各実行10ms以上のburn-in、ブロック間5秒。対応のある両側t検定、2ケースのHolm補正。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 変化率 | Holm p | 判定 |
|---|---:|---:|---:|---:|---|
| phase-mod-bell |174.6152|176.9067|+1.31%|3.04×10⁻⁷|悪化|
| auto-phase-mod |205.6329|206.4406|+0.39%|0.302593|有意差を検出せず|

[[logs/assets/optimization-12h-2026-11-04/O3-floor/floor.png|alt=平均時間差と95%信頼区間]]

## 音声

標準19ケース×44.1/48/96 kHz×6秒の57比較で、全サンプルの数値が一致した。発振器の31テストも成功した。

[[logs/assets/optimization-12h-2026-11-04/O3-floor/floor-audio/absolute-error.png|alt=最大絶対サンプル誤差]]

## 結論

採用しない。外部関数呼出しをなくしても、浮動小数点→整数→浮動小数点の依存列と負数補正を増やすため、少なくともこのCPUとビルド条件では速くならなかった。次は整数変換を使用しない周期除去と、原始関数の読出し回数を削減する方式を比較する。

測定値: [floor.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O3-floor/floor.json)。音声誤差: [audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O3-floor/floor-audio/audio.json)。候補差分: [floor.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O3-floor/floor.patch)。
