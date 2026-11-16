# V4-sine-cast：Sineの範囲既知キャスト

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

範囲が既知のfloat→int変換に飽和判定が残る。

## 変更と評価

四半周期の象限を求めるpositionの変換を、有限の[0,4]という範囲前提でunchecked i32に替える。

棄却。Modは短縮したがWidthが有意に悪化した。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`f2d6bc4836e964d6b99c2a69de4682a2330675d1`（source SHA-256 `dbe4a1882801bd80e56865efcbeec34c6cb8308d16fdc9fa9659fceaaa9bfbcf`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `11131504`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Sineの範囲既知キャストの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V4-sine-cast/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 18.120±0.304 | 17.870±0.406 | -0.250±0.557 | [-0.649, +0.148] | -1.420 (9) | 0.7574 | 差未検出 |
| slow-pad | 285.315±0.823 | 285.110±0.794 | -0.206±1.115 | [-1.003, +0.592] | -0.583 (9) | 1 | 差未検出 |
| three-osc-keys | 190.730±0.641 | 189.156±1.663 | -1.574±1.725 | [-2.808, -0.340] | -2.885 (9) | 0.1082 | 差未検出 |
| phase-mod-bell | 85.904±0.551 | 85.299±0.508 | -0.604±0.812 | [-1.185, -0.024] | -2.355 (9) | 0.2147 | 差未検出 |
| portamento-lead | 52.248±0.253 | 52.255±0.252 | +0.007±0.351 | [-0.244, +0.257] | 0.060 (9) | 1 | 差未検出 |
| auto-cutoff-amount | 334.233±0.984 | 334.302±0.428 | +0.069±1.276 | [-0.844, +0.982] | 0.170 (9) | 1 | 差未検出 |
| auto-width | 291.214±0.844 | 297.415±0.916 | +6.201±1.358 | [+5.230, +7.172] | 14.446 (9) | 1.251e-06 | 悪化 |
| auto-phase-mod | 201.282±0.632 | 199.515±0.720 | -1.767±0.482 | [-2.112, -1.423] | -11.602 (9) | 7.182e-06 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V4-sine-cast/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V4-sine-cast/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
