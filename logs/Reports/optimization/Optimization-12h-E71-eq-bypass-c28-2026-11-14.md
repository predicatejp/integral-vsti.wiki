# E71-eq-bypass-c28：現行構成でEQのOff入口分離を再評価

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

系列側のEQ Off省略を適用した構成でも、単sample経路の入口分離で呼出し費用を省けるか確認する。

## 変更と評価

E27と同じOff判定だけのinline入口とprivate enabled処理へ分ける。State・演算順を維持。元kernel181命令からenabled179命令＋公開wrapper12命令。

不採用。元10ケース全て差未検出で、Sine−0.155ns、autoChorus−0.017ns、autoComp+0.249ns。全fingerprint一致、Eq3unitと5rate/200万frameのEnable・設定・reset・再prepare・高振幅比較もbit一致。

## 測定条件

- 基準：`b319cb33ac01d3a31433c54d992a447fed8cef0d`（source SHA-256 `382dd4443d3e405c7072a3b3f56823aa81c1e43ef1ccd4d622798605975ed0fb`）。
- 候補：`dfb77a5c0a064388727e646d672d98f4b4790e14`（source SHA-256 `d89acefe3724b86700655fada2d336a693270ff8b5aedac890d89cadf2587c0c`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111371`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![現行構成でEQのOff入口分離を再評価の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E71-eq-bypass-c28/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 12.731±0.151 | 12.576±0.189 | -0.155±0.309 | [-0.376, +0.066] | -1.582 (9) | 1 | 差未検出 |
| saw-chords | 152.115±0.381 | 152.023±0.211 | -0.091±0.530 | [-0.470, +0.288] | -0.545 (9) | 1 | 差未検出 |
| slow-pad | 230.661±0.234 | 230.379±0.263 | -0.282±0.420 | [-0.583, +0.018] | -2.123 (9) | 0.6272 | 差未検出 |
| eq-keys | 161.598±2.181 | 160.918±0.650 | -0.681±2.513 | [-2.478, +1.117] | -0.857 (9) | 1 | 差未検出 |
| chain-pad | 259.281±0.927 | 258.957±0.824 | -0.325±1.355 | [-1.294, +0.644] | -0.758 (9) | 1 | 差未検出 |
| chain-lead | 63.961±0.261 | 63.986±0.157 | +0.025±0.337 | [-0.216, +0.266] | 0.235 (9) | 1 | 差未検出 |
| auto-eq-frequency | 244.239±0.799 | 244.372±0.519 | +0.134±1.196 | [-0.722, +0.989] | 0.354 (9) | 1 | 差未検出 |
| auto-reverb-mix | 299.316±16.797 | 294.086±0.844 | -5.230±16.683 | [-17.164, +6.704] | -0.991 (9) | 1 | 差未検出 |
| auto-chorus-depth | 288.459±0.705 | 288.441±0.306 | -0.017±0.789 | [-0.582, +0.547] | -0.069 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 236.661±0.545 | 236.910±0.772 | +0.249±0.762 | [-0.296, +0.794] | 1.033 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E71-eq-bypass-c28/measurements.json)（59 KiB）。
E27の元10ケースを事前固定し、seed2026111371で10ブロックを取得。autoReverbの平均差−5.23nsは基準側の高値を含み分散が大きく、短縮を検出しなかった。外れ値は除外せず全試行を保持。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E71-eq-bypass-c28/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E71-eq-bypass-c28/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
