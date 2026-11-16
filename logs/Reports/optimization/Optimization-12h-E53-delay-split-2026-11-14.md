# E53-delay-split：Delayの整数位置と小数部を時間変更時に分割

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

一定のDelay Timeでも毎sampleでfloat→u32、u32→float、小数部の差引きを繰り返す。

## 変更と評価

from/toを整数位置と小数部のpairに変更し、update_timeで従来と同じ順に分割する。requestedはその関数内だけで必要なためlocalへ移す。State+8B、+18/−22行。hot kernel207→192命令、float/int変換4命令を除去。

保留。干渉を除いた全8ケース再測定ではchain-pad−0.769ns（Holm p=.00264）の1短縮、他7差未検出、悪化検出0。DelayLead−0.219nsは未検出、PingpongKeys+0.497nsはHolm p=.05238。State+8Bを追加する対象利益の根拠は小さく、原測定の有意悪化判定も採否には用いない。全fingerprint一致、Delay7テスト・4rate200万frame bit一致。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`d33a38ea7f74b7ca4c21a0a152f005afd285913b`（source SHA-256 `cc51fa65c89ae10e3ff9c84ea509f8add7541ed02db5a5e50be03875e6c46ed5`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111353`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Delayの整数位置と小数部を時間変更時に分割の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E53-delay-split/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 13.710±0.237 | 13.939±0.178 | +0.229±0.318 | [+0.001, +0.456] | 2.273 (9) | 0.2455 | 差未検出 |
| delay-lead | 32.958±0.148 | 32.739±0.264 | -0.219±0.262 | [-0.406, -0.032] | -2.643 (9) | 0.1608 | 差未検出 |
| ping-pong-keys | 85.730±0.310 | 86.227±0.385 | +0.497±0.458 | [+0.169, +0.824] | 3.432 (9) | 0.05238 | 差未検出 |
| chain-pad | 261.701±0.293 | 260.933±0.275 | -0.769±0.433 | [-1.079, -0.459] | -5.609 (9) | 0.002645 | 短縮 |
| chain-lead | 65.773±0.556 | 65.416±0.269 | -0.357±0.569 | [-0.764, +0.051] | -1.982 (9) | 0.2455 | 差未検出 |
| auto-delay-feedback | 77.506±1.262 | 76.488±0.578 | -1.018±1.505 | [-2.095, +0.059] | -2.139 (9) | 0.2455 | 差未検出 |
| auto-reverb-mix | 296.245±0.778 | 295.693±0.976 | -0.552±1.116 | [-1.350, +0.246] | -1.564 (9) | 0.3046 | 差未検出 |
| auto-chorus-depth | 291.699±1.322 | 290.745±1.498 | -0.954±1.950 | [-2.350, +0.441] | -1.547 (9) | 0.3046 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E53-delay-split/measurements.json)（48 KiB）。
原測定20:10:20〜20:11:19はrootの共通lock外の処理20:10:37.288〜20:11:03.424 UTCと重複したため採否から除外。元JSONを保持し、同じ8ケース・10block・seedをcleanとして全体再実行した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E53-delay-split/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E53-delay-split/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
