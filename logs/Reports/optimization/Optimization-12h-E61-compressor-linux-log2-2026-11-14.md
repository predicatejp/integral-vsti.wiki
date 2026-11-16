# E61-compressor-linux-log2：Compressorの検出レベルをlog2へ置き換える比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Linuxのlog10換算はlog2より約1.8ns高価だったが、丸め誤差がsoft Kneeの境界へ影響する可能性がある。

## 変更と評価

Linuxだけ20×log10(peak)をlog2(peak)×20log10(2)へ変更。Windowsは従来式、State追加なし。

不採用。標準8ケースでは3短縮0悪化（auto Threshold−4.402ns、Chords−2.169ns、chain-lead−1.287ns）。通常16条件160万frameはf64 peak7.15e−7/f32差0。しかしKnee=1e−200、閾値直上1〜4ULPの入力400004条件では23260条件で絶対誤差1e−4超、最大0.49179。微小な検出レベル差がKneeの除算で増幅されるため速度利益を採用できない。 連続128sampleの確認でも誤差RMS8.66384e−4（−61.25 dBFS）で主判定を超える。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`a0a31c1526d96266e711d491c42dde0c39bfb139`（source SHA-256 `5defeeb6eccde1184ae905fb5867a9eba2d73e0fde322c13696aa716540a928e`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111361`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Compressorの検出レベルをlog2へ置き換える比較の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-linux-log2/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 13.610±0.145 | 13.805±0.138 | +0.194±0.254 | [+0.013, +0.376] | 2.422 (9) | 0.1925 | 差未検出 |
| compressor-bass | 45.922±0.191 | 45.203±2.190 | -0.720±2.176 | [-2.276, +0.837] | -1.046 (9) | 0.9687 | 差未検出 |
| compressor-chords | 166.015±0.330 | 163.847±0.737 | -2.169±0.793 | [-2.736, -1.601] | -8.649 (9) | 8.264e-05 | 短縮 |
| chain-pad | 261.916±0.349 | 261.853±0.430 | -0.063±0.658 | [-0.534, +0.407] | -0.304 (9) | 1 | 差未検出 |
| chain-lead | 65.682±0.310 | 64.395±0.354 | -1.287±0.498 | [-1.643, -0.930] | -8.169 (9) | 0.0001124 | 短縮 |
| auto-reverb-mix | 297.675±1.669 | 296.695±0.700 | -0.980±2.070 | [-2.461, +0.501] | -1.497 (9) | 0.6743 | 差未検出 |
| auto-chorus-depth | 291.943±3.153 | 291.175±1.249 | -0.768±3.545 | [-3.304, +1.768] | -0.685 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 238.743±0.804 | 234.341±0.676 | -4.402±0.701 | [-4.903, -3.900] | -19.853 (9) | 7.75e-08 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-linux-log2/measurements.json)（48 KiB）。
標準計測は10対応ブロック、5秒cooldown。追加境界プローブcompressor-log2-boundary.rsは実際のFTZ/DAZを有効化し、非subnormalのKnee=1e−200で確認。攻撃/リリース0ms、ratio4、Mix100%、Makeup0。境界結果CSV effects-e61-compressor-boundary.csv、全400004件の集計log effects-e61-compressor-boundary.log。 詳細: [微小Kneeの境界精度](Optimization-12h-E61-compressor-boundary-2026-11-14)。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-linux-log2/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E61-compressor-linux-log2/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
