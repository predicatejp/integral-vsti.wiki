# O1: 位相ADAAテーブルの参照渡し

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題

位相変調のADAAでは、2つのテーブル記述と混合係数を持つ`Bank`、および各`Table`を値渡しする。約80バイトの`Bank`のコピーを借用へ置き換えるだけで計算時間を減らせるか検証した。

## 変更

`Bank`と`Table`の読出しメソッドを`self`から`&self`へ変更した。数式と読出し順序は同一。変更量は12行追加・12行削除。

## 測定

基準は`27ecc45`。Intel Core i9-14900KのCPU 0、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分の音声。10ブロック内で変更前後の実行順序を無作為化し、各実行のburn-inは10ms以上、ブロック間は5秒。対応のある両側t検定と2ケースのHolm補正を使用した。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 変化率 | Holm p | 判定 |
|---|---:|---:|---:|---:|---|
| phase-mod-bell |176.4232|175.8344|−0.33%|0.059913|有意差を検出せず|
| auto-phase-mod |208.5773|206.0364|−1.22%|0.122664|有意差を検出せず|

[[logs/assets/optimization-12h-2026-11-04/O1-borrow/borrow.png|alt=平均時間差と95%信頼区間]]

測定音声の指紋・ピーク・RMSは全て一致。発振器関連の30テストは成功。

## 結論

採用しない。コンパイラーによる展開後は構造体コピーの削減が大きな性能差へ結び付かなかった。次は毎サンプルの演算とテーブル読出し回数自体を減らす。

数値全体: [borrow.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O1-borrow/borrow.json)。候補差分: [borrow.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O1-borrow/borrow.patch)。
