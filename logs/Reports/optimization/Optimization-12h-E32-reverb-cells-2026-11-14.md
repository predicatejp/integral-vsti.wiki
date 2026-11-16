# E32-reverb-cells：Reverbの読書き位置の参照を再利用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

各遅延線の同じbuffer添字をread/writeで繰り返し検査し、アドレスを計算する。

## 変更と評価

8本のセルへの可変参照を先に取得し、readとwriteで再利用する。unsafeと追加stateは使わず、実装+8/−2行。

採用しない。Sine Monoが+0.453 ns、Chain Padが+3.286 ns、Reverb Mixが+4.733 nsと有意に悪化し、有意短縮なし。全8ケースfingerprint一致、既存Reverb4テスト・4rate/200万frameの履歴更新比較は合格。assemblyではbranch数32→24に減った一方、命令数333→362へ増えた。

## 測定条件

- 基準：`35565996c789b326635a6fec7ac0af038726d84d`（source SHA-256 `0dba08c8772a9d169289447cf125361e69d28188d2cfb0dcce1fd17c229e940a`）。
- 候補：`5db7491ad993246b4d7ba04dee7acc1ada9d1481`（source SHA-256 `09e45b3970844697e97025228e46147ea9378aedc56f007f0685777932876cb1`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111332`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの読書き位置の参照を再利用の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E32-reverb-cells/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 15.880±0.277 | 16.333±0.223 | +0.453±0.361 | [+0.194, +0.711] | 3.966 (9) | 0.01965 | 悪化 |
| saw-chords | 159.979±0.422 | 160.297±0.715 | +0.318±0.546 | [-0.072, +0.708] | 1.842 (9) | 0.4345 | 差未検出 |
| reverb-pad | 251.578±9.373 | 250.859±0.472 | -0.719±9.562 | [-7.559, +6.121] | -0.238 (9) | 1 | 差未検出 |
| chain-pad | 265.920±0.264 | 269.206±0.811 | +3.286±0.653 | [+2.819, +3.753] | 15.924 (9) | 5.363e-07 | 悪化 |
| release-tail | 69.315±4.484 | 70.539±0.493 | +1.224±4.097 | [-1.707, +4.154] | 0.945 (9) | 1 | 差未検出 |
| auto-reverb-mix | 312.450±0.699 | 317.183±1.175 | +4.733±1.493 | [+3.665, +5.801] | 10.026 (9) | 2.45e-05 | 悪化 |
| auto-chorus-depth | 314.695±1.239 | 314.832±0.971 | +0.137±1.260 | [-0.765, +1.039] | 0.344 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 267.246±2.582 | 265.713±0.755 | -1.533±2.524 | [-3.338, +0.272] | -1.921 (9) | 0.4345 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E32-reverb-cells/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E32-reverb-cells/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E32-reverb-cells/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
