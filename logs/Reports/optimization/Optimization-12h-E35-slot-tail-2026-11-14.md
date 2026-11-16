# E35-slot-tail：無関係なDistortionとスロット状態の更新を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

他FXだけの操作でも、slot末尾でDistortion設定のコピーとkind/reset判定を繰り返す。

## 変更と評価

Kind/Distortionが未変更で、slotが発音開始済みまたはOffなら末尾更新を省く。未発音のactive slotが必要とするresetは維持する。guard6行と初回発音前の設定変更を全3slotで検証する26行testを追加した。

採用候補として保留。8ケース中Phaser Centerが−4.173 ns、Compressor Thresholdが−3.114 nsと有意短縮し、有意悪化0。目標未達のReverb Mixは+1.080 ns、Chorus Depthは+0.443 nsで差未検出。全fingerprint一致、対象cloneの再compileを確認したEffects10テスト合格。

## 測定条件

- 基準：`53b54d4f826abbe3dba6e46248ea28853102211c`（source SHA-256 `225175bef0c4a3e2c9c92ded6d770fa72736b4c93a9b212996d03f328a5ab02d`）。
- 候補：`a3a1eda4ed1834bc9538e571f76e3bc434ddf52e`（source SHA-256 `bf4a9c528f35b44de29df4ef1db33ffbea970f3a3bf882ba47f3c7da434afb59`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111335`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![無関係なDistortionとスロット状態の更新を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E35-slot-tail/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 272.013±0.351 | 272.196±0.367 | +0.183±0.534 | [-0.199, +0.565] | 1.084 (9) | 0.6344 | 差未検出 |
| auto-drive | 248.332±0.908 | 249.494±1.975 | +1.163±2.345 | [-0.515, +2.840] | 1.568 (9) | 0.6053 | 差未検出 |
| auto-mix | 248.038±0.830 | 249.196±1.412 | +1.158±1.823 | [-0.146, +2.462] | 2.009 (9) | 0.4531 | 差未検出 |
| auto-delay-feedback | 83.752±0.437 | 84.496±1.635 | +0.744±1.750 | [-0.507, +1.996] | 1.345 (9) | 0.6344 | 差未検出 |
| auto-reverb-mix | 311.461±0.999 | 312.542±1.040 | +1.080±1.729 | [-0.157, +2.317] | 1.975 (9) | 0.4531 | 差未検出 |
| auto-chorus-depth | 313.549±0.761 | 313.992±0.603 | +0.443±1.045 | [-0.305, +1.190] | 1.340 (9) | 0.6344 | 差未検出 |
| auto-phaser-center | 239.135±3.764 | 234.962±1.000 | -4.173±3.116 | [-6.402, -1.944] | -4.234 (9) | 0.01535 | 短縮 |
| auto-compressor-threshold | 251.197±1.539 | 248.084±1.081 | -3.114±1.532 | [-4.210, -2.018] | -6.428 (9) | 0.0009703 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E35-slot-tail/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E35-slot-tail/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E35-slot-tail/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
