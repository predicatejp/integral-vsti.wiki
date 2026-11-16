# E6-slots-borrow：slot定義配列のコピーを省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

setter内で720 byteの定数表をコピーしている。

## 変更と評価

into_iterから参照走査へ変更する。

単独採用しない。3ケースで短縮した一方、Reverb Mixは全10組で悪化し、平均差は約+12 nsだった。E7の固定slot配送へ進む。 再現用patchはmain d937f28に対する完全差分。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`d937f28ad00e755a1aefd7c0c01dd967464a630a`＋下記ソース差分（source SHA-256 `abe8cb7d8b5162d4272520e3a8c1ba5e15541287d53bf0772c13466a000b2ed9`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111306`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![slot定義配列のコピーを省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E6-slots-borrow/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 315.739±2.109 | 316.172±3.092 | +0.434±1.932 | [-0.949, +1.816] | 0.710 (9) | 0.5563 | 差未検出 |
| auto-drive | 350.491±4.703 | 343.447±3.564 | -7.043±2.190 | [-8.610, -5.477] | -10.172 (9) | 2.172e-05 | 短縮 |
| auto-mix | 350.766±2.332 | 344.241±2.614 | -6.526±3.467 | [-9.006, -4.045] | -5.952 (9) | 0.001289 | 短縮 |
| auto-reverb-mix | 459.447±1.953 | 471.613±12.388 | +12.166±12.919 | [+2.925, +21.408] | 2.978 (9) | 0.062 | 差未検出 |
| auto-chorus-depth | 458.029±3.544 | 463.099±10.435 | +5.070±10.626 | [-2.531, +12.671] | 1.509 (9) | 0.4969 | 差未検出 |
| auto-phaser-center | 372.878±4.338 | 365.448±3.275 | -7.430±6.055 | [-11.761, -3.099] | -3.880 (9) | 0.01864 | 短縮 |
| auto-compressor-threshold | 418.618±2.914 | 415.744±8.124 | -2.874±7.875 | [-8.508, +2.759] | -1.154 (9) | 0.5563 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E6-slots-borrow/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E6-slots-borrow/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
