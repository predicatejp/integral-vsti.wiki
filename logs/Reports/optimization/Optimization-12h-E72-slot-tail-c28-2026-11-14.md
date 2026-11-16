# E72-slot-tail-c28：現行構成で未変更スロット末尾更新を省く比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

他FXだけの操作でもDistortion設定の同値書戻しとkind/reset判定を繰り返す。

## 変更と評価

E35と同じ6行guardをC28の直接setter構成へ適用し、開始済みまたはOffでKind/Distortion未変更の場合だけ末尾更新を省く。初回処理前のactive slotはresetを維持。proxyは1744→1793命令、stack344B。

不採用。8ケース1短縮2悪化。autoComp−2.702nsに対しautoDelay+1.611ns、autoReverb+1.716ns。全fingerprint一致、Effects11unitと3rate/748509frameの全設定・初期化・交換比較もbit一致。

## 測定条件

- 基準：`b319cb33ac01d3a31433c54d992a447fed8cef0d`（source SHA-256 `382dd4443d3e405c7072a3b3f56823aa81c1e43ef1ccd4d622798605975ed0fb`）。
- 候補：`49e93ae1ba10f42a09a8037450c468db44b5e912`（source SHA-256 `ee1b137a6631899ddce7eb6fe592c685459de77a0853cad3de86d0aa8a6c0501`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111372`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![現行構成で未変更スロット末尾更新を省く比較の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E72-slot-tail-c28/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 259.820±1.709 | 258.962±0.356 | -0.859±1.886 | [-2.208, +0.490] | -1.440 (9) | 0.5511 | 差未検出 |
| auto-drive | 236.129±2.679 | 235.577±1.656 | -0.551±1.786 | [-1.829, +0.727] | -0.976 (9) | 0.7095 | 差未検出 |
| auto-mix | 227.737±0.624 | 228.988±1.668 | +1.251±1.828 | [-0.057, +2.559] | 2.164 (9) | 0.2936 | 差未検出 |
| auto-delay-feedback | 76.664±0.332 | 78.275±0.748 | +1.611±0.852 | [+1.002, +2.221] | 5.980 (9) | 0.00166 | 悪化 |
| auto-reverb-mix | 293.526±0.539 | 295.242±1.038 | +1.716±1.403 | [+0.712, +2.720] | 3.866 (9) | 0.02288 | 悪化 |
| auto-chorus-depth | 288.643±1.043 | 290.517±2.837 | +1.874±2.764 | [-0.103, +3.851] | 2.144 (9) | 0.2936 | 差未検出 |
| auto-phaser-center | 215.976±0.584 | 215.429±2.209 | -0.547±2.489 | [-2.327, +1.234] | -0.695 (9) | 0.7095 | 差未検出 |
| auto-compressor-threshold | 237.315±1.280 | 234.613±0.451 | -2.702±1.556 | [-3.815, -1.588] | -5.489 (9) | 0.002699 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E72-slot-tail-c28/measurements.json)（48 KiB）。
E35の元8ケースを事前固定しseed2026111372で10ブロックを新規取得。直接setter後の末尾更新を省ける代わりに分岐コードが増えるため、静的命令数だけで利益を判断しない。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E72-slot-tail-c28/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E72-slot-tail-c28/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
