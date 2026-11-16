# E42-reverb-tuple：Reverbの内部ステレオ受渡しをレジスタへ移す

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

非inlineの配列引数・戻り値ではステレオ値をメモリ経由で受け渡す。

## 変更と評価

公開の配列APIをinline入口として維持し、内部処理をscalar引数・tuple戻り値にする。計算順・状態は維持、runtime +11/−1行。カーネル命令数は333→332。

採用しない。8ケースすべてで有意差を検出せず、ReverbPad−0.078 ns、autoReverb+1.829 nsだった。全fingerprint一致、Reverb4テストと4rate/200万frameはbit一致だが、wrapper追加を正当化する速度利益がない。

## 測定条件

- 基準：`53b54d4f826abbe3dba6e46248ea28853102211c`（source SHA-256 `225175bef0c4a3e2c9c92ded6d770fa72736b4c93a9b212996d03f328a5ab02d`）。
- 候補：`3145990a26dfbea9901b826655a9b6409b2d7dba`（source SHA-256 `375bf22d01ea18081e341882a81f2e1a7ea158d9e7eb34688da146dc1789b55b`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111342`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの内部ステレオ受渡しをレジスタへ移すの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E42-reverb-tuple/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 17.260±0.330 | 17.194±0.312 | -0.066±0.417 | [-0.364, +0.232] | -0.501 (9) | 1 | 差未検出 |
| saw-chords | 165.244±0.450 | 165.391±0.780 | +0.147±1.039 | [-0.596, +0.890] | 0.448 (9) | 1 | 差未検出 |
| reverb-pad | 254.055±0.310 | 253.977±0.253 | -0.078±0.418 | [-0.377, +0.222] | -0.586 (9) | 1 | 差未検出 |
| chain-pad | 273.302±2.819 | 272.562±0.461 | -0.740±2.721 | [-2.686, +1.206] | -0.860 (9) | 1 | 差未検出 |
| release-tail | 67.970±0.291 | 68.023±0.251 | +0.053±0.420 | [-0.247, +0.354] | 0.402 (9) | 1 | 差未検出 |
| auto-reverb-mix | 312.222±3.264 | 314.051±3.309 | +1.829±2.201 | [+0.255, +3.403] | 2.629 (9) | 0.2194 | 差未検出 |
| auto-chorus-depth | 313.341±1.175 | 313.691±0.696 | +0.350±1.370 | [-0.630, +1.330] | 0.808 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 250.522±1.402 | 251.383±2.734 | +0.861±2.963 | [-1.259, +2.981] | 0.919 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E42-reverb-tuple/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E42-reverb-tuple/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E42-reverb-tuple/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
