# E66-reverb-boxed-lines：Reverbの固定長履歴をBox sliceで保持する比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

準備後に拡張しない8本のVecがcapacityを保持している。

## 変更と評価

独立した8本の履歴・添字式を保ち、VecからBox<[f64]>へ変更する。State560→496B、確保サンプル数不変。kernel333命令/stack40Bは前後同じ。

速度目的では採用保留。8ケースすべて差未検出、autoReverb−1.226ns（Holm=.359）。全fingerprint一致、4unitと4rate/200万frameの照合でbit一致。再prepare失敗時の設定・履歴保持、Size変更時のallocation維持、reset後の履歴破棄を確認した。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`b63725a6e3b3bddf914053d89cc15cff661be3ff`（source SHA-256 `ae7bba2c74ce41a3d05663067b246fd0e5105e17303c74801770d32e614435c6`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111366`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの固定長履歴をBox sliceで保持する比較の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E66-reverb-boxed-lines/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 13.877±0.405 | 14.113±0.481 | +0.236±0.492 | [-0.116, +0.588] | 1.517 (9) | 0.9811 | 差未検出 |
| saw-chords | 156.848±4.597 | 155.317±0.545 | -1.531±4.429 | [-4.700, +1.637] | -1.093 (9) | 1 | 差未検出 |
| reverb-pad | 250.570±18.835 | 245.748±2.025 | -4.822±19.391 | [-18.693, +9.050] | -0.786 (9) | 1 | 差未検出 |
| chain-pad | 264.759±4.649 | 264.190±4.449 | -0.570±6.783 | [-5.422, +4.283] | -0.266 (9) | 1 | 差未検出 |
| release-tail | 65.635±0.226 | 65.866±0.516 | +0.231±0.445 | [-0.087, +0.549] | 1.645 (9) | 0.9407 | 差未検出 |
| auto-reverb-mix | 298.625±3.131 | 297.399±2.160 | -1.226±1.665 | [-2.417, -0.035] | -2.328 (9) | 0.359 | 差未検出 |
| auto-chorus-depth | 294.078±5.402 | 292.387±2.777 | -1.691±4.299 | [-4.767, +1.384] | -1.244 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 240.499±4.204 | 239.799±1.405 | -0.699±3.094 | [-2.912, +1.514] | -0.715 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E66-reverb-boxed-lines/measurements.json)（48 KiB）。
10対応ブロック・5秒cooldown、seed2026111366。観測値は外れ値を含め全て保持。Stateの64B削減と処理時間の証拠を区別し、平均だけの短縮を採用根拠にしない。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E66-reverb-boxed-lines/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E66-reverb-boxed-lines/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
