# E30-reverb-ready：Reverbの充填完了後の読出しを分離

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

8本の遅延線が充填済みでも、各線のwarmup判定を毎sample行い、読出しとLPF/gain演算が混在する。

## 変更と評価

共通Size/Fsで長さの順序が保たれることを使い、最長線の充填完了後は通常経路を通す。読出しとLPF/gain更新を分けて後者をSSE2化する。状態追加なし、実装+20/−12行。

採用を見合わせる。8ケース全てで有意差を検出しなかった。Reverb Mixの点推定差は−1.054 ns。Chorusの比較前に外れ値があり平均差は−11.537 nsだが有意ではなく、外れ値を含む全block値を保持した。全fingerprint一致、Reverb4テストと4rate/200万frameの更新・reset比較に合格。

## 測定条件

- 基準：`35565996c789b326635a6fec7ac0af038726d84d`（source SHA-256 `0dba08c8772a9d169289447cf125361e69d28188d2cfb0dcce1fd17c229e940a`）。
- 候補：`112b94efef207805b643abaf54c139a93226e3b5`（source SHA-256 `8b56a782be761f2cb32f2cbcef4bc1296b4f0f27a4a1ddb47546e1835fda5199`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111330`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの充填完了後の読出しを分離の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E30-reverb-ready/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 16.083±0.418 | 15.896±0.260 | -0.187±0.520 | [-0.559, +0.185] | -1.137 (9) | 1 | 差未検出 |
| saw-chords | 159.809±0.320 | 160.043±0.591 | +0.234±0.691 | [-0.260, +0.728] | 1.070 (9) | 1 | 差未検出 |
| reverb-pad | 248.092±0.623 | 248.862±2.613 | +0.770±2.579 | [-1.075, +2.615] | 0.944 (9) | 1 | 差未検出 |
| chain-pad | 266.426±0.720 | 266.125±0.471 | -0.301±0.863 | [-0.918, +0.317] | -1.101 (9) | 1 | 差未検出 |
| release-tail | 67.999±0.565 | 67.866±0.478 | -0.132±0.625 | [-0.580, +0.315] | -0.670 (9) | 1 | 差未検出 |
| auto-reverb-mix | 313.256±4.009 | 312.202±0.837 | -1.054±4.237 | [-4.084, +1.977] | -0.786 (9) | 1 | 差未検出 |
| auto-chorus-depth | 326.202±35.659 | 314.665±0.364 | -11.537±35.779 | [-37.132, +14.058] | -1.020 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 266.463±2.793 | 267.519±3.132 | +1.056±4.061 | [-1.849, +3.961] | 0.822 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E30-reverb-ready/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E30-reverb-ready/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E30-reverb-ready/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
