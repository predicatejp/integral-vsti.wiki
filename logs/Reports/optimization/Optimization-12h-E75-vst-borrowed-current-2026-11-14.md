# E75-vst-borrowed-current：現行の疎保存とVST参照配送を組み合わせる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

参照渡しのコピー省略と、現在の疎な設定保存を組み合わせた実VST処理の速度を確認する。

## 変更と評価

Synthに参照引数のapply_parametersを置き、既存set_parametersをinline wrapperとする。実際のVST自動化配送は保持している配列を参照で渡す。通常の標準41ケースの呼出し方は維持する。

C34基準の独立した固定比較は5短縮・1差未検出・0悪化。Volume65.13→57.44ns、Pitch+Volume81.34→71.43ns、Reverb Mix136.08→124.02ns、Pitch多音214.09→212.62ns、無変更単音14.98→14.71ns。全60音声ペアbit一致。P3での旧構成は有意悪化があったため、根拠を混同せず別ページに保持する。 WindowsではPitch多音の+0.576nsを検出したため、両OSを合わせた採用判断は保留する。

## 測定条件

- 基準：`5a6f15e7ea51ce20485c94f03c180937141b26a1`（source SHA-256 `2d4fa0ab21de9cdee9833d454aa9a70c3e88158c1b795dbbfcb46a30f51422ba`）。
- 候補：`d4dcc94390a202ebf671ca40a20a25fc59348bf8`（source SHA-256 `142e668350d3eacec6c8a62d50912b66dda5269662e8f7a14c183ed750ef40c8`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111376`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![現行の疎保存とVST参照配送を組み合わせるの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E75-vst-borrowed-current/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| pitch-mono | 43.526±0.788 | 43.281±0.133 | -0.245±0.854 | [-0.856, +0.366] | -0.907 (9) | 0.388 | 差未検出 |
| pitch-poly | 214.085±0.612 | 212.618±0.811 | -1.468±0.826 | [-2.059, -0.876] | -5.615 (9) | 0.0009837 | 短縮 |
| volume-mono | 65.127±0.238 | 57.439±0.234 | -7.688±0.428 | [-7.994, -7.381] | -56.798 (9) | 4.91e-12 | 短縮 |
| pitch-volume | 81.343±0.221 | 71.426±3.133 | -9.917±3.116 | [-12.146, -7.688] | -10.065 (9) | 1.356e-05 | 短縮 |
| reverb-mix | 136.075±0.565 | 124.017±1.226 | -12.058±0.809 | [-12.637, -11.480] | -47.136 (9) | 2.18e-11 | 短縮 |
| constant-mono | 14.980±0.188 | 14.710±0.088 | -0.270±0.170 | [-0.391, -0.148] | -5.030 (9) | 0.001418 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E75-vst-borrowed-current/measurements.json)（38 KiB）。
既存の標準41ケースとは別のVST ABI6条件。公式SDK C++ fixtureからrelease cdylibのprocess全体を計測。48kHz、buffer256、2秒分の準備生成、各run10ms burn-in後4秒分生成、10ブロック、各ブロック内無作為順、5秒cooldown。対応t検定・Holm補正。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E75-vst-borrowed-current/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E75-vst-borrowed-current/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
