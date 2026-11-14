# 誤差目標を超える高速化候補

速度を改善する一方、absolute RMS −80 dBFS（1e−4）の条件を超えた手法を分けて比較する。厳格な誤差目標を満たす最終候補には統合しない。通常の設定で小さい差でも、後段の既存Compressorの極小の正のKneeによって差が増幅される。

| 候補 | 比較基点 | 対象ケースの平均時間 | 全41ケース:短縮/差未検出/悪化 | 標準123条件の最大RMS誤差 | ストレスの最大RMS誤差 |
|---|---|---:|---:|---:|---:|
| [O01: 通常波形のHorner FMA](AVX2-FMA-o01-precision-2026-11-14) | AVX2/FMA指定のmainからの単独変更 | auto-reverb-mix: 282.75→273.93 ns | 22/19/0 | 1.24499e-13 (-258.10 dBFS) | 0.000144901 (-76.78 dBFS) |
| [O03: ADAA原始関数のHorner FMA](AVX2-FMA-o03-precision-2026-11-14) | AVX2/FMA指定のmainからの単独変更 | auto-phase-mod: 153.08→146.11 ns | 3/38/0 | 5.97483e-13 (-244.47 dBFS) | 0.000133408 (-77.50 dBFS) |
| [R01: 厳密改善C01＋通常波形FMA](AVX2-FMA-r01-combination-2026-11-14) | C01から通常波形FMAだけ追加 | auto-reverb-mix: 264.45→258.37 ns | 16/25/0 | 1.24499e-13 (-258.10 dBFS) | 0.000144901 (-76.78 dBFS) |

![速度とRMS誤差](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/error-tradeoffs.svg)

速度はLinux x86_64、opt-level=3、AVX2/FMA有効、41ケース・対応する10ブロックによる比較。無作為化・burn-in・クールタイム・対応のあるt検定とHolm補正を使用し、表の値は同じ比較から得た前後の平均値である。単独変更同士の短縮量を足し合わせた値ではない。

標準の音声比較は41ケース×44.1/48/96 kHz、128フレーム、準備2秒＋評価4秒。ストレスは実際の連続した音源波形を同一の基準Compressorへ渡し、Thresholdを全4秒間固定して左右別のabsolute RMSを算出する。Ratio=4、Attack/Release=0 ms、Makeup=0 dB、Mix=100%。位相合わせ・時間ずらしはしない。極小Knee以外の対照設定、全条件、波形図は各候補の詳細ページを参照。

## 最大誤差の設定

- **O01**: 44100 Hz・saw-bass・Threshold=-30.334162112946135 dB・Knee=1e-200 dB。

- **O03**: 44100 Hz・phase-mod-bell・Threshold=-28.041673982939155 dB・Knee=1e-200 dB。

- **R01**: 44100 Hz・saw-bass・Threshold=-30.334162112946135 dB・Knee=1e-200 dB。

[一覧の数値データ](https://github.com/predicatejp/integral-vsti/wiki/assets/avx2-fma-2026-11-14/error-tradeoffs.json)。
