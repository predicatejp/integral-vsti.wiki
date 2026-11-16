# E9-selective-conversion：未変更の種類とDelay換算を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

他のエフェクト設定の変更でslot種類とDelayも換算している。

## 変更と評価

E7を基準として、種類とDelayは変更時だけ換算する。

統合候補。5ケースで追加短縮し、fingerprintは一致した。

## 測定条件

- 基準：`b5e547e7ba3a2454e08f6128b73c649708e97532`（source SHA-256 `d57b944bfd9af8fd8a63c7be61b2521a5d5622a7e3b7851f3e04d5cf0dcdb4bc`）。
- 候補：`769402fe14b7b931ae95975d74a9dfc8b7d68396`（source SHA-256 `50a2722ac6c554c889fd4f076a287230bad70a7cf016ec903707fa4d7cce198a`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111309`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![未変更の種類とDelay換算を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E9-selective-conversion/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 315.418±1.868 | 315.337±1.996 | -0.080±1.517 | [-1.165, +1.005] | -0.168 (9) | 0.8705 | 差未検出 |
| auto-drive | 324.353±1.912 | 313.460±2.558 | -10.892±2.093 | [-12.389, -9.395] | -16.456 (9) | 3.021e-07 | 短縮 |
| auto-mix | 325.437±2.433 | 313.614±2.638 | -11.824±2.941 | [-13.927, -9.720] | -12.715 (9) | 1.878e-06 | 短縮 |
| auto-reverb-mix | 434.297±2.367 | 422.386±3.766 | -11.912±2.500 | [-13.700, -10.123] | -15.067 (9) | 5.426e-07 | 短縮 |
| auto-chorus-depth | 434.534±2.126 | 417.793±3.106 | -16.741±2.039 | [-18.200, -15.283] | -25.968 (9) | 6.287e-09 | 短縮 |
| auto-phaser-center | 342.861±3.350 | 335.506±2.936 | -7.355±3.289 | [-9.708, -5.002] | -7.071 (9) | 0.0001755 | 短縮 |
| auto-compressor-threshold | 386.111±3.114 | 380.213±9.360 | -5.898±9.771 | [-12.888, +1.092] | -1.909 (9) | 0.1773 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E9-selective-conversion/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E9-selective-conversion/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E9-selective-conversion/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
