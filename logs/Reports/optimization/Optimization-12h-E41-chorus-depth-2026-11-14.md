# E41-chorus-depth：Chorus Depthだけの変更を直接反映する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Depthオートメーションで他5設定の換算と構造体の配送、Timeからのcenter再計算、Rate更新判定まで毎sample繰り返す。

## 変更と評価

Depthだけの変更時は既存centerとrateからdepth係数だけ更新し、他fieldも変わる場合は従来の全設定setterへ戻す。runtime +14/−4行、状態増加なし。

統合比較候補。auto-chorus-depthは314.603→307.726 ns（差−6.877 ns、Holm p=.00283）、他7ケースで悪化を検出せず。全fingerprint一致。専用setterと全設定setterの履歴比較を含むChorus4テスト、4rate/200万frameで全設定・Depth・resetを変更する差分検証はbit一致。

## 測定条件

- 基準：`53b54d4f826abbe3dba6e46248ea28853102211c`（source SHA-256 `225175bef0c4a3e2c9c92ded6d770fa72736b4c93a9b212996d03f328a5ab02d`）。
- 候補：`1dbf0b7b4084a2acad0139f340d9ead22afc9ca6`（source SHA-256 `c37c100d40504a5a1f2fe2f02f2f08dbb7251ce0c78551aaa2619a027c814e16`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111341`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Chorus Depthだけの変更を直接反映するの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E41-chorus-depth/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 272.747±0.859 | 272.171±0.422 | -0.577±0.937 | [-1.247, +0.093] | -1.947 (9) | 0.5005 | 差未検出 |
| auto-drive | 248.237±0.361 | 248.641±0.785 | +0.403±0.694 | [-0.093, +0.900] | 1.837 (9) | 0.5005 | 差未検出 |
| auto-mix | 248.127±0.395 | 248.654±0.915 | +0.527±0.868 | [-0.094, +1.148] | 1.918 (9) | 0.5005 | 差未検出 |
| auto-delay-feedback | 84.330±0.463 | 84.434±0.650 | +0.104±1.018 | [-0.624, +0.832] | 0.324 (9) | 1 | 差未検出 |
| auto-reverb-mix | 311.585±0.848 | 312.296±0.523 | +0.710±0.944 | [+0.035, +1.386] | 2.379 (9) | 0.2889 | 差未検出 |
| auto-chorus-depth | 314.603±2.623 | 307.726±2.641 | -6.877±3.914 | [-9.677, -4.077] | -5.556 (9) | 0.00283 | 短縮 |
| auto-phaser-center | 237.582±1.245 | 237.774±1.031 | +0.192±1.533 | [-0.905, +1.289] | 0.396 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 251.560±2.176 | 250.899±0.702 | -0.661±2.222 | [-2.250, +0.929] | -0.940 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E41-chorus-depth/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E41-chorus-depth/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E41-chorus-depth/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
