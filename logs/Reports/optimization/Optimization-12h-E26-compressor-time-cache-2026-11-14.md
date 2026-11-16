# E26-compressor-time-cache：Compressorの未変更時間換算を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Threshold等の変更でもAttack/Releaseの正規化値からの対数換算を繰り返す。

## 変更と評価

既存の物理値を取得し、共有変更maskにAttack/Releaseがあるときだけ換算する。各slotの更新結果を全体換算と照合するテストを追加した。

採用しない。Compressor Thresholdは266.156→255.302 nsへ短縮したが、Reverb Mixが+3.201 ns、Chorus Depthが+1.225 nsと有意に悪化した。7ケース全fingerprint一致、Effects10テスト合格。

## 測定条件

- 基準：`35565996c789b326635a6fec7ac0af038726d84d`（source SHA-256 `0dba08c8772a9d169289447cf125361e69d28188d2cfb0dcce1fd17c229e940a`）。
- 候補：`3b6890095c099a414b76d4de3c4d19754bb9c03c`（source SHA-256 `d786679a39fd281c5972d3bb553d065768badc79f4264639c987ec018986132c`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111326`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Compressorの未変更時間換算を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E26-compressor-time-cache/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 266.197±0.476 | 266.212±0.389 | +0.015±0.601 | [-0.415, +0.445] | 0.081 (9) | 1 | 差未検出 |
| auto-drive | 250.876±1.359 | 251.399±1.269 | +0.524±0.771 | [-0.028, +1.075] | 2.148 (9) | 0.1807 | 差未検出 |
| auto-mix | 250.986±0.889 | 251.189±0.601 | +0.203±1.187 | [-0.647, +1.052] | 0.540 (9) | 1 | 差未検出 |
| auto-reverb-mix | 312.315±1.437 | 315.516±0.599 | +3.201±1.624 | [+2.039, +4.362] | 6.233 (9) | 0.0009161 | 悪化 |
| auto-chorus-depth | 314.372±1.128 | 315.598±0.695 | +1.225±1.146 | [+0.406, +2.045] | 3.382 (9) | 0.04052 | 悪化 |
| auto-phaser-center | 239.041±0.598 | 239.637±0.782 | +0.596±0.770 | [+0.045, +1.147] | 2.448 (9) | 0.1475 | 差未検出 |
| auto-compressor-threshold | 266.156±0.654 | 255.302±0.670 | -10.854±0.570 | [-11.261, -10.446] | -60.225 (9) | 3.385e-12 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E26-compressor-time-cache/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E26-compressor-time-cache/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E26-compressor-time-cache/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
