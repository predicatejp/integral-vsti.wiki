# AVX2・FMA最適化の最終結果

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

[Draft PR #105](https://github.com/predicatejp/integral-vsti/pull/105)（base: main）。

最終ソースは[`4736ce6`](https://github.com/predicatejp/integral-vsti/tree/4736ce6233de8d27d269f9c83d611aadffd61627)、比較元mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。目標は標準41ケースすべて200 ns／ステレオサンプル以下、絶対音声誤差−80 dBFS以下。

48 kHz・256 samples/block、Intel Core i9-14900Kで各30ブロックを無作為な対応順に測定した。WindowsはMSVCバイナリーをWine 11で実行した。

| 環境 | main最大ケース平均 | 最終最大ケース平均 | 200 ns以下 | 有意短縮 / 差未検出 / 悪化 |
| --- | ---: | ---: | ---: | --- |
| linux | 294.505 ns | 238.969 ns | 34/41 | 39 / 2 / 0 |
| windows | 288.346 ns | 238.559 ns | 34/41 | 37 / 2 / 2 |

全41ケースを200 ns以下とする速度目標は未達。

有意な悪化が残るため、変更は追加検討を要する。

| 環境 | ケース | 対応差 ns |
| --- | --- | ---: |
| windows | square-lead | +2.536 |
| windows | hard-lead | +5.057 |

![最大ケース平均](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-results/maximum-time.svg)

音声はLinux／Windows計1662条件でbit一致。44.1／48／96 kHz、float64とfloat32の左右別比較で、最大RMS誤差と最大絶対誤差はいずれも0。

## 200 nsを超えたケース

| ケース | Linux ns | Windows ns |
| --- | ---: | ---: |
| auto-chorus-depth | 234.681 | 231.836 |
| auto-compressor-threshold | 186.071 | 213.258 |
| auto-cutoff-amount | 211.733 | 195.598 |
| auto-reverb-mix | 238.969 | 238.559 |
| chain-pad | 227.759 | 231.685 |
| chorus-pad | 207.698 | 210.943 |
| reverb-pad | 211.059 | 214.683 |
| slow-pad | 201.705 | 204.516 |

## 実装と確認

CPUとOSのAVX2/FMA対応をVST3起動入口で検証する。波形係数は従来のf32値を正確にf64へ拡張して保存し、32byteセルを32byte境界へ揃える。Sineの添字変換、単発振器の位相更新、変調状態の更新位置、設定配列の借用と既知の変更候補の利用で繰返し処理を減らす。Filterは左右の積分器を連続配置し、係数cacheを1個にする。Envelopeの更新はLinuxでinline化する。

波形データは8,051,600→16,103,200 bytes。Filterは1Voiceあたり256→112 bytesとなり、32Voiceで4.5 KiB減る。依存クレートの追加は0。

最初の30ブロック比較ではWindowsの2ケースの悪化を検出した。共通ハーネスからの再ビルドは実行命令と音色定数が一致し、結果は有効と確認した。その後、係数表の未整列を修正した最終構成を新しい30ブロックで比較した。最終構成でもWindowsの2ケースの悪化が残った。詳細は[初回30ブロックの独立監査](AVX2-FMA-Initial30-Review-2026-11-14)を参照。

- [Linuxの全ケース・対応差・統計量](AVX2-FMA-o26-aligned-table-linux-2026-11-14)
- [Windowsの全ケース・対応差・統計量](AVX2-FMA-o26-aligned-table-windows-2026-11-14)
- [最終30ブロックの独立監査](AVX2-FMA-Final-Statistics-Review-2026-11-14)
- [全1662条件の音声比較](AVX2-FMA-final-audio-2026-11-14)
- [最終版のローカル検証](AVX2-FMA-final-quality-2026-11-14)
- [起動CPU・ABI・unwind](AVX2-FMA-Final-Startup-2026-11-14)
- [Filter・Envelopeのレビュー](AVX2-FMA-final-components-review-2026-11-14)

## 誤差目標を外した場合

[別枠の速度・誤差一覧](AVX2-FMA-error-tradeoffs-2026-11-14)と[組合せの比較](AVX2-FMA-relaxed-combinations-2026-11-14)へ分離した。C10はLinuxで最大202.279 ns、40/41ケースが200 ns以下だが、同位相32ノートの強い位相変調では絶対RMS誤差−33.40 dBFSとなる。Windowsでは最大212.642 ns、38/41ケースが200 ns以下で、3ケースの有意な悪化もある。

[全実験の索引](AVX2-FMA-2026-11-14)

[44.1／96 kHzの補助比較](AVX2-FMA-Additional-Rates-2026-11-14)。主判定の48 kHz・30ブロックと分け、各レートを10ブロックで評価する。
