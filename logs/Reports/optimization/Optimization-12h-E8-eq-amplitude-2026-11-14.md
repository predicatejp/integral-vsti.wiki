# E8-eq-amplitude：EQのgain倍率を保持

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

周波数だけの変更でもgainの指数換算を繰り返す。

## 変更と評価

3帯域のgain倍率を保持し、gain変更時だけ換算する。

7ケースで有意な改善を検出せず、24 byteの状態追加を採用しない。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`d54c5eb569fea6d429c0e79a0af9552031d96758`（source SHA-256 `f9adb635e7d4a8aa1885d70a6894bdb3e51266ab36a19ffce8ba2772f7e0328d`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111308`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![EQのgain倍率を保持の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E8-eq-amplitude/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 18.210±0.328 | 18.257±0.531 | +0.046±0.485 | [-0.301, +0.393] | 0.302 (9) | 1 | 差未検出 |
| saw-chords | 193.520±0.736 | 193.612±0.784 | +0.092±1.163 | [-0.740, +0.923] | 0.249 (9) | 1 | 差未検出 |
| slow-pad | 285.806±0.769 | 286.384±3.444 | +0.579±3.277 | [-1.766, +2.923] | 0.558 (9) | 1 | 差未検出 |
| eq-keys | 201.619±1.076 | 201.625±0.898 | +0.006±1.327 | [-0.943, +0.955] | 0.014 (9) | 1 | 差未検出 |
| chain-pad | 316.730±4.224 | 314.685±1.021 | -2.045±3.490 | [-4.542, +0.451] | -1.853 (9) | 0.5809 | 差未検出 |
| chain-lead | 75.637±1.095 | 75.069±0.242 | -0.569±1.097 | [-1.353, +0.216] | -1.639 (9) | 0.6778 | 差未検出 |
| auto-eq-frequency | 347.584±1.496 | 345.619±1.625 | -1.965±2.615 | [-3.835, -0.094] | -2.376 (9) | 0.2903 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E8-eq-amplitude/measurements.json)（41 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E8-eq-amplitude/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
