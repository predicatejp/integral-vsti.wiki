# E70-chorus-tuple-c28：現行構成でChorusのレジスタ受渡しを再評価

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

配列のステレオ受渡しによるメモリアクセスを省けるか、係数更新・音声生成の最適化を統合した構成で確認する。

## 変更と評価

C28上にE39と同じinline配列入口とprivate scalar入力・tuple出力を適用。Stateと演算順は維持し、body130→126命令。

採用保留。8ケース2短縮1悪化。ChorusPad−1.554ns、ChainPad−1.461nsに対しSawChords+0.402ns（Holm p=.0208）。autoChorus−0.437nsは差未検出。全fingerprint一致、Chorus4unitおよび4rate/200万frameの係数更新・reset・失敗prepare比較もbit一致。

## 測定条件

- 基準：`b319cb33ac01d3a31433c54d992a447fed8cef0d`（source SHA-256 `382dd4443d3e405c7072a3b3f56823aa81c1e43ef1ccd4d622798605975ed0fb`）。
- 候補：`676a561c78fba7930c22727afa20ef52467687bd`（source SHA-256 `f120a61693c2ae8d47855b3cb3d2434c51b67b2a9ec165158f9cb35e82286107`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111370`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![現行構成でChorusのレジスタ受渡しを再評価の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E70-chorus-tuple-c28/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 12.753±0.300 | 12.841±0.238 | +0.088±0.329 | [-0.147, +0.323] | 0.845 (9) | 1 | 差未検出 |
| saw-chords | 151.866±0.294 | 152.268±0.201 | +0.402±0.323 | [+0.171, +0.633] | 3.929 (9) | 0.02077 | 悪化 |
| slow-pad | 230.988±1.402 | 230.472±0.173 | -0.516±1.410 | [-1.524, +0.493] | -1.157 (9) | 1 | 差未検出 |
| chorus-pad | 236.827±0.235 | 235.273±0.305 | -1.554±0.290 | [-1.761, -1.347] | -16.969 (9) | 3.079e-07 | 短縮 |
| flanger-lead | 35.108±2.062 | 33.081±0.175 | -2.028±2.121 | [-3.545, -0.511] | -3.024 (9) | 0.07197 | 差未検出 |
| chain-pad | 259.024±0.368 | 257.563±0.357 | -1.461±0.506 | [-1.824, -1.099] | -9.124 (9) | 5.341e-05 | 短縮 |
| auto-reverb-mix | 293.863±0.826 | 294.051±0.653 | +0.188±1.352 | [-0.780, +1.155] | 0.439 (9) | 1 | 差未検出 |
| auto-chorus-depth | 288.752±1.200 | 288.316±0.615 | -0.437±1.451 | [-1.475, +0.601] | -0.952 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E70-chorus-tuple-c28/measurements.json)（47 KiB）。
E39の元8ケースを事前固定し、新しいseed2026111370で10ブロック取得。旧測定の試行を対応ペアへ流用していない。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E70-chorus-tuple-c28/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E70-chorus-tuple-c28/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
