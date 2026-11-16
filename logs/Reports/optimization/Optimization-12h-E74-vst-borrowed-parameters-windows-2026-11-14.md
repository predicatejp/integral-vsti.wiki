# E74-vst-borrowed-parameters-windows：WindowsのVST設定配送を参照渡しへ変更

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

区間内で設定配列を保持しても、Synthへのby-value呼出し直前に1072byteのmemcpyが毎sample残る。

## 変更と評価

Synthに参照引数のapply_parametersを置き、既存set_parametersをinline wrapperとする。実際のVST自動化配送は保持している配列を参照で渡す。通常の標準41ケースの呼出し方は維持する。

採否には使用しない。計測付近に同じ担当者がlock外でassemblyテキスト解析を2回行い、2回目（UTC23:34:12.79〜12.86）が直接重複した。全10blockの原データを保持し、同じseedで全6条件をclean版へ再測定する。元の観測値は3短縮・3差未検出・0悪化検出、全60音声ペアbit一致。

## 測定条件

- 基準：`b9322d00e3d4e1ff91972985db2a9e05d23f0021`（source SHA-256 `0cc54250b9e510d5cfec3b3af96da62d261510339d6afad83dbc8074fc4f2331`）。
- 候補：`3e0271056718f96fa904de2f5f86081ecfdc4615`（source SHA-256 `79a1b2a5afbf15494d31e7081a77e11c415b9701150f5414ed98fb6ffcefaa91`）。
- Intel(R) Core(TM) i9-14900K、Windows x86_64 MSVC via Wine 11.0; static UCRT、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111375`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![WindowsのVST設定配送を参照渡しへ変更の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters-windows/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| pitch-mono | 75.135±0.064 | 75.179±0.190 | +0.044±0.208 | [-0.105, +0.192] | 0.667 (9) | 0.5216 | 差未検出 |
| pitch-poly | 336.191±0.467 | 338.506±2.880 | +2.316±2.531 | [+0.505, +4.127] | 2.893 (9) | 0.05337 | 差未検出 |
| volume-mono | 73.231±0.142 | 66.358±0.192 | -6.873±0.276 | [-7.071, -6.675] | -78.648 (9) | 2.638e-13 | 短縮 |
| pitch-volume | 124.467±2.412 | 117.712±1.119 | -6.754±2.826 | [-8.776, -4.733] | -7.558 (9) | 0.000139 | 短縮 |
| reverb-mix | 144.703±0.402 | 138.584±0.682 | -6.119±0.840 | [-6.720, -5.518] | -23.028 (9) | 1.305e-08 | 短縮 |
| constant-mono | 15.795±0.101 | 15.705±0.102 | -0.090±0.125 | [-0.180, -0.001] | -2.282 (9) | 0.09684 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters-windows/measurements.json)（39 KiB）。
既存の標準41ケースとは別のVST ABI6条件。公式SDK C++ fixtureからrelease cdylibのprocess全体を計測。48kHz、buffer256、2秒分の準備生成、各run10ms burn-in後4秒分生成、10ブロック、各ブロック内無作為順、5秒cooldown。対応t検定・Holm補正。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters-windows/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters-windows/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
