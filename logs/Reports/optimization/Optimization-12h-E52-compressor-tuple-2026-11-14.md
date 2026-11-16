# E52-compressor-tuple：Compressorのステレオ戻り値をレジスタで渡す

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

非inlineの配列APIは入力と返却のためメモリを経由する。

## 変更と評価

既存の配列APIをinline wrapperにし、内部呼出しをscalar引数・tuple返却へ変更。追加Stateなし、+10/−2行。kernelは91→85命令、stack72→80B。

不採用。8ケースすべて差未検出で、対象のauto-compressor-thresholdも平均+1.182ns。命令削減が処理時間の短縮に結び付かなかった。全fingerprint一致、Compressor4テスト、全パラメータ変更・極小Knee・resetを含む4rate計200万frameでbit一致。

## 測定条件

- 基準：`31082c9625f5615e0d9da111cf6feb070d6469d5`（source SHA-256 `544da57f0149ecaa120c7102db838ae8b4920cb99f831d16ceb4c4a6fdc71d8b`）。
- 候補：`4943cf0f982d860f41288bebde4b2b6993824841`（source SHA-256 `33c96b2f5f84ab7ce088d4ab6fed9d756167752b1af3e2c511ce1b547dda3e62`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111352`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Compressorのステレオ戻り値をレジスタで渡すの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E52-compressor-tuple/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 14.806±0.247 | 15.098±0.792 | +0.292±0.895 | [-0.348, +0.933] | 1.033 (9) | 1 | 差未検出 |
| saw-chords | 156.531±0.691 | 156.653±0.461 | +0.122±0.764 | [-0.424, +0.669] | 0.506 (9) | 1 | 差未検出 |
| compressor-bass | 47.559±2.885 | 47.941±2.697 | +0.383±4.147 | [-2.584, +3.349] | 0.292 (9) | 1 | 差未検出 |
| compressor-chords | 169.682±3.110 | 167.888±0.373 | -1.794±3.305 | [-4.158, +0.571] | -1.716 (9) | 0.6014 | 差未検出 |
| chain-pad | 263.487±0.317 | 264.526±2.752 | +1.039±2.767 | [-0.940, +3.019] | 1.188 (9) | 1 | 差未検出 |
| auto-reverb-mix | 297.683±1.050 | 298.965±1.126 | +1.282±1.801 | [-0.007, +2.570] | 2.250 (9) | 0.3569 | 差未検出 |
| auto-chorus-depth | 299.615±0.833 | 300.551±0.928 | +0.936±1.369 | [-0.043, +1.915] | 2.162 (9) | 0.3569 | 差未検出 |
| auto-compressor-threshold | 239.319±0.609 | 240.500±1.090 | +1.182±1.260 | [+0.280, +2.083] | 2.965 (9) | 0.1267 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E52-compressor-tuple/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E52-compressor-tuple/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E52-compressor-tuple/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
