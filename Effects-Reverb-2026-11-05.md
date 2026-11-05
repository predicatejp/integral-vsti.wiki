# リバーブ: 実装方式と性能

[調査索引](Effects-2026-11-05) / リバーブ

## 比較する問い

反射密度・周波数別減衰・音色・ステレオ像・遅延とCPU/メモリを測り、音響目的と計算資源の交換条件を整理する。

## 方式候補

Schroeder/Moorer、フィードバック遅延網（FDN）、プレート型、畳み込み。

## 調査記録

- [方式・数式・比較の軸](Effects-Reverb-Methods-2026-11-05)
- [RV01: comb/allpassとFDNの音響・処理負荷](Effects-Reverb-RV01-2026-11-05)
- [RV02: 畳み込みの分割・遅延・計算量](Effects-Reverb-RV02-2026-11-05)
- [RV03: 共役対称性による畳み込みの省メモリ化](Effects-Reverb-RV03-2026-11-05)
- [RV04: プレート型の拡散・変調・処理負荷](Effects-Reverb-RV04-2026-11-05)
- [RV05: FDN入力拡散とステレオ配分](Effects-Reverb-RV05-2026-11-05)
- [RV06: 畳み込みのコールバック負荷分布](Effects-Reverb-RV06-2026-11-05)
- [RV07: 同一左右IRでのFFT共有](Effects-Reverb-RV07-2026-11-05)

- [RV08: 遅延長別の減衰フィルタ設計](Effects-Reverb-RV08-2026-11-05)
- [RV11: 入力拡散と周波数着色](Effects-Reverb-RV11-2026-11-05)
- [RV13: FDNのf64/f32精度と無音末尾](Effects-Reverb-RV13-2026-11-05)
- [RV14: 測定窓とIR長への指標の依存](Effects-Reverb-RV14-2026-11-05)
- [共通入力による聴取資料](Effects-Reverb-Listening-2026-11-05)
- [3秒burn-inによる独立確認](Effects-Reverb-Confirmation-2026-11-05)
- [一次資料と比較の用途](Effects-Reverb-References-2026-11-05)

共通条件は[測定規約](Effects-Protocol-2026-11-05)に従う。
