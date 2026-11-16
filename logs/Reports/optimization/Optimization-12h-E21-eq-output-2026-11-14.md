# E21-eq-output：EQの固定混合係数を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

帯域ごとの係数が常に1や0である演算が残る。

## 変更と評価

既知の係数に対応する乗算・加算を式から除く。

採用しない。10ケース全てで有意な短縮を検出しなかった。全fingerprintは一致。

## 測定条件

- 基準：`8dce0194348ae2ffc0b21b06ce7224232e5c2421`（source SHA-256 `93c2a7e8c713f66987df380e072e7242f2b881d74724a497dc34a40d85132ce1`）。
- 候補：`074bd7fd5a6bb461ded2655a2442ddb1e405b794`（source SHA-256 `5576deb1af3214ae54b8779309398dfe9008815db4ea3f5f3838ba5d94cb7db6`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111321`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![EQの固定混合係数を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E21-eq-output/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 16.477±0.096 | 16.604±0.380 | +0.127±0.389 | [-0.152, +0.405] | 1.030 (9) | 1 | 差未検出 |
| saw-chords | 189.653±1.531 | 188.980±0.584 | -0.673±1.733 | [-1.913, +0.566] | -1.229 (9) | 1 | 差未検出 |
| slow-pad | 264.414±2.502 | 263.735±0.466 | -0.680±2.714 | [-2.621, +1.262] | -0.792 (9) | 1 | 差未検出 |
| eq-keys | 200.588±10.708 | 196.664±0.538 | -3.924±10.782 | [-11.637, +3.789] | -1.151 (9) | 1 | 差未検出 |
| chain-pad | 292.287±0.325 | 291.992±0.375 | -0.295±0.603 | [-0.726, +0.136] | -1.546 (9) | 0.9385 | 差未検出 |
| chain-lead | 74.198±0.382 | 73.739±0.230 | -0.459±0.526 | [-0.836, -0.083] | -2.759 (9) | 0.2217 | 差未検出 |
| auto-eq-frequency | 284.645±0.912 | 285.391±0.894 | +0.747±1.433 | [-0.278, +1.772] | 1.648 (9) | 0.936 | 差未検出 |
| auto-reverb-mix | 349.472±1.834 | 349.562±0.990 | +0.090±1.671 | [-1.106, +1.285] | 0.170 (9) | 1 | 差未検出 |
| auto-chorus-depth | 341.711±0.277 | 341.221±0.612 | -0.490±0.717 | [-1.004, +0.023] | -2.162 (9) | 0.4712 | 差未検出 |
| auto-compressor-threshold | 302.318±1.219 | 301.730±0.755 | -0.588±0.773 | [-1.141, -0.034] | -2.403 (9) | 0.3575 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E21-eq-output/measurements.json)（59 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E21-eq-output/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E21-eq-output/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
