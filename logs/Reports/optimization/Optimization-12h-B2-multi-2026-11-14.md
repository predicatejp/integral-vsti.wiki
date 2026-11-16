# B2-multi：共有maskの複数設定同時変更

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

単項目の変更に偏らず、複数群が同時に変わる場合を確認する。

## 変更と評価

同じ追加5ケースのハーネスを比較前後へ適用する。

複数変更4ケースで短縮、未変更setterは差未検出。全50ペアの音声fingerprintが一致した。

## 測定条件

- 基準：`cd923304c8f74c7c6296c9bef7f029a848e803c6`（source SHA-256 `a4aa333ac011a6ff04712a1ad1186627a6a5330a74c5adb53558049418dedb9d`）。
- 候補：`5cd374ed1a609c3709c415611a7a498573b301de`（source SHA-256 `ce3cbdb0d203d3ee908cf6f54b37290db294af45d49b20806cc58da298e991d5`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111312`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![共有maskの複数設定同時変更の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B2-multi/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| multi-voice | 356.054±3.204 | 343.608±1.304 | -12.446±3.440 | [-14.907, -9.986] | -11.442 (9) | 3.712e-06 | 短縮 |
| multi-eq-reverb | 486.874±2.776 | 469.772±4.839 | -17.102±4.197 | [-20.104, -14.100] | -12.887 (9) | 2.093e-06 | 短縮 |
| multi-three-effects | 399.563±6.039 | 375.736±1.798 | -23.827±6.418 | [-28.419, -19.236] | -11.740 (9) | 3.712e-06 | 短縮 |
| multi-level-pan | 310.245±1.499 | 302.740±1.733 | -7.505±2.060 | [-8.979, -6.032] | -11.524 (9) | 3.712e-06 | 短縮 |
| unchanged-every-sample | 243.932±3.385 | 244.587±0.463 | +0.655±3.494 | [-1.845, +3.154] | 0.592 (9) | 0.5682 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B2-multi/measurements.json)（31 KiB）。
- 同時変更4条件と未変更setter1条件の追加ハーネスを両実装で共用した。標準41ケースとは別の検定群として評価した。ハーネスのSHA-256と全条件はJSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B2-multi/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B2-multi/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
