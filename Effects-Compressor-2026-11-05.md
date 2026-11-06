# コンプレッサー: 実装方式と性能

[調査索引](Effects-2026-11-05) / コンプレッサー

## 比較する問い

静特性、attack/release、低音歪み、ステレオ連動と負荷を測り、音響目的と計算資源の交換条件を整理する。

## 方式候補

ピーク/二乗平均/窓RMS検波、線形/dB領域の時間応答。

## 調査記録

- [方式と数式](Effects-Compressor-Methods-2026-11-05)
- [音響実験](Effects-Compressor-Experiments-2026-11-05)
- [CPU・メモリ・遅延の比較](Effects-Compressor-Comparison-2026-11-05)
- [一次資料](Effects-Compressor-References-2026-11-05)

共通条件は[測定規約](Effects-Protocol-2026-11-05)に従う。

## 追加比較（2026-11-06）

- [サンプルレート・処理ブロック長による負荷](Effects-Rate-Buffer-2026-11-06)
