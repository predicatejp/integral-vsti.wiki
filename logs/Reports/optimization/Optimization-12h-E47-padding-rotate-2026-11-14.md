# E47-padding-rotate：固定遅延をrotateと履歴交換で簡潔に記述する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

block単位の固定遅延を、末尾保存・copy_within・先頭差込みより少ない手順で表せるか検討する。

## 変更と評価

系列を補償長だけrotate_rightし、先頭と逆順の保持履歴をswapする。補償長未満の系列は従来のscalar処理を使用する。C16からruntime +17/−2行、追加状態なし。

採用しない。12ケース中7改善3悪化で、ReverbPadは+3.258 ns、Chainは+4.828 ns、autoChorusは+1.652 ns悪化した。全fingerprint一致、Effects10テストで短い系列・全補償長・切替後履歴の同値性を確認したが、処理記述の短縮より性能を優先し、copy_within版を候補として維持する。

## 測定条件

- 基準：`31082c9625f5615e0d9da111cf6feb070d6469d5`（source SHA-256 `544da57f0149ecaa120c7102db838ae8b4920cb99f831d16ceb4c4a6fdc71d8b`）。
- 候補：`4e30df1d367cb9581663054e90cd3612863d0cb0`（source SHA-256 `51b0159c60df9c0a0070054951745842f19ca765578ed5ae80b1442d95923adc`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111347`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![固定遅延をrotateと履歴交換で簡潔に記述するの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E47-padding-rotate/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 14.746±0.187 | 13.845±0.197 | -0.901±0.291 | [-1.109, -0.692] | -9.779 (9) | 4.643e-05 | 短縮 |
| saw-bass | 37.745±0.255 | 36.808±0.245 | -0.937±0.302 | [-1.153, -0.721] | -9.803 (9) | 4.643e-05 | 短縮 |
| saw-chords | 156.397±0.361 | 156.880±0.534 | +0.483±0.612 | [+0.045, +0.920] | 2.496 (9) | 0.06819 | 差未検出 |
| three-osc-keys | 147.362±0.404 | 146.214±0.392 | -1.148±0.485 | [-1.495, -0.801] | -7.483 (9) | 0.0003006 | 短縮 |
| phase-mod-bell | 83.273±0.276 | 82.590±0.271 | -0.683±0.431 | [-0.992, -0.375] | -5.012 (9) | 0.004364 | 短縮 |
| soft-bass | 45.950±0.171 | 44.943±0.163 | -1.008±0.193 | [-1.145, -0.870] | -16.547 (9) | 5.755e-07 | 短縮 |
| delay-lead | 33.827±0.231 | 33.279±0.168 | -0.548±0.281 | [-0.749, -0.347] | -6.163 (9) | 0.001162 | 短縮 |
| reverb-pad | 245.277±1.106 | 248.534±0.423 | +3.258±1.313 | [+2.318, +4.197] | 7.846 (9) | 0.0002327 | 悪化 |
| chain-pad | 263.672±0.557 | 268.500±3.546 | +4.828±3.595 | [+2.257, +7.399] | 4.247 (9) | 0.01075 | 悪化 |
| release-tail | 66.638±0.231 | 66.144±0.377 | -0.494±0.482 | [-0.839, -0.149] | -3.241 (9) | 0.0307 | 短縮 |
| auto-chorus-depth | 300.166±1.516 | 301.818±0.511 | +1.652±1.529 | [+0.558, +2.745] | 3.416 (9) | 0.0307 | 悪化 |
| auto-compressor-threshold | 240.345±0.899 | 241.196±1.076 | +0.851±1.334 | [-0.103, +1.805] | 2.017 (9) | 0.07447 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E47-padding-rotate/measurements.json)（70 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E47-padding-rotate/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E47-padding-rotate/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
