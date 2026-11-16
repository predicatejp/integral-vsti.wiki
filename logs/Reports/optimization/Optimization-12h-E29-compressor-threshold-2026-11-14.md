# E29-compressor-threshold：CompressorのThreshold単独更新を直接適用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Thresholdのみを動かす場合もAttack/Release等の実値換算と全体設定構築を繰り返す。

## 変更と評価

Threshold以外も変われば既存の全体setterへ送り、Thresholdだけならset_threshold_dbを使う。lower_gainの式は同じprivate helperに集約した。実装+18/−7行と履歴一致テスト21行。

採用候補。7ケース中Compressor Thresholdが265.572→251.466 ns、Chain Padが−0.575 nsと有意に短縮し、有意悪化0。残る5ケースは差未検出。全fingerprint一致、Compressor4テスト合格。

## 測定条件

- 基準：`35565996c789b326635a6fec7ac0af038726d84d`（source SHA-256 `0dba08c8772a9d169289447cf125361e69d28188d2cfb0dcce1fd17c229e940a`）。
- 候補：`3e29758bd304692c5be8d35cbfd2435de68f29f5`（source SHA-256 `1aa9c7d08abaebf23aca5aa5b4080b6c4bd2585ddc52ac894a3af609462f6eab`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111329`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![CompressorのThreshold単独更新を直接適用の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E29-compressor-threshold/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 266.469±0.313 | 265.894±0.235 | -0.575±0.519 | [-0.947, -0.204] | -3.502 (9) | 0.0402 | 短縮 |
| auto-drive | 251.214±1.143 | 251.088±0.461 | -0.126±1.381 | [-1.115, +0.862] | -0.289 (9) | 1 | 差未検出 |
| auto-mix | 250.945±1.111 | 251.236±1.066 | +0.291±1.334 | [-0.663, +1.245] | 0.690 (9) | 1 | 差未検出 |
| auto-reverb-mix | 314.582±4.659 | 314.155±2.021 | -0.427±5.302 | [-4.219, +3.366] | -0.254 (9) | 1 | 差未検出 |
| auto-chorus-depth | 314.798±0.319 | 315.298±0.581 | +0.500±0.769 | [-0.050, +1.050] | 2.057 (9) | 0.2795 | 差未検出 |
| auto-phaser-center | 240.030±1.762 | 238.761±0.541 | -1.268±1.459 | [-2.312, -0.224] | -2.748 (9) | 0.1127 | 差未検出 |
| auto-compressor-threshold | 265.572±0.584 | 251.466±0.764 | -14.105±0.949 | [-14.784, -13.426] | -46.986 (9) | 3.141e-11 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E29-compressor-threshold/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E29-compressor-threshold/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E29-compressor-threshold/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
