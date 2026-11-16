# E39-chorus-tuple：Chorusの内部ステレオ呼出しをレジスタで渡す

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

非inlineのChorus処理では配列引数・戻り値にメモリを介し、入出力のロードとストアを必要とする。

## 変更と評価

公開の配列APIを小さいinline入口として維持し、元の処理本体をscalar入力・tuple戻り値のprivateメソッドへ移す。演算順序と状態は維持し、処理本体の命令数は130から126になった。

統合比較候補。8ケース中2ケースで短縮、悪化検出0。chain-padは−1.454 ns、sine-monoは−0.617 ns。Chorus/Flangerの平均は約2 ns減ったが分散が大きく多重比較補正後の有意差を検出しなかった。全fingerprint一致、Chorus3テストと4rate/200万frameの更新・reset比較もbit一致。

## 測定条件

- 基準：`53b54d4f826abbe3dba6e46248ea28853102211c`（source SHA-256 `225175bef0c4a3e2c9c92ded6d770fa72736b4c93a9b212996d03f328a5ab02d`）。
- 候補：`a99959ebdb7ac43571a57b7bc5e00454ed5d714e`（source SHA-256 `e36fd29a272d2230cc4037478f90a7b13a7157858672b05ecd1e68b683e80dd0`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111339`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Chorusの内部ステレオ呼出しをレジスタで渡すの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E39-chorus-tuple/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 17.290±0.117 | 16.673±0.305 | -0.617±0.377 | [-0.887, -0.347] | -5.170 (9) | 0.004108 | 短縮 |
| saw-chords | 165.092±0.333 | 164.846±0.355 | -0.246±0.546 | [-0.636, +0.145] | -1.422 (9) | 0.5661 | 差未検出 |
| slow-pad | 244.744±1.544 | 243.971±0.518 | -0.773±1.148 | [-1.595, +0.048] | -2.129 (9) | 0.2484 | 差未検出 |
| chorus-pad | 250.623±2.442 | 248.424±0.237 | -2.200±2.454 | [-3.955, -0.444] | -2.835 (9) | 0.1174 | 差未検出 |
| flanger-lead | 39.740±2.656 | 37.631±0.343 | -2.109±2.676 | [-4.024, -0.195] | -2.492 (9) | 0.1714 | 差未検出 |
| chain-pad | 272.114±0.284 | 270.661±0.562 | -1.454±0.534 | [-1.836, -1.072] | -8.612 (9) | 9.776e-05 | 短縮 |
| auto-reverb-mix | 312.822±5.486 | 311.097±0.520 | -1.725±5.545 | [-5.692, +2.241] | -0.984 (9) | 0.7017 | 差未検出 |
| auto-chorus-depth | 313.828±0.598 | 313.911±2.687 | +0.083±2.803 | [-1.922, +2.088] | 0.094 (9) | 0.9274 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E39-chorus-tuple/measurements.json)（47 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E39-chorus-tuple/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E39-chorus-tuple/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
