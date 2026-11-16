# V2-envelope-remaining：Envelopeの残りsample数を再利用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

線形区間内でも同じ時間換算と除算が繰り返される。

## 変更と評価

区間開始時に傾きを計算し、既存の残りsample数を使う。Stateサイズは維持する。

統合候補。7ケースで短縮。追加348条件の音声比較では最大絶対差1.98e−10、float32丸め後1.86e−9で目標内。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`e228892bc87d2f94b50a2bf397dca5b1126defe9`（source SHA-256 `9a1818af617238c932dcd34113546179c452d02d7d3b7c87d604d2be30e7aa27`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `11131502`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Envelopeの残りsample数を再利用の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V2-envelope-remaining/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 19.011±1.371 | 17.176±0.201 | -1.834±1.400 | [-2.836, -0.833] | -4.142 (9) | 0.01005 | 短縮 |
| saw-chords | 194.615±2.875 | 188.232±1.249 | -6.383±3.125 | [-8.618, -4.147] | -6.459 (9) | 0.0009354 | 短縮 |
| slow-pad | 286.207±1.140 | 277.969±1.378 | -8.238±1.407 | [-9.245, -7.232] | -18.515 (9) | 1.612e-07 | 短縮 |
| phase-mod-bell | 86.268±0.903 | 83.908±0.512 | -2.360±1.200 | [-3.218, -1.501] | -6.216 (9) | 0.001091 | 短縮 |
| chain-pad | 315.389±1.562 | 306.620±1.508 | -8.770±1.189 | [-9.620, -7.919] | -23.327 (9) | 2.328e-08 | 短縮 |
| release-tail | 73.823±1.210 | 72.096±0.498 | -1.726±1.234 | [-2.609, -0.843] | -4.423 (9) | 0.008322 | 短縮 |
| auto-cutoff | 279.514±2.567 | 269.192±7.041 | -10.321±6.499 | [-14.970, -5.673] | -5.022 (9) | 0.0043 | 短縮 |
| auto-cutoff-amount | 337.844±3.515 | 340.753±14.004 | +2.909±14.080 | [-7.163, +12.982] | 0.653 (9) | 0.6085 | 差未検出 |
| auto-width | 297.030±17.146 | 291.002±1.339 | -6.028±17.497 | [-18.545, +6.488] | -1.090 (9) | 0.6085 | 差未検出 |
| auto-reverb-mix | 460.859±3.506 | 463.638±1.781 | +2.779±3.663 | [+0.159, +5.399] | 2.399 (9) | 0.1199 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V2-envelope-remaining/measurements.json)（59 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V2-envelope-remaining/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
