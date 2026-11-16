# E2-reverb-compressor：Reverbのループ分離とCompressor逆数

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

FDN内の処理依存とCompressorの除算を減らす。

## 変更と評価

Reverbの読出しとLPFのループを分離し、Compressorの比率とKnee逆数を保持する。

棄却。有意な改善を検出しなかった。Kneeが極小の有限値の場合に逆数がInfとなりNaNを生むため、Compressor案は数値面でも不適切。 再現用patchはmain d937f28に対する完全差分。

## 測定条件

- 基準：`88cfb054b91fdbdfda2cadb4689b041bf28b0b73`（source SHA-256 `36f17d2ea792a4e0058fa4e8ac82e31552d843ed56c33deb1f45d7474499b6d8`）。
- 候補：`88cfb054b91fdbdfda2cadb4689b041bf28b0b73`＋下記ソース差分（source SHA-256 `7734797f4f5da37262138d61ed6f89e6aaac1724ba3c4f23649c4f072eeb8cbd`）。
- Intel(R) Core(TM) i9-14900K、Linux、CPU [0]へ固定。rustc 1.99.1 (58cf8f9c3 2026-10-13)。
- 48,000 Hz、256 sample/block、準備音声2秒・測定音声4秒。
- 10ブロック、各ケースのburn-inは最低10 msかつ演奏1周、ブロック間5秒。seed `2026111303`。
- 同じブロック内の全ケース×変更前後を無作為順に実行し、重いローカル処理と排他的に測定した。
- 対応のある両側t検定、選択ケース全体にHolm補正（5%）。下表のCIは個別の対応差の95%信頼区間。外れ値は除外していない。
- ns/sampleは、測定区間の経過時間をステレオsample数で割った値。各sample単独の最悪実行時間とは異なる。

![Reverbのループ分離とCompressor逆数の処理時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E2-reverb-compressor/performance.svg)

## 全ケースの結果

| ケース | 前 平均±SD ns | 後 平均±SD ns | 差 平均±SD ns | 差の95% CI | t (df) | p (Holm) | 判定 |
| --- | ---: | ---: | ---: | --- | ---: | ---: | --- |
| compressor-bass | 49.696±0.489 | 49.838±0.516 | +0.142±0.691 | [-0.352, +0.637] | 0.651 (9) | 1 | 差未検出 |
| compressor-chords | 206.335±1.930 | 207.760±5.318 | +1.425±4.145 | [-1.540, +4.390] | 1.087 (9) | 1 | 差未検出 |
| reverb-pad | 300.732±7.086 | 298.335±3.877 | -2.397±7.984 | [-8.109, +3.315] | -0.949 (9) | 1 | 差未検出 |
| chain-pad | 317.136±2.675 | 317.892±2.696 | +0.756±2.556 | [-1.073, +2.584] | 0.935 (9) | 1 | 差未検出 |
| auto-reverb-mix | 468.705±33.317 | 450.288±4.078 | -18.417±34.514 | [-43.107, +6.273] | -1.687 (9) | 0.7548 | 差未検出 |
| auto-compressor-threshold | 410.851±3.534 | 411.286±9.966 | +0.436±8.210 | [-5.438, +6.309] | 0.168 (9) | 1 | 差未検出 |

## 再現資料

- [全ブロック・順序・fingerprint・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E2-reverb-compressor/measurements.json)（36 KiB）。
- 演奏定義は固定した標準41ケースの共通ハーネスを使用した。コンパイラーフラグとソース・バイナリー・suiteのSHA-256は上記JSONに記録した。
- [比較候補のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E2-reverb-compressor/candidate.patch)。固定main `d937f28`へ適用して比較後のソースを再構成する。
- [比較前のソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E2-reverb-compressor/before.patch)。同じ固定mainへ適用して比較前のソースを再構成する。
