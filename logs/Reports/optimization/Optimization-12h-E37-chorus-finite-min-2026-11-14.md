# E37-chorus-finite-min：Chorusの有限範囲でNaN選択処理を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Time/Depthと準備済みレートが検証されていても、可変同士のf64::minがNaN処理用の論理命令を生成する。

## 変更と評価

center−1が有限かつ正になる契約の範囲で、同じ小さい値を有限値selectから選ぶ。set_parametersの命令数131→125、cmpunordsdとand命令が消えてminsd1つになった。

採用しない。8ケース全てで有意差を検出せず、Chorus Depthは点推定+1.275 nsで短縮しなかった。全fingerprint一致、対象cloneを再compileしたChorus3テストと4rate/200万frameの更新・reset比較は合格。

## 測定条件

- 基準：`53b54d4f826abbe3dba6e46248ea28853102211c`（source SHA-256 `225175bef0c4a3e2c9c92ded6d770fa72736b4c93a9b212996d03f328a5ab02d`）。
- 候補：`7b4e0d14395a2b498b6805330909a5aa44fbe752`（source SHA-256 `1880358be176ebf8b140f50309f1d949739b8ca434978d8a68aabda571c38dab`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111337`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Chorusの有限範囲でNaN選択処理を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E37-chorus-finite-min/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 17.370±0.278 | 17.158±0.379 | -0.212±0.553 | [-0.607, +0.183] | -1.213 (9) | 0.9249 | 差未検出 |
| saw-chords | 165.053±0.302 | 165.188±0.294 | +0.135±0.333 | [-0.103, +0.373] | 1.284 (9) | 0.9249 | 差未検出 |
| slow-pad | 243.861±0.246 | 244.903±2.121 | +1.042±2.128 | [-0.480, +2.565] | 1.549 (9) | 0.7915 | 差未検出 |
| chorus-pad | 249.931±0.243 | 250.273±0.243 | +0.342±0.338 | [+0.100, +0.584] | 3.201 (9) | 0.08654 | 差未検出 |
| flanger-lead | 39.197±0.469 | 39.095±0.265 | -0.102±0.438 | [-0.415, +0.211] | -0.737 (9) | 0.9249 | 差未検出 |
| chain-pad | 272.009±0.249 | 272.548±0.940 | +0.539±1.029 | [-0.197, +1.275] | 1.657 (9) | 0.7915 | 差未検出 |
| auto-reverb-mix | 311.459±0.687 | 311.063±0.713 | -0.396±1.026 | [-1.130, +0.338] | -1.220 (9) | 0.9249 | 差未検出 |
| auto-chorus-depth | 313.243±0.379 | 314.519±1.091 | +1.275±1.324 | [+0.328, +2.222] | 3.047 (9) | 0.09704 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E37-chorus-finite-min/measurements.json)（47 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E37-chorus-finite-min/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E37-chorus-finite-min/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
