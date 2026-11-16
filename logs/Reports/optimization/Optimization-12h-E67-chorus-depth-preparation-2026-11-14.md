# E67-chorus-depth-preparation：Chorus Depth更新の初期化判定を省く比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

準備済みのDepthオートメーションでも、sample rate=0かどうかを毎回判定している。

## 変更と評価

Depthを保存して係数を常に再計算する。準備前の一時係数はprepareが再構築する。setter wrapper19→14命令、追加Stateなし。

不採用。8ケース全て差未検出、autoChorus平均−1.538nsでもHolm=.904。全fingerprint一致、Chorus4unitとdebug/release各200万frameでbit一致したが、短縮を確認できず初期化前の係数の扱いを変える必要はない。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`64ade8311b7cec89ab9605406d7f1d3761206fa2`（source SHA-256 `9725af252e6504f4939f0f2c58d3774cd8eb672b5935d8a10be513ae64993593`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111367`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Chorus Depth更新の初期化判定を省く比較の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E67-chorus-depth-preparation/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 262.345±0.566 | 261.863±0.740 | -0.482±0.950 | [-1.161, +0.197] | -1.605 (9) | 1 | 差未検出 |
| auto-drive | 237.938±0.591 | 238.132±1.248 | +0.194±1.288 | [-0.727, +1.116] | 0.477 (9) | 1 | 差未検出 |
| auto-mix | 232.111±3.382 | 231.449±0.966 | -0.662±2.657 | [-2.563, +1.239] | -0.788 (9) | 1 | 差未検出 |
| auto-delay-feedback | 77.382±0.738 | 77.299±1.030 | -0.083±1.329 | [-1.034, +0.868] | -0.198 (9) | 1 | 差未検出 |
| auto-reverb-mix | 297.670±2.639 | 298.387±2.495 | +0.717±3.153 | [-1.538, +2.973] | 0.719 (9) | 1 | 差未検出 |
| auto-chorus-depth | 292.467±2.773 | 290.929±0.699 | -1.538±2.770 | [-3.519, +0.443] | -1.756 (9) | 0.904 | 差未検出 |
| auto-phaser-center | 218.488±0.937 | 218.706±0.866 | +0.218±1.142 | [-0.599, +1.035] | 0.603 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 238.958±1.059 | 239.106±0.843 | +0.148±1.263 | [-0.756, +1.051] | 0.369 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E67-chorus-depth-preparation/measurements.json)（48 KiB）。
new→set_depth→不正prepare→processは前後とも準備前のpanicで値を返さない。通常prepare後・reset・発音中の不正prepare・全設定とDepth単独変更を照合。asm初回は小関数が独立出力されず解析が停止したため、明示呼出しwrapperで再出力し19→14命令を確認した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E67-chorus-depth-preparation/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E67-chorus-depth-preparation/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
