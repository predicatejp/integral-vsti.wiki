# E25-delay-cast：Delayの遅延位置をu32で換算

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Delayの分数位置から整数添字を得る処理にusize用の広い飽和変換が残る。

## 変更と評価

準備時の2^22 frame上限に合わせ、整数部分をu32へ換算してから添字へ拡張する。状態や補間式を追加せず、実装は+4/−2行。

小さい採用候補。8ケース中Delay Leadが35.408→34.897 nsへ有意に短縮し、7ケースは差未検出、有意悪化0。全fingerprint一致、Delayの既存6テスト合格。単独process_sampleの命令数は234→207。

## 測定条件

- 基準：`35565996c789b326635a6fec7ac0af038726d84d`（source SHA-256 `0dba08c8772a9d169289447cf125361e69d28188d2cfb0dcce1fd17c229e940a`）。
- 候補：`099302108ada93ba7a3a060b5af8f17fcc49f871`（source SHA-256 `7fe668a1d990759edb67ab74aa7f9e64cae648ed2f318e89c25b8b2aa0b62b56`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111325`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Delayの遅延位置をu32で換算の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E25-delay-cast/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 15.939±0.223 | 15.703±0.256 | -0.236±0.412 | [-0.531, +0.059] | -1.811 (9) | 0.5179 | 差未検出 |
| delay-lead | 35.408±0.320 | 34.897±0.195 | -0.511±0.392 | [-0.792, -0.231] | -4.121 (9) | 0.02074 | 短縮 |
| ping-pong-keys | 85.973±0.751 | 85.789±0.362 | -0.184±0.943 | [-0.859, +0.490] | -0.619 (9) | 1 | 差未検出 |
| chain-pad | 266.124±0.340 | 265.705±0.329 | -0.418±0.397 | [-0.702, -0.135] | -3.335 (9) | 0.0611 | 差未検出 |
| chain-lead | 69.167±7.322 | 66.874±0.231 | -2.293±7.442 | [-7.616, +3.031] | -0.974 (9) | 1 | 差未検出 |
| auto-delay-feedback | 86.970±0.380 | 86.873±0.243 | -0.097±0.446 | [-0.415, +0.222] | -0.685 (9) | 1 | 差未検出 |
| auto-reverb-mix | 312.508±1.065 | 312.122±0.932 | -0.386±1.318 | [-1.330, +0.557] | -0.927 (9) | 1 | 差未検出 |
| auto-chorus-depth | 314.897±0.835 | 314.125±0.508 | -0.772±1.001 | [-1.488, -0.056] | -2.439 (9) | 0.2246 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E25-delay-cast/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E25-delay-cast/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E25-delay-cast/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
