# P3-vst-automation-dispatch-windows：VST3配送の整理をWindowsで比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Linuxで有効なPitch専用配送と区間snapshot保持が、Windows MSVCの実VST3 callbackでも有効か確認する。

## 変更と評価

C25とP3のrelease cdylibをMSVC ABIとstatic UCRTで構築し、公式SDKの同じ6条件probeからprocessを呼ぶ。

追加VST3 ABI6条件の10ブロック比較は5短縮・1差未検出・0悪化、全60音声ペアbit一致。Pitch単音100.50→75.20 ns、多音360.77→336.38 ns、Volume84.21→73.39 ns、Pitch+Volume128.03→124.15 ns、Reverb Mix155.64→145.31 ns。無変更単音15.83→15.98 nsは差未検出。C25/P3の既存Pitch/Programおよび追加Program/Pitch/Range/Volume/Note境界検査はfloat32/64で成功。Linuxでも6条件すべて短縮しており、最終統合候補とする。

## 測定条件

- 基準：`73b0ffa29e6ad723d86a354b62b41eb97340aa64`（source SHA-256 `319729bd5e7ddb13d2b52706a88aa59dcfe9d79574f6c632c2412a9007eaeb13`）。
- 候補：`b9322d00e3d4e1ff91972985db2a9e05d23f0021`（source SHA-256 `0cc54250b9e510d5cfec3b3af96da62d261510339d6afad83dbc8074fc4f2331`）。
- Intel(R) Core(TM) i9-14900K、Windows x86_64 MSVC via Wine 11.0; static UCRT、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111353`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![VST3配送の整理をWindowsで比較の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P3-vst-automation-dispatch-windows/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| pitch-mono | 100.498±0.210 | 75.201±0.156 | -25.297±0.326 | [-25.531, -25.064] | -245.139 (9) | 9.551e-18 | 短縮 |
| pitch-poly | 360.767±0.186 | 336.381±0.359 | -24.386±0.400 | [-24.672, -24.100] | -192.672 (9) | 6.951e-17 | 短縮 |
| volume-mono | 84.205±0.104 | 73.393±0.168 | -10.812±0.223 | [-10.971, -10.652] | -153.257 (9) | 4.36e-16 | 短縮 |
| pitch-volume | 128.032±0.102 | 124.155±2.421 | -3.877±2.414 | [-5.604, -2.151] | -5.080 (9) | 0.001326 | 短縮 |
| reverb-mix | 155.635±0.556 | 145.309±0.243 | -10.326±0.617 | [-10.768, -9.885] | -52.912 (9) | 4.638e-12 | 短縮 |
| constant-mono | 15.829±0.054 | 15.976±0.318 | +0.147±0.321 | [-0.083, +0.377] | 1.447 (9) | 0.1817 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P3-vst-automation-dispatch-windows/measurements.json)（38 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P3-vst-automation-dispatch-windows/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/P3-vst-automation-dispatch-windows/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
