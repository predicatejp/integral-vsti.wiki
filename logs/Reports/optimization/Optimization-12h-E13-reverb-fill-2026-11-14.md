# E13-reverb-fill：Reverbの履歴充填数を共有

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

8本の遅延線で充填待ち回数を個別に持っている。

## 変更と評価

共通の充填数と各線長から読出し可否を判定する。

棄却。状態は56 byte減るが有意な短縮は0、2ケースが悪化した。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`8fee9f525a8e894855d027f25450ccd172345563`（source SHA-256 `a144e8a8d0f9ab029220ea3206cfae707c7bd922a3a5f356c4e866011724a4e8`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111313`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの履歴充填数を共有の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E13-reverb-fill/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 17.985±0.324 | 18.265±0.374 | +0.279±0.591 | [-0.144, +0.702] | 1.493 (9) | 1 | 差未検出 |
| saw-chords | 192.733±0.564 | 193.720±2.142 | +0.987±2.301 | [-0.659, +2.633] | 1.356 (9) | 1 | 差未検出 |
| slow-pad | 286.241±3.766 | 285.737±1.522 | -0.503±3.711 | [-3.158, +2.152] | -0.429 (9) | 1 | 差未検出 |
| reverb-pad | 294.978±0.659 | 295.091±0.568 | +0.113±0.446 | [-0.206, +0.432] | 0.802 (9) | 1 | 差未検出 |
| chain-pad | 323.530±29.958 | 313.911±0.468 | -9.618±29.887 | [-30.998, +11.762] | -1.018 (9) | 1 | 差未検出 |
| chain-lead | 75.124±0.325 | 75.153±0.211 | +0.029±0.477 | [-0.312, +0.370] | 0.194 (9) | 1 | 差未検出 |
| auto-reverb-mix | 458.376±2.512 | 465.437±2.892 | +7.061±3.989 | [+4.208, +9.914] | 5.598 (9) | 0.002345 | 悪化 |
| auto-chorus-depth | 452.311±0.972 | 458.633±0.613 | +6.321±1.185 | [+5.474, +7.169] | 16.872 (9) | 3.237e-07 | 悪化 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E13-reverb-fill/measurements.json)（47 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E13-reverb-fill/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
