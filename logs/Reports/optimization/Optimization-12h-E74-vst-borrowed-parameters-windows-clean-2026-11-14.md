# E74-vst-borrowed-parameters-windows-clean：Windowsの参照設定配送を同条件で再測定

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

区間内で設定配列を保持しても、Synthへのby-value呼出し直前に1072byteのmemcpyが毎sample残る。

## 変更と評価

Synthに参照引数のapply_parametersを置き、既存set_parametersをinline wrapperとする。実際のVST自動化配送は保持している配列を参照で渡す。通常の標準41ケースの呼出し方は維持する。

同じ6条件・seed2026111375・10blockの全計画を再測定した。3短縮・2差未検出・1悪化。Volume −6.843ns、Pitch+Volume −6.647ns、Reverb Mix −6.490nsだが、Pitch多音が+1.615ns（Holm p=.000131）悪化したため、このP3構成での採用は見送る。全60音声ペアbit一致、前後の既存・追加ABI検査はfloat32/64で成功。元の測定はlock外解析と重複したため採否から外し、原データを保持した。

## 測定条件

- 基準：`b9322d00e3d4e1ff91972985db2a9e05d23f0021`（source SHA-256 `0cc54250b9e510d5cfec3b3af96da62d261510339d6afad83dbc8074fc4f2331`）。
- 候補：`3e0271056718f96fa904de2f5f86081ecfdc4615`（source SHA-256 `79a1b2a5afbf15494d31e7081a77e11c415b9701150f5414ed98fb6ffcefaa91`）。
- Intel(R) Core(TM) i9-14900K、Windows x86_64 MSVC via Wine 11.0; static UCRT、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111375`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Windowsの参照設定配送を同条件で再測定の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters-windows-clean/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| pitch-mono | 75.140±0.066 | 75.166±0.202 | +0.026±0.163 | [-0.091, +0.143] | 0.499 (9) | 0.6295 | 差未検出 |
| pitch-poly | 335.950±0.249 | 337.565±0.572 | +1.615±0.670 | [+1.135, +2.094] | 7.618 (9) | 0.0001307 | 悪化 |
| volume-mono | 73.172±0.128 | 66.329±0.232 | -6.843±0.186 | [-6.976, -6.710] | -116.406 (9) | 7.763e-15 | 短縮 |
| pitch-volume | 124.426±2.771 | 117.779±1.435 | -6.647±3.115 | [-8.875, -4.419] | -6.749 (9) | 0.0002513 | 短縮 |
| reverb-mix | 144.825±0.164 | 138.335±0.141 | -6.490±0.244 | [-6.665, -6.315] | -84.005 (9) | 1.216e-13 | 短縮 |
| constant-mono | 15.903±0.229 | 15.733±0.107 | -0.170±0.235 | [-0.338, -0.002] | -2.290 (9) | 0.09551 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters-windows-clean/measurements.json)（38 KiB）。
既存の標準41ケースとは別のVST ABI6条件。公式SDK C++ fixtureからrelease cdylibのprocess全体を計測。48kHz、buffer256、2秒分の準備生成、各run10ms burn-in後4秒分生成、10ブロック、各ブロック内無作為順、5秒cooldown。対応t検定・Holm補正。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters-windows-clean/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E74-vst-borrowed-parameters-windows-clean/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
