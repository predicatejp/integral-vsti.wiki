# E20-chorus-cast：Chorusの整数変換を範囲に合わせる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

遅延位置のusize↔f64変換に大きい整数用の処理がある。

## 変更と評価

準備時に保証されたバッファ上限の範囲でu32を介して換算する。

C05基準の8ケースで3短縮・5差未検出、全fingerprint一致。最終統合でも軽いSineの固定費を確認する。

## 測定条件

- 基準：`8dce0194348ae2ffc0b21b06ce7224232e5c2421`（source SHA-256 `93c2a7e8c713f66987df380e072e7242f2b881d74724a497dc34a40d85132ce1`）。
- 候補：`98474232b01014dccfc584d415327d7fdde9a397`（source SHA-256 `3fb1bcca0de09ff3678795e5532c3f1e0af4a8aead82412ac629c352dc1a9fcb`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111320`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Chorusの整数変換を範囲に合わせるの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E20-chorus-cast/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 16.472±0.187 | 17.348±0.972 | +0.876±0.998 | [+0.162, +1.590] | 2.777 (9) | 0.1075 | 差未検出 |
| saw-chords | 188.824±0.266 | 189.838±3.641 | +1.014±3.787 | [-1.695, +3.723] | 0.847 (9) | 1 | 差未検出 |
| slow-pad | 263.684±1.087 | 263.483±0.301 | -0.201±0.988 | [-0.908, +0.506] | -0.643 (9) | 1 | 差未検出 |
| chorus-pad | 270.568±0.291 | 269.888±0.375 | -0.679±0.521 | [-1.052, -0.306] | -4.119 (9) | 0.01561 | 短縮 |
| flanger-lead | 46.184±0.258 | 45.320±0.196 | -0.864±0.325 | [-1.096, -0.632] | -8.409 (9) | 0.0001038 | 短縮 |
| chain-pad | 293.025±2.429 | 291.528±0.485 | -1.496±2.255 | [-3.110, +0.117] | -2.098 (9) | 0.2614 | 差未検出 |
| auto-reverb-mix | 349.908±1.681 | 349.686±1.880 | -0.222±2.554 | [-2.049, +1.605] | -0.275 (9) | 1 | 差未検出 |
| auto-chorus-depth | 341.756±0.452 | 339.886±0.485 | -1.871±0.431 | [-2.179, -1.562] | -13.713 (9) | 1.962e-06 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E20-chorus-cast/measurements.json)（47 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E20-chorus-cast/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E20-chorus-cast/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
