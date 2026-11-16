# E1b-conversions：Clipperの換算条件を修正

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

他の項目の変更にもClipper換算が実行される。

## 変更と評価

Clipper変更時だけ換算する条件をE1へ追加する。

保留。MixとCompressorは短縮したがChorusの点推定悪化が残り、統合採用しない。 再現用patchはmain d937f28に対する完全差分。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`88cfb054b91fdbdfda2cadb4689b041bf28b0b73`（source SHA-256 `36f17d2ea792a4e0058fa4e8ac82e31552d843ed56c33deb1f45d7474499b6d8`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111302`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Clipperの換算条件を修正の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E1b-conversions/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 315.734±3.225 | 315.668±1.114 | -0.067±3.112 | [-2.293, +2.160] | -0.068 (9) | 1 | 差未検出 |
| auto-drive | 350.792±3.404 | 349.666±2.783 | -1.126±3.858 | [-3.886, +1.634] | -0.923 (9) | 1 | 差未検出 |
| auto-mix | 350.647±1.559 | 339.726±2.605 | -10.920±2.915 | [-13.005, -8.835] | -11.849 (9) | 6.005e-06 | 短縮 |
| auto-reverb-mix | 459.995±2.717 | 455.631±3.385 | -4.363±4.636 | [-7.680, -1.047] | -2.976 (9) | 0.07076 | 差未検出 |
| auto-chorus-depth | 454.864±2.655 | 467.661±12.763 | +12.797±13.338 | [+3.256, +22.339] | 3.034 (9) | 0.07076 | 差未検出 |
| auto-phaser-center | 372.024±3.323 | 373.185±4.988 | +1.161±4.909 | [-2.351, +4.672] | 0.748 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 418.870±3.301 | 410.071±4.072 | -8.799±5.299 | [-12.590, -5.008] | -5.251 (9) | 0.003163 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E1b-conversions/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E1b-conversions/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
