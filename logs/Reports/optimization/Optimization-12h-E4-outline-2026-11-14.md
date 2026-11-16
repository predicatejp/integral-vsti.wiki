# E4-outline：エフェクト設定関数の展開を抑える

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

設定更新の機械語を小さくできる可能性がある。

## 変更と評価

E1系とReverb分離へinline(never)を適用する。

棄却。3ケースで有意に悪化した。 再現用patchはmain d937f28に対する完全差分。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`88cfb054b91fdbdfda2cadb4689b041bf28b0b73`＋下記ソース差分（source SHA-256 `6a6aab2b67b8e698fda21f2172fcdb5ade9cc6b7e5a95780d355e4e1234162dd`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111304`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![エフェクト設定関数の展開を抑えるの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E4-outline/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 315.491±5.242 | 314.818±0.987 | -0.673±4.889 | [-4.171, +2.824] | -0.436 (9) | 0.6734 | 差未検出 |
| auto-drive | 349.339±3.599 | 351.939±1.976 | +2.599±4.191 | [-0.399, +5.598] | 1.961 (9) | 0.163 | 差未検出 |
| auto-mix | 349.664±2.773 | 343.691±0.633 | -5.973±2.453 | [-7.728, -4.219] | -7.701 (9) | 0.0001498 | 短縮 |
| auto-reverb-mix | 458.347±1.963 | 452.199±1.073 | -6.148±2.125 | [-7.668, -4.628] | -9.150 (9) | 4.473e-05 | 短縮 |
| auto-chorus-depth | 452.537±1.086 | 470.642±1.537 | +18.104±2.069 | [+16.624, +19.585] | 27.668 (9) | 3.576e-09 | 悪化 |
| auto-phaser-center | 370.791±2.243 | 375.707±2.935 | +4.916±3.773 | [+2.217, +7.616] | 4.120 (9) | 0.01039 | 悪化 |
| auto-compressor-threshold | 417.298±1.669 | 421.167±4.256 | +3.869±4.012 | [+0.999, +6.739] | 3.050 (9) | 0.04139 | 悪化 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E4-outline/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E4-outline/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
