# E44-reverb-ring：Reverbの遅延線を共通カーソルのリングへまとめる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

8本の遅延線ごとにcursorとwarmupを更新し、同一frameで8回の書込み・cursor更新・周回判定を行う。

## 変更と評価

8本を1つのVec<[f64;8]>へまとめ、共通write/validと線ごとの遅延長で読書きする。safe RustのままState560→280B、コード+38/−47行、process_sample333→266命令。配列の列方向読出しと容量増加が速度・資源の不利になる可能性も比較する。

採用判断を保留。8ケース中4改善0悪化、ReverbPad−2.322 ns、Chain−1.329 ns、ReleaseTail−1.971 ns。autoReverbは平均−3.773 nsだがHolm p=.0513で有意差を検出しなかった。全fingerprint一致、Reverb4テスト合格、20百万frameの通常更新・reset・Size変更・長いtailはbit一致。48kHzで履歴が324192→524288B/slotに増えるため、全体約1%の短縮との釣合いを判断する。

## 測定条件

- 基準：`31082c9625f5615e0d9da111cf6feb070d6469d5`（source SHA-256 `544da57f0149ecaa120c7102db838ae8b4920cb99f831d16ceb4c4a6fdc71d8b`）。
- 候補：`1d18a7191bcb760c532f78c903a88fd415c2e260`（source SHA-256 `5c4578be1c628ce7fde5519e99f9d1c46f5fadb33aabd2b462c6cb4d44ca4f3a`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111344`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbの遅延線を共通カーソルのリングへまとめるの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E44-reverb-ring/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 14.726±0.138 | 14.682±0.168 | -0.044±0.148 | [-0.149, +0.062] | -0.939 (9) | 0.7449 | 差未検出 |
| saw-chords | 156.289±0.203 | 156.493±0.438 | +0.205±0.483 | [-0.141, +0.550] | 1.340 (9) | 0.6389 | 差未検出 |
| reverb-pad | 245.872±2.277 | 243.550±0.357 | -2.322±2.216 | [-3.907, -0.737] | -3.313 (9) | 0.04517 | 短縮 |
| chain-pad | 263.295±0.279 | 261.966±0.405 | -1.329±0.336 | [-1.570, -1.089] | -12.503 (9) | 3.797e-06 | 短縮 |
| release-tail | 66.551±0.145 | 64.581±0.217 | -1.971±0.221 | [-2.128, -1.813] | -28.246 (9) | 3.4e-09 | 短縮 |
| auto-reverb-mix | 298.322±1.552 | 294.549±3.249 | -3.773±3.855 | [-6.531, -1.016] | -3.095 (9) | 0.05126 | 差未検出 |
| auto-chorus-depth | 299.477±0.558 | 299.895±5.621 | +0.418±5.627 | [-3.607, +4.443] | 0.235 (9) | 0.8195 | 差未検出 |
| auto-compressor-threshold | 239.581±0.728 | 238.171±0.358 | -1.410±0.831 | [-2.004, -0.815] | -5.363 (9) | 0.002726 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E44-reverb-ring/measurements.json)（48 KiB）。
- 容量上限は両方式とも16 MiB。受付上限付近の隣接f64値を含め、prepareの成功・失敗と失敗時の既存履歴保持が一致した。約1606.192494 kHzで従来10848248B、新方式16777216Bとなる。
- 履歴bytes（before→after）: 44.1kHz 297888→524288、48kHz 324192→524288、96kHz 648384→1048576、192kHz 1296768→2097152、384kHz 2593536→4194304。
- 追加音声比較は4rate/200万frameの全設定更新に加え、受付境界10条件×Size3種類×60万frameの18百万frameを含む。出力の絶対差は0。
- 非標準レートでは2冪容量の境界直後にメモリ増加率が大きくなる。約50.1935kHzで従来約339KBに対し1MiB、約803.096kHzで従来5424152Bに対し16MiBとなり、最大側では約3.09倍になる（確保式による算出）。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E44-reverb-ring/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E44-reverb-ring/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
