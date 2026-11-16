# E46-distortion-mix：Distortion Mix変更時に固定Gainの換算を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

MixだけのオートメーションでもClipperとGainを再構築し、固定のGainに対する10.powfを各sampleで再計算している。

## 変更と評価

Mixだけが変わる場合は保持中のDistortionParametersのmixだけ置換し、Clipper/Gainが変わる場合は従来のconverterを使う。他のエフェクトだけの変更では従来どおり保持値を使い、開始前の初期化・Clipper切替も維持する。+8/−1行、追加状態なし。

統合比較候補。8ケース中auto-mixが238.021→231.654 ns（差−6.367 ns、Holm p=1.96e−8）、悪化検出0。auto-driveは+0.016 nsで差を検出しなかった。全fingerprint一致、Effects9テスト合格。

## 測定条件

- 基準：`31082c9625f5615e0d9da111cf6feb070d6469d5`（source SHA-256 `544da57f0149ecaa120c7102db838ae8b4920cb99f831d16ceb4c4a6fdc71d8b`）。
- 候補：`59c201feaefc8471cd13171a9082728059c8769e`（source SHA-256 `0b44ee1cc4953f58ae1982bb6e1197743283506a304c43a52c83dbb9f89437ad`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111346`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Distortion Mix変更時に固定Gainの換算を省くの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E46-distortion-mix/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| chain-pad | 263.670±0.401 | 264.605±3.527 | +0.935±3.442 | [-1.527, +3.398] | 0.859 (9) | 1 | 差未検出 |
| auto-drive | 238.044±0.567 | 238.060±0.497 | +0.016±0.874 | [-0.610, +0.641] | 0.056 (9) | 1 | 差未検出 |
| auto-mix | 238.021±0.774 | 231.654±0.572 | -6.367±0.868 | [-6.988, -5.746] | -23.195 (9) | 1.958e-08 | 短縮 |
| auto-delay-feedback | 82.420±1.414 | 82.222±0.558 | -0.199±1.398 | [-1.199, +0.801] | -0.450 (9) | 1 | 差未検出 |
| auto-reverb-mix | 298.008±0.792 | 298.639±0.607 | +0.631±1.098 | [-0.155, +1.416] | 1.817 (9) | 0.6158 | 差未検出 |
| auto-chorus-depth | 300.022±0.821 | 301.078±2.459 | +1.056±2.729 | [-0.897, +3.008] | 1.223 (9) | 1 | 差未検出 |
| auto-phaser-center | 227.409±1.288 | 227.181±0.805 | -0.227±1.268 | [-1.134, +0.679] | -0.567 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 241.867±3.174 | 239.553±0.825 | -2.314±3.161 | [-4.575, -0.053] | -2.315 (9) | 0.3211 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E46-distortion-mix/measurements.json)（48 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E46-distortion-mix/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E46-distortion-mix/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
