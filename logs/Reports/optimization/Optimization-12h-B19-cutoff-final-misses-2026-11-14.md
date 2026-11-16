# B19-cutoff-final-misses：cutoff共有の発音時刻・Velocity差がある条件

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

複数Voiceで同一のカットオフAHDSRを計算すると、Windowsでは同じcentからHz倍率へのpowが各Voiceで繰り返される。

## 変更と評価

Windowsの複数Voiceだけで、単sampleのローカルcacheと固定32frame区間のcacheを共有する。cached Voice入口を展開し、Synthの共有mixだけを分離する。単音とLinuxの既存処理を維持し、永続Stateを追加しない。

追加5条件すべて有意短縮・全50音声ペアbit一致。非同時NoteのReverbは6.02 ns、Chorusは4.18 ns短縮。Velocity差ありではReverb3.44 ns、Chorus2.35 ns、Amount5.05 ns短縮。共有cacheへのhitが少ない場合の追加照合を含めても、今回の5条件で悪化を検出しなかった。固定標準41とは別の比較族としてHolm補正した。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`bccd98418324c85dde205bd46d02529127ff57a1`（source SHA-256 `95bf690175d858f66b929352c7c2909eaf6c2b1187edc999158eddc762497fe0`）。
- Intel(R) Core(TM) i9-14900K、Windows x86_64 MSVC via Wine 11.0 (WineHQ bookworm 11.0.0.0)、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111344`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![cutoff共有の発音時刻・Velocity差がある条件の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B19-cutoff-final-misses/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| strummed-reverb | 348.540±2.744 | 342.521±0.758 | -6.019±2.628 | [-7.899, -4.139] | -7.242 (9) | 0.0002429 | 短縮 |
| strummed-chorus | 340.248±5.020 | 336.067±0.689 | -4.180±5.047 | [-7.791, -0.570] | -2.619 (9) | 0.02784 | 短縮 |
| velocity-reverb | 346.165±1.339 | 342.729±2.013 | -3.435±2.222 | [-5.025, -1.846] | -4.889 (9) | 0.002581 | 短縮 |
| velocity-chorus | 338.816±1.570 | 336.470±1.290 | -2.346±2.131 | [-3.870, -0.821] | -3.481 (9) | 0.01386 | 短縮 |
| velocity-cutoff-amount | 335.238±1.755 | 330.189±1.557 | -5.049±2.513 | [-6.847, -3.252] | -6.354 (9) | 0.0005291 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B19-cutoff-final-misses/measurements.json)（31 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B19-cutoff-final-misses/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/B19-cutoff-final-misses/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
