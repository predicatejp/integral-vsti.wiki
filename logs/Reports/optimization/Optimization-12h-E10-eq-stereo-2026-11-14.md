# E10-eq-stereo：EQの左右処理をまとめる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

左右の独立処理をまとめて命令数を減らせるか調べる。

## 変更と評価

状態の配置と左右の処理順を変えてSIMD化を促す。

3短縮、Sineが0.91 ns悪化。初回測定は4ブロック後に終了コード143で中断したため、同じ全計画を再実施した。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`daff504849b49f930b70438c926d06508b4bb726`（source SHA-256 `002ccf0f4df860fa7fd219bcea5a99063ea597bdfb98b0e79332f5dab4ffbb3a`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111310`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![EQの左右処理をまとめるの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E10-eq-stereo/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 18.195±0.497 | 19.105±0.178 | +0.911±0.600 | [+0.481, +1.340] | 4.798 (9) | 0.004883 | 悪化 |
| saw-chords | 192.805±0.311 | 194.577±4.950 | +1.772±5.122 | [-1.892, +5.437] | 1.094 (9) | 0.7234 | 差未検出 |
| slow-pad | 285.050±0.398 | 285.039±0.315 | -0.011±0.446 | [-0.330, +0.308] | -0.079 (9) | 0.9389 | 差未検出 |
| eq-keys | 200.811±0.368 | 197.513±0.221 | -3.298±0.444 | [-3.615, -2.980] | -23.494 (9) | 1.53e-08 | 短縮 |
| chain-pad | 313.789±0.398 | 310.872±0.868 | -2.917±0.742 | [-3.448, -2.387] | -12.437 (9) | 3.406e-06 | 短縮 |
| chain-lead | 75.027±0.160 | 72.512±1.985 | -2.515±2.036 | [-3.972, -1.059] | -3.906 (9) | 0.01434 | 短縮 |
| auto-eq-frequency | 345.798±0.743 | 340.866±12.180 | -4.932±12.430 | [-13.824, +3.959] | -1.255 (9) | 0.7234 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E10-eq-stereo/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E10-eq-stereo/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
