# E74-vst-borrowed-parameters：VSTオートメーションで設定配列を参照渡しする

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

区間内で設定配列を保持しても、Synthへのby-value呼出し直前に1072byteのmemcpyが毎sample残る。

## 変更と評価

Synthに参照引数のapply_parametersを置き、既存set_parametersをinline wrapperとする。実際のVST自動化配送は保持している配列を参照で渡す。通常の標準41ケースの呼出し方は維持する。

保留。P3基準の追加VST6条件では3短縮・2差未検出・1悪化。Volume −7.782ns、Pitch+Volume −10.848ns、Reverb Mix −10.020nsだが、無変更単音は+0.730nsの有意悪化。全60音声ペアbit一致。既存と追加Program/Pitch/Range/Volume/Note境界のABI確認は両sideでfloat32/64通過。 通常の系列処理とSynth setterの命令列・stackは同一で、配置が32byte変わっている。現行の統合候補との組合せを別比較する。

## 測定条件

- 基準：`b9322d00e3d4e1ff91972985db2a9e05d23f0021`（source SHA-256 `0cc54250b9e510d5cfec3b3af96da62d261510339d6afad83dbc8074fc4f2331`）。
- 候補：`3e0271056718f96fa904de2f5f86081ecfdc4615`（source SHA-256 `79a1b2a5afbf15494d31e7081a77e11c415b9701150f5414ed98fb6ffcefaa91`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111374`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![VSTオートメーションで設定配列を参照渡しするの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| pitch-mono | 46.681±0.664 | 46.861±1.499 | +0.180±1.194 | [-0.674, +1.034] | 0.476 (9) | 0.6452 | 差未検出 |
| pitch-poly | 310.336±3.697 | 307.726±1.187 | -2.611±4.207 | [-5.620, +0.399] | -1.962 (9) | 0.1627 | 差未検出 |
| volume-mono | 71.476±0.527 | 63.694±3.017 | -7.782±3.341 | [-10.172, -5.391] | -7.365 (9) | 0.0001278 | 短縮 |
| pitch-volume | 89.896±1.123 | 79.049±1.164 | -10.848±1.433 | [-11.873, -9.823] | -23.941 (9) | 9.245e-09 | 短縮 |
| reverb-mix | 136.758±1.097 | 126.738±1.307 | -10.020±0.928 | [-10.683, -9.356] | -34.158 (9) | 4.677e-10 | 短縮 |
| constant-mono | 15.420±0.051 | 16.150±0.092 | +0.729±0.115 | [+0.648, +0.811] | 20.136 (9) | 3.421e-08 | 悪化 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters/measurements.json)（38 KiB）。
既存の標準41ケースとは別のVST ABI6条件。公式SDK C++ fixtureからrelease cdylibのprocess全体を計測。48kHz、buffer256、2秒分の準備生成、各run10ms burn-in後4秒分生成、10ブロック、各ブロック内無作為順、5秒cooldown。対応t検定・Holm補正。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
