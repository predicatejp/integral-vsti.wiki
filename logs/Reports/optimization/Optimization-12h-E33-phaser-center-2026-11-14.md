# E33-phaser-center：Phaser Centerだけの変更を直接反映する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Centerオートメーションで他4設定を換算し直し、Parametersを配送してRate変更を検査している。

## 変更と評価

Centerだけの変更時は型が決まった換算から既存Parameters.center_hzへ直接保存し、他fieldも変更時は全設定setterを使う。サンプル係数の64sample周期更新は維持。runtime +9/−4行、追加状態なし。

統合比較候補。7ケース中auto-phaser-centerが237.534→229.885 ns（差−7.649 ns、Holm p=1.92e−9）、悪化検出0。全fingerprint一致、更新方法間の履歴一致を含むPhaser5テスト合格。

## 測定条件

- 基準：`53b54d4f826abbe3dba6e46248ea28853102211c`（source SHA-256 `225175bef0c4a3e2c9c92ded6d770fa72736b4c93a9b212996d03f328a5ab02d`）。
- 候補：`c5a26510ff9f12e9b1b8c74de1a521f4a51d74f9`（source SHA-256 `f0139d390f812afd73b283aa19db7f66cedb3619a0669db24bb548512da81aeb`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111333`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Phaser Centerだけの変更を直接反映するの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E33-phaser-center/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 272.235±0.482 | 272.754±1.269 | +0.519±1.518 | [-0.567, +1.605] | 1.080 (9) | 1 | 差未検出 |
| auto-drive | 248.135±0.506 | 249.177±3.074 | +1.041±3.007 | [-1.110, +3.192] | 1.095 (9) | 1 | 差未検出 |
| auto-mix | 249.171±3.497 | 249.062±2.023 | -0.109±4.153 | [-3.080, +2.862] | -0.083 (9) | 1 | 差未検出 |
| auto-reverb-mix | 311.710±0.465 | 311.910±0.875 | +0.200±1.083 | [-0.575, +0.975] | 0.585 (9) | 1 | 差未検出 |
| auto-chorus-depth | 314.249±2.217 | 314.275±0.674 | +0.025±1.988 | [-1.397, +1.448] | 0.040 (9) | 1 | 差未検出 |
| auto-phaser-center | 237.534±0.651 | 229.885±0.487 | -7.649±0.816 | [-8.233, -7.066] | -29.661 (9) | 1.924e-09 | 短縮 |
| auto-compressor-threshold | 250.161±0.664 | 252.119±3.870 | +1.958±4.225 | [-1.064, +4.980] | 1.466 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E33-phaser-center/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E33-phaser-center/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E33-phaser-center/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
