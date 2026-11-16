# E60-compressor-windows-exp：WindowsのCompressorゲイン復元にexpを使う

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

Windowsの標準数学関数ではexp2による圧縮ゲイン復元が毎sampleの固定費となる。単体比較はexp2約27.4ns、exp約2.93nsだった。

## 変更と評価

Windowsだけexp(-reduction_db×ln(10)/20)へ変更する。Linuxは従来exp2を保つ。追加Stateなし、+5/−2行。

不採用。標準性能ではWindows8ケース中4短縮0悪化検出（−18.224〜−21.946ns）で、単体・広域音声も通過した。しかし[2段CompressorのKnee境界検証](Optimization-12h-E73-compressor-chain-boundary-2026-11-14)で、後段Knee≈1e−200の555129条件中2047条件が誤差1e−4を超え、最大差0.039805となった。1段目の微小なgain換算差が既存の検出境界で増幅されるため、最終実装から撤回する。

## 測定条件

- 基準：`6ffe564844c9d03e7b6540e64f5abd5d2ff84105`（source SHA-256 `ad2a992b564cac4094c028a73abe87190728d034bb15576a73606f51402075f8`）。
- 候補：`860faaa1ca07311f26909ca630a7df99f74e2171`（source SHA-256 `114fdc86055c00323b9335a8e678f7ddb86d0e6bbd2f0bd4a07c17a7a931346b`）。
- Intel(R) Core(TM) i9-14900K、Windows x86_64 MSVC via Wine 11.0 (WineHQ bookworm 11.0.0.0)、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111360`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![WindowsのCompressorゲイン復元にexpを使うの処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E60-compressor-windows-exp/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| sine-mono | 13.477±0.262 | 13.426±0.167 | -0.052±0.264 | [-0.240, +0.137] | -0.617 (9) | 1 | 差未検出 |
| compressor-bass | 97.826±0.312 | 76.358±0.301 | -21.468±0.489 | [-21.818, -21.118] | -138.692 (9) | 1.874e-15 | 短縮 |
| compressor-chords | 189.602±0.559 | 169.090±0.493 | -20.511±0.484 | [-20.858, -20.165] | -133.929 (9) | 2.199e-15 | 短縮 |
| chain-pad | 312.742±1.595 | 312.579±1.008 | -0.163±1.878 | [-1.506, +1.181] | -0.274 (9) | 1 | 差未検出 |
| chain-lead | 89.388±0.219 | 67.442±0.164 | -21.946±0.238 | [-22.116, -21.775] | -291.372 (9) | 2.69e-18 | 短縮 |
| auto-reverb-mix | 346.443±1.788 | 346.634±2.105 | +0.192±2.727 | [-1.759, +2.142] | 0.222 (9) | 1 | 差未検出 |
| auto-chorus-depth | 341.102±6.649 | 339.420±1.779 | -1.682±7.184 | [-6.821, +3.457] | -0.740 (9) | 1 | 差未検出 |
| auto-compressor-threshold | 271.857±0.744 | 253.633±2.291 | -18.224±2.336 | [-19.894, -16.553] | -24.672 (9) | 7.078e-09 | 短縮 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E60-compressor-windows-exp/measurements.json)（48 KiB）。
性能はx86_64-pc-windows-msvcの静的CRTをWine11上で実行し、他のWindows標準比較と同じ条件で計測。追加音声は4rate×振幅1/1e5×最大Gain EQ+Master有無、全パラメータ更新・zero Attack/Release・微小Knee・resetを含む。CSV effects-e60-compressor-exp-windows-audio.csv/linux-audio.csv、ソースcompressor-exp-audio-check.rs。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E60-compressor-windows-exp/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E60-compressor-windows-exp/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
