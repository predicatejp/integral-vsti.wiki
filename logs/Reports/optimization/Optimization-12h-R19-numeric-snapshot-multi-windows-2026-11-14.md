# R19-numeric-snapshot-multi-windows：変更値だけの設定保存で複数操作を比較（Windows）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

疎な設定保存が同時に複数の設定群を動かす場合にも有効か確かめる。

## 変更と評価

Linuxでは疎保存をinlineし、Windowsでは分離する。既存の5条件ハーネスで3〜4項目の同時変更と不変値の再送を前後同一条件で比較。

Windows MSVC/Wine 11の追加5条件で3短縮・2差未検出・悪化0、全50音声ペア一致。Voice設定−5.452ns、EQ/Reverb−2.452ns、Volume/Pan−5.115ns。全134項目の変更ではコピー単体が約29.7ns増えるため、常時すべてを書き換える用途の最適化ではない。

## 測定条件

- 基準：`73b0ffa29e6ad723d86a354b62b41eb97340aa64`（source SHA-256 `319729bd5e7ddb13d2b52706a88aa59dcfe9d79574f6c632c2412a9007eaeb13`）。
- 候補：`2a40834c55e648887bf5575afc4d26b069cae417`（source SHA-256 `35960a706e915d2ec6204b026b97f906381a53a35eeb97a8fa970048c0e91c30`）。
- Intel(R) Core(TM) i9-14900K、Windows x86_64 MSVC via Wine 11.0 (WineHQ bookworm 11.0.0.0)、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111454`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![変更値だけの設定保存で複数操作を比較（Windows）の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R19-numeric-snapshot-multi-windows/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| multi-voice | 376.537±2.500 | 371.085±0.911 | -5.452±2.791 | [-7.449, -3.456] | -6.178 (9) | 0.0004892 | 短縮 |
| multi-eq-reverb | 457.015±0.660 | 454.563±0.508 | -2.452±0.790 | [-3.017, -1.887] | -9.820 (9) | 1.664e-05 | 短縮 |
| multi-three-effects | 289.437±0.303 | 286.414±4.920 | -3.023±4.715 | [-6.396, +0.350] | -2.028 (9) | 0.1464 | 差未検出 |
| multi-level-pan | 264.447±1.929 | 259.332±0.918 | -5.115±1.290 | [-6.038, -4.192] | -12.535 (9) | 2.653e-06 | 短縮 |
| unchanged-every-sample | 195.724±0.307 | 195.900±0.753 | +0.176±0.897 | [-0.466, +0.818] | 0.620 (9) | 0.5504 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R19-numeric-snapshot-multi-windows/measurements.json)（31 KiB）。
標準41とは別の共通5ケース。全体設定の一括変更コストはR12へ記録。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R19-numeric-snapshot-multi-windows/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R19-numeric-snapshot-multi-windows/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
