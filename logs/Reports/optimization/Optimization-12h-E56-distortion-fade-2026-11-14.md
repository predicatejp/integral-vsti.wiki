# E56-distortion-fade：Distortionの通常時のfade乗算を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

単一sample経路ではClipper切替中でなくてもWet×Mixへfade=1を掛ける。

## 変更と評価

Wet×Mixの後、切替中だけfadeを掛ける。切替中の乗算順、dry、ADAA履歴、遅延は維持する。追加Stateなし、+14/−8行。

統合比較候補。8ケース中auto-drive−0.924ns（Holm p=.0342）、auto-mix−0.860ns（.00240）、他6差未検出、悪化検出0。全fingerprint一致。Effects10テストに合格し、Clipper切替と系列/単一sample経路の一致を確認。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`0009a276e8404665f0c3ccafda0cc78c17003ce8`（source SHA-256 `aa445b31cf1aef1960ffffd7ea7d826611f2e2d9abfa31228582b09028d256e6`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111356`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Distortionの通常時のfade乗算を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E56-distortion-fade/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 13.684±0.133 | 14.362±2.113 | +0.678±2.090 | [-0.817, +2.173] | 1.026 (9) | 1 | 差未検出 |
| soft-bass | 44.746±0.167 | 44.947±0.221 | +0.201±0.312 | [-0.022, +0.425] | 2.035 (9) | 0.3617 | 差未検出 |
| hard-lead | 33.685±5.442 | 32.051±0.203 | -1.634±5.455 | [-5.537, +2.268] | -0.947 (9) | 1 | 差未検出 |
| chain-lead | 65.594±0.330 | 65.539±0.402 | -0.055±0.665 | [-0.531, +0.420] | -0.263 (9) | 1 | 差未検出 |
| auto-drive | 237.735±0.869 | 236.811±0.485 | -0.924±0.788 | [-1.488, -0.360] | -3.705 (9) | 0.03419 | 短縮 |
| auto-mix | 230.949±0.392 | 230.090±0.355 | -0.860±0.478 | [-1.202, -0.518] | -5.686 (9) | 0.002397 | 短縮 |
| auto-reverb-mix | 296.605±0.758 | 297.495±1.135 | +0.890±1.270 | [-0.018, +1.799] | 2.217 (9) | 0.3227 | 差未検出 |
| auto-chorus-depth | 291.617±1.697 | 291.455±1.086 | -0.162±2.321 | [-1.822, +1.498] | -0.221 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E56-distortion-fade/measurements.json)（47 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E56-distortion-fade/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E56-distortion-fade/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
