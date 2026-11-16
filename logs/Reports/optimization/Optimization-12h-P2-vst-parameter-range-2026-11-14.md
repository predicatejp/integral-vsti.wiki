# P2-vst-parameter-range：VST3オートメーション区間でパラメータsnapshotを保持

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

通常パラメータを連続変更するVST3経路は、同じ区間内でも各sampleでSynthの134値snapshotを再取得していた。

## 変更と評価

区間開始で1回だけ値を取得し、キューの値とProgramによるresetを同じローカル配列へ適用する。イベント境界・0sample flushでは現在値から開始する。

P1比の実VST3 ABI追加6条件で2短縮・4差未検出・0悪化、全60音声ペアbit一致。Volumeは78.81→72.13 ns、Reverb Mixは145.48→137.51 ns。既存SDKのPitch/Program試験はfloat32/64で通過。無変更経路のP1側悪化も解消するP3との組合せをC25へ直接比較する。

## 測定条件

- 基準：`f79686edd9accde36118360bad8eb3734c2e1db2`（source SHA-256 `4e5f4ecfe822ccef38d2c40ce96bba50acada5a0bcf36a57617e5958161d8956`）。
- 候補：`3a429f26da5de282e69e096c39c0c80608d96839`（source SHA-256 `00a91e14642b915488f3e8b51aa96a82cad2f4180b54cd81f2acf03807215523`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111350`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![VST3オートメーション区間でパラメータsnapshotを保持の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P2-vst-parameter-range/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| pitch-mono | 46.809±0.692 | 46.972±0.721 | +0.163±1.150 | [-0.660, +0.985] | 0.448 (9) | 1 | 差未検出 |
| pitch-poly | 308.293±1.137 | 308.966±1.493 | +0.673±1.924 | [-0.703, +2.049] | 1.106 (9) | 1 | 差未検出 |
| volume-mono | 78.806±3.740 | 72.132±3.098 | -6.673±5.029 | [-10.271, -3.076] | -4.196 (9) | 0.01159 | 短縮 |
| pitch-volume | 94.915±2.460 | 92.560±6.809 | -2.355±7.975 | [-8.060, +3.351] | -0.934 (9) | 1 | 差未検出 |
| reverb-mix | 145.476±1.754 | 137.513±1.308 | -7.963±1.602 | [-9.109, -6.817] | -15.718 (9) | 4.507e-07 | 短縮 |
| constant-mono | 15.888±0.199 | 15.911±0.085 | +0.023±0.214 | [-0.130, +0.176] | 0.334 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P2-vst-parameter-range/measurements.json)（38 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P2-vst-parameter-range/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P2-vst-parameter-range/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
