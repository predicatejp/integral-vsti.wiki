# E51-reverb-pair-simd：Reverbの2本ずつのLPFをSSE2で計算

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

8本のdampingと帰還倍率がscalar演算で生成される。安全な2本ループE50はLPFがscalarのまま333→357命令に増加した。

## 変更と評価

2本ずつ遅延値を読み、固定8要素low/gainsだけSSE2で更新する。Vecの境界検査、wetと反射sumの演算順は維持。追加Stateなし、+37/−11行。assemblyは333→330命令、scalar乗算25→9本、packed乗算0→8本、stack40→72B。

不採用。干渉を除いた全8ケース再測定では、すべて差未検出。auto-reverb-mixの点推定は297.513→296.534ns（−0.979ns、Holm p=.0985）。unsafe追加を正当化する速度差が得られなかった。全fingerprint一致。Reverb4テスト・4rate200万frame bit一致・Miri1テストに合格。

## 測定条件

- 基準：`31082c9625f5615e0d9da111cf6feb070d6469d5`（source SHA-256 `544da57f0149ecaa120c7102db838ae8b4920cb99f831d16ceb4c4a6fdc71d8b`）。
- 候補：`b0ce96ae21d838ca10d1ceefc1b7ab9aa7495fab`（source SHA-256 `35848a0caa95622dd46b183ceda53339a51a91f70e28c9ee54319f6666ebde10`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111351`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの2本ずつのLPFをSSE2で計算の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E51-reverb-pair-simd/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 14.650±0.133 | 14.538±0.170 | -0.112±0.213 | [-0.265, +0.041] | -1.660 (9) | 0.6565 | 差未検出 |
| saw-chords | 156.787±1.483 | 156.385±0.267 | -0.403±1.438 | [-1.431, +0.626] | -0.886 (9) | 1 | 差未検出 |
| reverb-pad | 245.079±0.322 | 244.897±0.657 | -0.182±0.832 | [-0.777, +0.413] | -0.692 (9) | 1 | 差未検出 |
| chain-pad | 264.246±2.362 | 264.343±3.062 | +0.097±2.718 | [-1.847, +2.042] | 0.113 (9) | 1 | 差未検出 |
| release-tail | 67.232±1.516 | 66.002±0.204 | -1.231±1.450 | [-2.268, -0.193] | -2.683 (9) | 0.1504 | 差未検出 |
| auto-reverb-mix | 297.513±0.803 | 296.534±0.535 | -0.979±1.019 | [-1.708, -0.250] | -3.038 (9) | 0.09845 | 差未検出 |
| auto-chorus-depth | 299.396±0.379 | 298.674±0.461 | -0.722±0.654 | [-1.190, -0.254] | -3.490 (9) | 0.05463 | 差未検出 |
| auto-compressor-threshold | 239.555±0.741 | 239.482±0.976 | -0.073±1.363 | [-1.048, +0.902] | -0.170 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E51-reverb-pair-simd/measurements.json)（48 KiB）。
原測定20:01:46〜20:02:49はrootの共通lock外の処理20:01:57.377〜20:01:58.181 UTCと重複したため採否から除外。元JSONを保持し、同じ8ケース・10block・seedをcleanとして全体再実行した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E51-reverb-pair-simd/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E51-reverb-pair-simd/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
