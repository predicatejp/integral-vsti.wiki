# P1-vst-pitch-only：Pitch専用キューで全パラメータ配送を省略

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

PitchのみのVST3オートメーションでも各sampleで134値のsnapshotをコピーし、変更されていない通常パラメータを比較していた。

## 変更と評価

Pitchだけが変化する区間を判定し、pitch bend更新とsample生成だけに配送する。Programや通常パラメータとの混在は既存処理を使う。

標準41ケースとは別の実VST3 ABI 6条件を10ブロックで比較。2短縮・3差未検出・1悪化、60ペア音声bit一致。Pitch単音75.87→46.97 ns、多音341.42→308.28 ns。無変更単音15.56→15.77 nsは有意悪化したため、このままでは採用せず無変更区間を先に判定するP3へ進む。初回測定中に別agentのCPU分析が重なったため初回データを採否から除外し、同じ6条件・seed・10ブロックを全再実行した。既存SDKのPitch/Program試験はfloat32/64とも通過。

## 測定条件

- 基準：`73b0ffa29e6ad723d86a354b62b41eb97340aa64`（source SHA-256 `319729bd5e7ddb13d2b52706a88aa59dcfe9d79574f6c632c2412a9007eaeb13`）。
- 候補：`f79686edd9accde36118360bad8eb3734c2e1db2`（source SHA-256 `4e5f4ecfe822ccef38d2c40ce96bba50acada5a0bcf36a57617e5958161d8956`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111348`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Pitch専用キューで全パラメータ配送を省略の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P1-vst-pitch-only/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| pitch-mono | 75.865±0.529 | 46.966±0.737 | -28.899±0.742 | [-29.430, -28.368] | -123.133 (9) | 4.684e-15 | 短縮 |
| pitch-poly | 341.423±0.967 | 308.283±1.204 | -33.140±1.247 | [-34.032, -32.248] | -84.044 (9) | 1.211e-13 | 短縮 |
| volume-mono | 78.471±1.178 | 77.865±0.424 | -0.606±1.259 | [-1.506, +0.295] | -1.522 (9) | 0.4871 | 差未検出 |
| pitch-volume | 95.416±2.183 | 94.632±0.891 | -0.785±2.630 | [-2.666, +1.097] | -0.944 (9) | 0.7401 | 差未検出 |
| reverb-mix | 146.259±0.959 | 146.823±2.119 | +0.564±2.017 | [-0.879, +2.007] | 0.884 (9) | 0.7401 | 差未検出 |
| constant-mono | 15.555±0.213 | 15.765±0.173 | +0.210±0.133 | [+0.115, +0.305] | 5.014 (9) | 0.002901 | 悪化 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P1-vst-pitch-only/measurements.json)（38 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P1-vst-pitch-only/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P1-vst-pitch-only/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
