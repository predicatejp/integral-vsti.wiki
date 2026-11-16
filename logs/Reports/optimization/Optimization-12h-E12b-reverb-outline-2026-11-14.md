# E12b-reverb-outline：Reverbの設定換算を別関数へ分ける

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Reverbの改善が他の設定経路を悪化させる。

## 変更と評価

Reverb換算だけを別関数へ分ける。

棄却。Reverbは短縮するが5ケースで悪化した。

## 測定条件

- 基準：`769402fe14b7b931ae95975d74a9dfc8b7d68396`（source SHA-256 `50a2722ac6c554c889fd4f076a287230bad70a7cf016ec903707fa4d7cce198a`）。
- 候補：`57b3868fea90e85143f45eac0b75cc450354e832`（source SHA-256 `e81607d5a220567306287f3c9cd9fec59d15b23c52f70e71ba05c090bc36cd2b`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `20261113121`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの設定換算を別関数へ分けるの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E12b-reverb-outline/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 313.785±0.413 | 313.629±0.310 | -0.156±0.590 | [-0.578, +0.266] | -0.834 (9) | 0.4256 | 差未検出 |
| auto-drive | 311.485±0.278 | 313.403±0.984 | +1.918±1.035 | [+1.177, +2.658] | 5.859 (9) | 0.0007234 | 悪化 |
| auto-mix | 312.125±0.818 | 313.196±0.669 | +1.071±1.000 | [+0.356, +1.787] | 3.388 (9) | 0.01606 | 悪化 |
| auto-reverb-mix | 420.183±1.061 | 411.427±2.279 | -8.756±2.171 | [-10.308, -7.203] | -12.756 (9) | 2.741e-06 | 短縮 |
| auto-chorus-depth | 415.130±0.622 | 423.836±1.791 | +8.706±1.925 | [+7.329, +10.083] | 14.304 (9) | 1.192e-06 | 悪化 |
| auto-phaser-center | 333.625±0.502 | 335.721±0.791 | +2.096±0.899 | [+1.453, +2.740] | 7.373 (9) | 0.0001689 | 悪化 |
| auto-compressor-threshold | 376.106±1.104 | 380.180±0.649 | +4.074±1.325 | [+3.126, +5.022] | 9.722 (9) | 2.261e-05 | 悪化 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E12b-reverb-outline/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E12b-reverb-outline/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E12b-reverb-outline/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
