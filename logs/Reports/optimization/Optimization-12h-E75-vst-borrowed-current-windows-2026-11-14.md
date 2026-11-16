# E75-vst-borrowed-current-windows：現行のVST参照配送をWindowsで比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

参照渡しのコピー省略と、現在の疎な設定保存を組み合わせた実VST処理の速度を確認する。

## 変更と評価

Synthに参照引数のapply_parametersを置き、既存set_parametersをinline wrapperとする。実際のVST自動化配送は保持している配列を参照で渡す。通常の標準41ケースの呼出し方は維持する。

C34基準の全6条件・10block比較は3短縮・2差未検出・1悪化。Volume69.54→63.16ns、Pitch+Volume115.65→108.15ns、Reverb Mix137.19→130.83ns。一方、Pitchのみの多音は238.38→238.96ns（+0.576ns、+0.24%、Holm p=.00151）悪化した。全60音声ペアbit一致、既存と混在ABI検査は両sideでfloat32/64成功。Linuxは5短縮0悪化だったが、両OSを合わせた採用判断は保留する。

## 測定条件

- 基準：`5a6f15e7ea51ce20485c94f03c180937141b26a1`（source SHA-256 `2d4fa0ab21de9cdee9833d454aa9a70c3e88158c1b795dbbfcb46a30f51422ba`）。
- 候補：`d4dcc94390a202ebf671ca40a20a25fc59348bf8`（source SHA-256 `142e668350d3eacec6c8a62d50912b66dda5269662e8f7a14c183ed750ef40c8`）。
- Intel(R) Core(TM) i9-14900K、Windows x86_64 MSVC via Wine 11.0; static UCRT、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111377`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![現行のVST参照配送をWindowsで比較の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E75-vst-borrowed-current-windows/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| pitch-mono | 66.257±0.124 | 66.402±0.161 | +0.145±0.207 | [-0.003, +0.293] | 2.216 (9) | 0.1078 | 差未検出 |
| pitch-poly | 238.382±0.258 | 238.958±0.176 | +0.576±0.344 | [+0.330, +0.822] | 5.288 (9) | 0.001506 | 悪化 |
| volume-mono | 69.542±0.132 | 63.156±0.153 | -6.386±0.148 | [-6.491, -6.280] | -136.538 (9) | 1.849e-15 | 短縮 |
| pitch-volume | 115.645±1.667 | 108.151±0.074 | -7.495±1.670 | [-8.690, -6.300] | -14.188 (9) | 7.312e-07 | 短縮 |
| reverb-mix | 137.188±0.248 | 130.828±0.192 | -6.360±0.317 | [-6.587, -6.133] | -63.357 (9) | 1.534e-12 | 短縮 |
| constant-mono | 14.853±0.408 | 14.662±0.087 | -0.191±0.383 | [-0.465, +0.083] | -1.574 (9) | 0.1498 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E75-vst-borrowed-current-windows/measurements.json)（38 KiB）。
既存の標準41ケースとは別のVST ABI6条件。公式SDK C++ fixtureからrelease cdylibのprocess全体を計測。48kHz、buffer256、2秒分の準備生成、各run10ms burn-in後4秒分生成、10ブロック、各ブロック内無作為順、5秒cooldown。対応t検定・Holm補正。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E75-vst-borrowed-current-windows/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E75-vst-borrowed-current-windows/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
