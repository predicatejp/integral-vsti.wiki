# E27-eq-bypass：EQのOff判定を小さい入口へ分離

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

scalar生成ではEQがOffでも大きいprocess_sampleへの呼出しが残る。

## 変更と評価

Off判定だけをinlineし、有効時の同じ3帯域処理をprivateメソッドへ置く。状態追加なし、演算順維持、実装+10/−3行。

小さい採用候補。10ケース中Sine Monoが15.856→15.286 nsへ有意短縮し、有意悪化0。残り9ケースは差未検出で、同等性の証明とは扱わない。全fingerprint一致、Eqの既存3テスト合格。

## 測定条件

- 基準：`35565996c789b326635a6fec7ac0af038726d84d`（source SHA-256 `0dba08c8772a9d169289447cf125361e69d28188d2cfb0dcce1fd17c229e940a`）。
- 候補：`7160be769f4b4f0e1b7be2b813e9905c3b85dc17`（source SHA-256 `d981805609249522a318b54a62385d14337b09020f53a35090adb1bc6a5dc55f`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111327`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![EQのOff判定を小さい入口へ分離の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E27-eq-bypass/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 15.856±0.120 | 15.286±0.193 | -0.571±0.229 | [-0.734, -0.407] | -7.884 (9) | 0.0002487 | 短縮 |
| saw-chords | 159.843±0.155 | 159.436±0.403 | -0.407±0.469 | [-0.742, -0.072] | -2.746 (9) | 0.2036 | 差未検出 |
| slow-pad | 238.253±0.198 | 238.488±2.975 | +0.235±3.038 | [-1.938, +2.408] | 0.244 (9) | 1 | 差未検出 |
| eq-keys | 167.948±0.219 | 167.812±0.306 | -0.136±0.420 | [-0.437, +0.164] | -1.028 (9) | 1 | 差未検出 |
| chain-pad | 266.107±0.329 | 266.208±1.163 | +0.101±1.272 | [-0.809, +1.011] | 0.251 (9) | 1 | 差未検出 |
| chain-lead | 66.873±0.384 | 66.981±0.239 | +0.109±0.514 | [-0.259, +0.476] | 0.668 (9) | 1 | 差未検出 |
| auto-eq-frequency | 259.310±0.692 | 261.059±4.137 | +1.749±4.081 | [-1.170, +4.669] | 1.355 (9) | 1 | 差未検出 |
| auto-reverb-mix | 313.789±3.640 | 312.297±1.101 | -1.492±4.286 | [-4.558, +1.574] | -1.101 (9) | 1 | 差未検出 |
| auto-chorus-depth | 315.280±2.986 | 314.938±1.095 | -0.342±3.084 | [-2.548, +1.864] | -0.350 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 265.655±1.497 | 266.667±1.651 | +1.012±2.380 | [-0.691, +2.715] | 1.344 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E27-eq-bypass/measurements.json)（59 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E27-eq-bypass/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E27-eq-bypass/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
