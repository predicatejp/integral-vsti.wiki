# E36-chorus-lfo：Chorusの左右LFO更新を独立loopへ分離

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

遅延read/feedback/mixとLFO更新が同じloopにあり、左右の独立したLFOをscalar命令で更新する。

## 変更と評価

両chの音声処理を終えてからLFOの2chを別loopで更新する。各chの演算順・状態は維持し、追加は2行。SSE2化によって同じ集計法のprocess_sample命令数は130→122になった。

採用しない。全8ケースfingerprint一致だが、対象Chorus/Flanger/自動Depthの有意短縮はなく、Slow Padが+0.539 nsと有意に悪化した。既存Chorus3テストと4rate/200万frameの更新・reset比較に合格。命令数削減を実時間の改善として扱わない。

## 測定条件

- 基準：`53b54d4f826abbe3dba6e46248ea28853102211c`（source SHA-256 `225175bef0c4a3e2c9c92ded6d770fa72736b4c93a9b212996d03f328a5ab02d`）。
- 候補：`68ae659648d0a86c31a9518e4cdf478bd8ce7904`（source SHA-256 `aafdeb934c1a3195ca24a84fe27d372442775793424361609d119c9a36c12132`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111336`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Chorusの左右LFO更新を独立loopへ分離の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E36-chorus-lfo/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 17.199±0.344 | 16.759±0.272 | -0.440±0.467 | [-0.774, -0.106] | -2.981 (9) | 0.1079 | 差未検出 |
| saw-chords | 165.950±2.158 | 165.019±0.253 | -0.931±2.093 | [-2.428, +0.566] | -1.407 (9) | 1 | 差未検出 |
| slow-pad | 243.981±0.268 | 244.520±0.356 | +0.539±0.440 | [+0.224, +0.853] | 3.871 (9) | 0.03026 | 悪化 |
| chorus-pad | 250.002±0.251 | 251.135±2.504 | +1.132±2.548 | [-0.691, +2.955] | 1.405 (9) | 1 | 差未検出 |
| flanger-lead | 38.972±0.244 | 38.872±0.184 | -0.101±0.278 | [-0.300, +0.098] | -1.147 (9) | 1 | 差未検出 |
| chain-pad | 272.162±0.294 | 272.329±0.199 | +0.167±0.380 | [-0.105, +0.439] | 1.391 (9) | 1 | 差未検出 |
| auto-reverb-mix | 311.858±2.931 | 310.961±0.576 | -0.897±2.859 | [-2.942, +1.148] | -0.993 (9) | 1 | 差未検出 |
| auto-chorus-depth | 314.472±2.611 | 314.701±2.002 | +0.229±3.322 | [-2.147, +2.606] | 0.218 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E36-chorus-lfo/measurements.json)（47 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E36-chorus-lfo/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E36-chorus-lfo/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
