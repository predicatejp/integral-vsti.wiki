# E28-chorus-equality：Chorus設定の重複同値判定を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Effectsが変更を確認した後、Chorus入口でも6field全体を比較し、さらに更新対象ごとの比較を行う。

## 変更と評価

冒頭の全体同値判定3行を除き、Time/DepthとRate/Detuneの係数更新判定を維持する。

採用保留。標準8ケースでは短縮も悪化も検出せず、全fingerprint一致。単体setterの同値・Depth・Mix更新は短縮したが、標準スイートでの効果の代わりにはしない。200万frameの通常更新はbit一致。±0のみの変更では零の符号bitを保持する動作が変わるが、数値誤差は0。

## 測定条件

- 基準：`35565996c789b326635a6fec7ac0af038726d84d`（source SHA-256 `0dba08c8772a9d169289447cf125361e69d28188d2cfb0dcce1fd17c229e940a`）。
- 候補：`72c6cc3e8d0a782ebd183dc6baafdee4fadffb20`（source SHA-256 `3e71308e7dfa4589f2b0345565564d8415fbb96655326a64a130ab471fa3e1d1`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111328`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Chorus設定の重複同値判定を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E28-chorus-equality/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 15.940±0.298 | 15.867±0.267 | -0.073±0.366 | [-0.335, +0.189] | -0.630 (9) | 1 | 差未検出 |
| saw-chords | 159.918±0.225 | 159.993±0.150 | +0.076±0.226 | [-0.086, +0.238] | 1.056 (9) | 1 | 差未検出 |
| slow-pad | 238.227±0.343 | 238.110±0.295 | -0.117±0.384 | [-0.391, +0.157] | -0.964 (9) | 1 | 差未検出 |
| chorus-pad | 244.958±1.760 | 244.714±0.817 | -0.244±1.873 | [-1.584, +1.096] | -0.412 (9) | 1 | 差未検出 |
| flanger-lead | 38.058±0.207 | 38.002±0.186 | -0.056±0.265 | [-0.246, +0.133] | -0.670 (9) | 1 | 差未検出 |
| chain-pad | 265.970±0.347 | 266.453±1.271 | +0.483±1.442 | [-0.549, +1.515] | 1.058 (9) | 1 | 差未検出 |
| auto-reverb-mix | 312.908±2.205 | 313.193±0.685 | +0.285±1.866 | [-1.050, +1.620] | 0.483 (9) | 1 | 差未検出 |
| auto-chorus-depth | 314.333±0.666 | 314.653±1.035 | +0.320±1.491 | [-0.746, +1.387] | 0.679 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E28-chorus-equality/measurements.json)（47 KiB）。
- 上図・表は標準41ケースから選択した8ケースの音声生成測定。別の単体setter測定は2,000,000回/試行・10 ms burn-in・10対応block・5秒cooldownとし、単位はns/callである。標準スイートのns/stereo sampleとは合算・同列比較しない。
- 単体測定の[全結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E28-chorus-equality/component-measurements.json)、[Rust probe](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E28-chorus-equality/chorus-equality-bench.rs)、[実行・統計計算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E28-chorus-equality/chorus-equality-bench.py)。元probe/binary SHA、before/after source SHA、コンパイラ・flagsは全結果に記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E28-chorus-equality/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E28-chorus-equality/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
