# B3-multi：16値maskの同時変更と無変更

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

変更のないsetterでmask固定費が増えないか確認する。

## 変更と評価

B2と同じ追加5ケースを使い、16値packを評価する。

複数変更4ケースで短縮。一方、無変更setterは242.77→244.63 nsへ有意に悪化。統合版でもこの境界条件を別途確認する。

## 測定条件

- 基準：`cd923304c8f74c7c6296c9bef7f029a848e803c6`（source SHA-256 `a4aa333ac011a6ff04712a1ad1186627a6a5330a74c5adb53558049418dedb9d`）。
- 候補：`105421e29fd8b312b0c476fbb6bdd167249c60fe`（source SHA-256 `1d3bd60a98b53a3f759eff5d63b0549cfbd68b125aff800ef56aa7f2ee0561e9`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111314`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![16値maskの同時変更と無変更の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B3-multi/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| multi-voice | 355.688±0.654 | 343.932±1.202 | -11.755±1.582 | [-12.887, -10.624] | -23.505 (9) | 8.704e-09 | 短縮 |
| multi-eq-reverb | 485.623±1.505 | 467.307±1.182 | -18.316±1.600 | [-19.461, -17.172] | -36.196 (9) | 2.321e-10 | 短縮 |
| multi-three-effects | 398.287±3.164 | 375.475±0.538 | -22.812±3.138 | [-25.057, -20.567] | -22.987 (9) | 8.704e-09 | 短縮 |
| multi-level-pan | 309.800±1.529 | 300.338±0.659 | -9.462±1.591 | [-10.600, -8.323] | -18.802 (9) | 3.129e-08 | 短縮 |
| unchanged-every-sample | 242.766±0.523 | 244.631±2.085 | +1.866±2.482 | [+0.090, +3.641] | 2.377 (9) | 0.04144 | 悪化 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B3-multi/measurements.json)（31 KiB）。
- 同時変更4条件と未変更setter1条件の追加ハーネスを両実装で共用した。標準41ケースとは別の検定群として評価した。ハーネスのSHA-256と全条件はJSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B3-multi/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B3-multi/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
