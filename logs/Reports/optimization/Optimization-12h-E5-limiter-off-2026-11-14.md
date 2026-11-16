# E5-limiter-off：Limiter無効時のgain計算を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Limiter Offでも出力に使わないgainを求めている。

## 変更と評価

遅延と検出履歴は継続し、gain計算だけを省く。

採用を保留。8ケースで有意な短縮を検出しなかった。 再現用patchはmain d937f28に対する完全差分。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`d937f28ad00e755a1aefd7c0c01dd967464a630a`＋下記ソース差分（source SHA-256 `ccc3a8895a3100cae8264917a7fff335dff59372c56d23341ed09af98dafb8d1`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111305`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Limiter無効時のgain計算を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E5-limiter-off/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 18.422±0.459 | 18.148±0.279 | -0.274±0.499 | [-0.631, +0.083] | -1.734 (9) | 0.642 | 差未検出 |
| saw-chords | 193.961±1.367 | 193.026±1.024 | -0.935±1.150 | [-1.758, -0.112] | -2.571 (9) | 0.2412 | 差未検出 |
| slow-pad | 285.593±0.615 | 286.820±2.347 | +1.228±2.168 | [-0.323, +2.779] | 1.790 (9) | 0.642 | 差未検出 |
| limiter-chords | 196.126±9.068 | 194.058±1.385 | -2.068±8.233 | [-7.958, +3.821] | -0.794 (9) | 1 | 差未検出 |
| chain-pad | 315.797±3.138 | 316.092±2.319 | +0.295±2.783 | [-1.696, +2.286] | 0.335 (9) | 1 | 差未検出 |
| chain-lead | 75.563±0.448 | 75.227±0.394 | -0.336±0.466 | [-0.670, -0.003] | -2.281 (9) | 0.3393 | 差未検出 |
| idle-pad | 5.989±0.159 | 5.994±0.201 | +0.005±0.250 | [-0.174, +0.183] | 0.061 (9) | 1 | 差未検出 |
| auto-volume | 281.146±0.951 | 280.905±1.503 | -0.241±1.555 | [-1.354, +0.872] | -0.490 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E5-limiter-off/measurements.json)（47 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E5-limiter-off/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
