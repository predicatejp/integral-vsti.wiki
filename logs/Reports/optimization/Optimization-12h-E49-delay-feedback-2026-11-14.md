# E49-delay-feedback：Delay Feedback変更時の設定再構築を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Feedbackだけのオートメーションでも音価・Stereoを換算し直し、全設定の比較と配送、Time更新の判定を繰り返す。

## 変更と評価

Feedbackだけの変更なら既存fieldを直接更新し、Time/Mix/Stereoも変更時は従来setterへ戻す。tempo・fade・buffer履歴は保持する。runtime +14/−4行、追加状態なし。

統合比較候補。8ケース中auto-delay-feedbackが81.913→77.705 ns（差−4.208 ns、Holm p=.000768）、悪化検出0、全fingerprint一致。Delay7テストに合格し、Feedback更新中のtempo fadeとreset後の履歴が全設定setterと一致。

## 測定条件

- 基準：`31082c9625f5615e0d9da111cf6feb070d6469d5`（source SHA-256 `544da57f0149ecaa120c7102db838ae8b4920cb99f831d16ceb4c4a6fdc71d8b`）。
- 候補：`dc268f108e222a387cf6d010e36163d779a7deb9`（source SHA-256 `f8aefc632fc06860fa5548c0cc2e8467eed9398588f183751969e00d094ba958`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111349`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Delay Feedback変更時の設定再構築を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E49-delay-feedback/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 263.580±0.309 | 263.560±0.317 | -0.020±0.311 | [-0.242, +0.203] | -0.201 (9) | 1 | 差未検出 |
| auto-drive | 238.049±0.716 | 238.778±0.866 | +0.730±1.259 | [-0.170, +1.630] | 1.834 (9) | 0.6993 | 差未検出 |
| auto-mix | 237.814±0.656 | 238.041±0.310 | +0.227±0.824 | [-0.362, +0.817] | 0.872 (9) | 1 | 差未検出 |
| auto-delay-feedback | 81.913±0.433 | 77.705±2.226 | -4.208±2.007 | [-5.644, -2.772] | -6.629 (9) | 0.0007683 | 短縮 |
| auto-reverb-mix | 298.263±1.704 | 297.519±0.885 | -0.744±1.700 | [-1.960, +0.472] | -1.385 (9) | 0.9976 | 差未検出 |
| auto-chorus-depth | 300.428±2.539 | 300.923±2.564 | +0.495±4.222 | [-2.526, +3.515] | 0.370 (9) | 1 | 差未検出 |
| auto-phaser-center | 227.570±3.032 | 228.002±2.584 | +0.432±4.710 | [-2.937, +3.802] | 0.290 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 240.155±0.938 | 239.608±0.760 | -0.547±1.087 | [-1.324, +0.231] | -1.591 (9) | 0.8764 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E49-delay-feedback/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E49-delay-feedback/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E49-delay-feedback/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
