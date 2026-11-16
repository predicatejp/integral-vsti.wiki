# E1-conversions：エフェクトの係数換算を項目別に省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Mixだけの変更でもDecayやDampingなどの係数を換算している。

## 変更と評価

各コンポーネントで変更された設定に対応する換算だけを実行する。

棄却。3ケースは短縮したがChorusとPhaserで有意に悪化した。 再現用patchはmain d937f28に対する完全差分。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`d937f28ad00e755a1aefd7c0c01dd967464a630a`＋下記ソース差分（source SHA-256 `94605fd825d0073a520500a5f76c267315d2970357969a7aad2fa4586669a03a`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111301`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![エフェクトの係数換算を項目別に省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E1-conversions/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 313.604±0.534 | 321.108±21.336 | +7.504±21.023 | [-7.536, +22.543] | 1.129 (9) | 0.5765 | 差未検出 |
| auto-drive | 361.835±42.189 | 348.770±1.838 | -13.065±40.503 | [-42.039, +15.909] | -1.020 (9) | 0.5765 | 差未検出 |
| auto-mix | 349.631±1.933 | 338.799±1.663 | -10.832±2.392 | [-12.544, -9.121] | -14.320 (9) | 1.181e-06 | 短縮 |
| auto-reverb-mix | 458.330±1.516 | 453.737±1.734 | -4.593±2.138 | [-6.123, -3.063] | -6.792 (9) | 0.0004784 | 短縮 |
| auto-chorus-depth | 455.283±6.750 | 463.557±0.905 | +8.275±6.384 | [+3.708, +12.841] | 4.099 (9) | 0.008042 | 悪化 |
| auto-phaser-center | 370.212±1.826 | 373.426±0.839 | +3.214±1.793 | [+1.931, +4.497] | 5.668 (9) | 0.001226 | 悪化 |
| auto-compressor-threshold | 416.683±1.154 | 408.862±3.438 | -7.821±4.010 | [-10.690, -4.953] | -6.169 (9) | 0.0008249 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E1-conversions/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E1-conversions/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
