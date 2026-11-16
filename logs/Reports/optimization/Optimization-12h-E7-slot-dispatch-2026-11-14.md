# E7-slot-dispatch：slot別設定更新を固定indexへ展開

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

slot定義のコピーと不連続indexの再走査が繰り返される。

## 変更と評価

3slotの更新をconst indexへ展開し、連続群ごとに変更検出する。遅延補償数は種類変更時だけ更新する。

統合候補。6オートメーション条件すべてで有意に短縮し、fingerprintは一致した。 再現用patchはmain d937f28に対する完全差分。

## 測定条件

- 基準：`d937f28ad00e755a1aefd7c0c01dd967464a630a`（source SHA-256 `ad505104d4b0cdfb2a4771cd6fde0cf13e2887e635d27883ab279af007fcac97`）。
- 候補：`d937f28ad00e755a1aefd7c0c01dd967464a630a`＋下記ソース差分（source SHA-256 `d57b944bfd9af8fd8a63c7be61b2521a5d5622a7e3b7851f3e04d5cf0dcdb4bc`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111307`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![slot別設定更新を固定indexへ展開の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E7-slot-dispatch/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 314.136±0.529 | 315.650±2.355 | +1.514±2.370 | [-0.181, +3.209] | 2.020 (9) | 0.07408 | 差未検出 |
| auto-drive | 349.337±1.841 | 325.258±2.223 | -24.079±1.934 | [-25.463, -22.695] | -39.363 (9) | 1.315e-10 | 短縮 |
| auto-mix | 351.616±3.369 | 326.692±5.178 | -24.924±7.087 | [-29.994, -19.855] | -11.121 (9) | 4.403e-06 | 短縮 |
| auto-reverb-mix | 464.754±18.514 | 434.941±2.238 | -29.813±17.940 | [-42.647, -16.979] | -5.255 (9) | 0.001048 | 短縮 |
| auto-chorus-depth | 453.957±2.100 | 435.208±5.779 | -18.749±5.014 | [-22.335, -15.162] | -11.825 (9) | 3.49e-06 | 短縮 |
| auto-phaser-center | 370.116±1.383 | 341.526±0.795 | -28.590±1.551 | [-29.699, -27.480] | -58.308 (9) | 4.526e-12 | 短縮 |
| auto-compressor-threshold | 417.899±2.618 | 386.785±5.035 | -31.114±4.931 | [-34.641, -27.586] | -19.953 (9) | 4.635e-08 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E7-slot-dispatch/measurements.json)（42 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E7-slot-dispatch/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
