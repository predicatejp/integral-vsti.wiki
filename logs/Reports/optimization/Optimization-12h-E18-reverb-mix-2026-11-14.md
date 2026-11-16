# E18-reverb-mix：Reverb Mixを直接更新する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Mix変更のために他のReverb値を換算・比較している。

## 変更と評価

Mixだけ変わった場合に小さい専用setterを使う。

Reverbは約20 ns短縮。一方DriveとMixの経路は約1.2 ns悪化するため、変更検出maskと統合して最終比較する。

## 測定条件

- 基準：`769402fe14b7b931ae95975d74a9dfc8b7d68396`（source SHA-256 `50a2722ac6c554c889fd4f076a287230bad70a7cf016ec903707fa4d7cce198a`）。
- 候補：`615343de45ae852c195d19fbb694440c4727b4cd`（source SHA-256 `e3ff069d972127e6d08b7dcd8951b915a90bb27647fcc6bf3f6a0a30bcf2ee09`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111318`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverb Mixを直接更新するの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E18-reverb-mix/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 314.762±3.185 | 317.646±12.175 | +2.885±12.922 | [-6.359, +12.128] | 0.706 (9) | 0.9596 | 差未検出 |
| auto-drive | 311.395±0.398 | 312.587±0.536 | +1.192±0.553 | [+0.797, +1.587] | 6.819 (9) | 0.0003868 | 悪化 |
| auto-mix | 311.838±0.660 | 313.080±0.569 | +1.242±0.853 | [+0.632, +1.852] | 4.606 (9) | 0.005116 | 悪化 |
| auto-reverb-mix | 420.473±2.006 | 400.521±0.542 | -19.951±2.173 | [-21.505, -18.397] | -29.037 (9) | 2.326e-09 | 短縮 |
| auto-chorus-depth | 415.259±0.838 | 416.514±3.322 | +1.255±3.598 | [-1.319, +3.829] | 1.103 (9) | 0.8962 | 差未検出 |
| auto-phaser-center | 333.439±0.848 | 331.210±0.720 | -2.229±0.742 | [-2.760, -1.698] | -9.494 (9) | 3.302e-05 | 短縮 |
| auto-compressor-threshold | 375.787±0.550 | 376.582±3.084 | +0.795±3.408 | [-1.644, +3.233] | 0.737 (9) | 0.9596 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E18-reverb-mix/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E18-reverb-mix/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E18-reverb-mix/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
