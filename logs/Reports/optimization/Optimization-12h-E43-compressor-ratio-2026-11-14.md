# E43-compressor-ratio：CompressorのRatio係数を変更時に保持する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

圧縮域では1−1/Ratioの同じ値をサンプルごとに除算している。

## 変更と評価

元の計算式のままRatio変更時に係数を計算し、Stateに8Bを追加する。微小Kneeの逆数を取らず、従来の曲線除算を維持する。process_sampleは91→86命令、divsdは2→1。

採用しない。8ケースすべてで有意差を検出せず、CompBassは−0.736 ns、CompChordsは−0.014 ns、autoThresholdは−1.091 nsだった。状態増加を正当化する速度改善の根拠がない。全fingerprint一致、Compressor4テスト、4rate/200万frameでRatio・微小Kneeを含む全設定変更とresetのbit一致を確認。

## 測定条件

- 基準：`31082c9625f5615e0d9da111cf6feb070d6469d5`（source SHA-256 `544da57f0149ecaa120c7102db838ae8b4920cb99f831d16ceb4c4a6fdc71d8b`）。
- 候補：`71e4c809a12293768bda840fbeb60d0056455040`（source SHA-256 `d2e917553efa43ab8e9ba29e4cdd8fd53c2894019bb79033fda1fe57687bbcb7`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111343`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![CompressorのRatio係数を変更時に保持するの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E43-compressor-ratio/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 14.679±0.252 | 14.663±0.278 | -0.016±0.432 | [-0.326, +0.293] | -0.119 (9) | 1 | 差未検出 |
| saw-chords | 156.603±0.673 | 157.195±2.378 | +0.592±2.503 | [-1.199, +2.383] | 0.748 (9) | 1 | 差未検出 |
| compressor-bass | 47.642±2.538 | 46.906±0.267 | -0.736±2.626 | [-2.614, +1.142] | -0.886 (9) | 1 | 差未検出 |
| compressor-chords | 167.834±0.245 | 167.820±0.342 | -0.014±0.477 | [-0.355, +0.327] | -0.094 (9) | 1 | 差未検出 |
| chain-pad | 263.999±0.579 | 263.736±0.545 | -0.263±0.696 | [-0.761, +0.235] | -1.193 (9) | 1 | 差未検出 |
| auto-reverb-mix | 306.337±26.265 | 297.195±1.488 | -9.142±26.288 | [-27.947, +9.663] | -1.100 (9) | 1 | 差未検出 |
| auto-chorus-depth | 300.540±3.198 | 299.106±2.148 | -1.434±3.949 | [-4.259, +1.391] | -1.148 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 240.482±2.524 | 239.391±1.729 | -1.091±3.153 | [-3.346, +1.165] | -1.094 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E43-compressor-ratio/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E43-compressor-ratio/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E43-compressor-ratio/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
