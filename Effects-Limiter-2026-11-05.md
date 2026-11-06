# リミッター: 実装方式と性能

[調査索引](Effects-2026-11-05) / リミッター

## 比較する問い

サンプルピーク/再構成ピーク、歪み、遅延と負荷を測り、音響目的と計算資源の交換条件を整理する。

## 方式候補

即時減衰、lookahead最大値/ランプ、true-peak検波。

## 調査記録

- [方式と数式](Effects-Limiter-Methods-2026-11-05)
- [音響実験](Effects-Limiter-Experiments-2026-11-05)
- [CPU・メモリ・遅延の比較](Effects-Limiter-Comparison-2026-11-05)
- [一次資料](Effects-Limiter-References-2026-11-05)

共通条件は[測定規約](Effects-Protocol-2026-11-05)に従う。

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
- [最大値探索の平均時間とcallback時間](Effects-Limiter-Maximum-Methods-2026-11-06)
