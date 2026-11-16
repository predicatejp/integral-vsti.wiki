# E12-reverb-conversion：Reverbの未変更設定換算を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Mix変更だけでもDecayとDampingの実単位換算がある。

## 変更と評価

変更していない設定値をReverbから取得して再利用する。

棄却。Reverbは約11 ns短縮するがChorus約9 ns、Compressor約5 ns悪化。

## 測定条件

- 基準：`769402fe14b7b931ae95975d74a9dfc8b7d68396`（source SHA-256 `50a2722ac6c554c889fd4f076a287230bad70a7cf016ec903707fa4d7cce198a`）。
- 候補：`81bf0009a8a518c36b0dc37705211433b9822da6`（source SHA-256 `f92a8caabdd69a159a2be81f6d031de73cd93893921fb0aca84416524152823e`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111312`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの未変更設定換算を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E12-reverb-conversion/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 313.891±0.416 | 313.624±0.535 | -0.267±0.278 | [-0.466, -0.068] | -3.041 (9) | 0.05595 | 差未検出 |
| auto-drive | 311.230±0.764 | 312.377±1.920 | +1.146±1.957 | [-0.254, +2.547] | 1.852 (9) | 0.2697 | 差未検出 |
| auto-mix | 312.471±2.802 | 311.987±0.531 | -0.484±3.134 | [-2.726, +1.758] | -0.488 (9) | 0.6369 | 差未検出 |
| auto-reverb-mix | 419.930±0.965 | 408.840±0.719 | -11.090±1.366 | [-12.068, -10.113] | -25.671 (9) | 6.965e-09 | 短縮 |
| auto-chorus-depth | 415.201±0.518 | 424.157±3.307 | +8.956±3.288 | [+6.604, +11.308] | 8.613 (9) | 6.105e-05 | 悪化 |
| auto-phaser-center | 333.645±0.441 | 334.797±1.842 | +1.152±1.917 | [-0.220, +2.523] | 1.900 (9) | 0.2697 | 差未検出 |
| auto-compressor-threshold | 375.908±0.701 | 380.433±0.682 | +4.525±1.088 | [+3.747, +5.303] | 13.156 (9) | 2.103e-06 | 悪化 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E12-reverb-conversion/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E12-reverb-conversion/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E12-reverb-conversion/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
