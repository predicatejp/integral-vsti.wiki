# P3-vst-automation-dispatch：VST3の無変更区間とオートメーション配送を整理

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

VST3の連続変更では各sampleで134値snapshotを取り直し、Pitchだけでも通常設定の比較へ配送していた。無変更区間への余分な判定も避けたい。

## 変更と評価

キューのない区間を最初に系列生成へ配送する。PitchのみはPitch更新とsample生成へ直接配送し、通常パラメータがある区間は1回取得したsnapshotを更新しながら使う。

C25を基準とした追加VST3 ABI6条件の10ブロック比較は6短縮・0悪化、全60音声ペアbit一致。Pitch単音76.41→46.90 ns、多音346.15→313.48 ns、Volume78.11→71.33 ns、Pitch+Volume94.01→90.72 ns、Reverb Mix146.12→136.72 ns、無変更単音15.56→15.45 ns。既存SDKのPitch/Program試験と、Program/Pitch/Range/VolumeおよびNote境界を組み合わせた追加回帰検査は、C25/P3の両方でfloat32/64通過。Windows版も5短縮・1差未検出・0悪化で、最終統合候補とする。

## 測定条件

- 基準：`73b0ffa29e6ad723d86a354b62b41eb97340aa64`（source SHA-256 `319729bd5e7ddb13d2b52706a88aa59dcfe9d79574f6c632c2412a9007eaeb13`）。
- 候補：`b9322d00e3d4e1ff91972985db2a9e05d23f0021`（source SHA-256 `0cc54250b9e510d5cfec3b3af96da62d261510339d6afad83dbc8074fc4f2331`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111351`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![VST3の無変更区間とオートメーション配送を整理の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P3-vst-automation-dispatch/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| pitch-mono | 76.412±2.874 | 46.896±0.832 | -29.516±2.679 | [-31.432, -27.599] | -34.840 (9) | 3.266e-10 | 短縮 |
| pitch-poly | 346.151±14.468 | 313.476±13.199 | -32.675±17.656 | [-45.306, -20.045] | -5.852 (9) | 0.0007293 | 短縮 |
| volume-mono | 78.110±0.356 | 71.334±0.629 | -6.776±0.596 | [-7.203, -6.350] | -35.969 (9) | 2.947e-10 | 短縮 |
| pitch-volume | 94.014±0.860 | 90.720±1.800 | -3.294±2.334 | [-4.964, -1.625] | -4.464 (9) | 0.003138 | 短縮 |
| reverb-mix | 146.117±2.920 | 136.716±0.955 | -9.401±3.262 | [-11.734, -7.068] | -9.114 (9) | 3.081e-05 | 短縮 |
| constant-mono | 15.560±0.119 | 15.445±0.067 | -0.115±0.137 | [-0.213, -0.018] | -2.674 (9) | 0.02545 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P3-vst-automation-dispatch/measurements.json)（38 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P3-vst-automation-dispatch/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P3-vst-automation-dispatch/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
