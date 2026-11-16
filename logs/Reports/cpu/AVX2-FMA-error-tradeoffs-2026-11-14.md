# 誤差目標を超える高速化候補

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

absolute RMS −80 dBFS（1e−4）の条件を超えた高速化案を比較する。厳格な誤差目標を満たす最終候補とは分けて扱う。通常の設定で小さい差でも、後段の既存Compressorの極小の正のKneeによって差が増幅される。波形テーブルの線形化やフィルタ近似では、それ以外の条件でも閾値を超える。

| 候補 | 環境・比較基点 | 対象ケースの平均時間 | 全41ケース:短縮/差未検出/悪化 | 標準条件の最大RMS誤差 | ストレスの最大RMS誤差 |
|---|---|---:|---:|---:|---:|
| [O01: 通常波形のHorner FMA](AVX2-FMA-o01-precision-2026-11-14) | Linux / AVX2/FMA指定のmainからの単独変更 | auto-reverb-mix: 282.75→273.93 ns | 22/19/0 | 1.24499e-13 (-258.10 dBFS) | 0.000144901 (-76.78 dBFS) |
| [O03: ADAA原始関数のHorner FMA](AVX2-FMA-o03-precision-2026-11-14) | Linux / AVX2/FMA指定のmainからの単独変更 | auto-phase-mod: 153.08→146.11 ns | 3/38/0 | 5.97483e-13 (-244.47 dBFS) | 0.000133408 (-77.50 dBFS) |
| [R01: 厳密改善C01＋通常波形FMA](AVX2-FMA-r01-combination-2026-11-14) | Linux / C01から通常波形FMAだけ追加 | auto-reverb-mix: 264.45→258.37 ns | 16/25/0 | 1.24499e-13 (-258.10 dBFS) | 0.000144901 (-76.78 dBFS) |
| [R02: AHDSR経過時間の逆数乗算](AVX2-FMA-r02-envelope-reciprocal-precision-2026-11-14) | Linux / AVX2/FMA指定のmainからの単独変更 | auto-reverb-mix: 284.48→282.77 ns | 6/35/0 | 6.01166e-12 (-224.42 dBFS) | 0.000187966 (-74.52 dBFS) |
| [R03: AHDSRランプのFMA](AVX2-FMA-r03-envelope-fma-precision-2026-11-14) | Linux / AVX2/FMA指定のmainからの単独変更 | auto-reverb-mix: 282.37→282.42 ns | 0/41/0 | 9.83228e-13 (-240.15 dBFS) | 0.000187966 (-74.52 dBFS) |
| [R04: 通常波形の同一密度・線形テーブル](AVX2-FMA-r04-linear-2026-11-14) | Linux / C01から線形2係数のテーブルへ変更 | auto-reverb-mix: 264.32→249.48 ns | 34/7/0 | 1.01365e-05 (-99.88 dBFS) | 0.0213845 (-33.40 dBFS) |
| [R05: AHDSR時刻・区間長の逆数乗算](AVX2-FMA-r05-envelope-segment-reciprocal-precision-2026-11-14) | Linux / AVX2/FMA指定のmainからの単独変更 | auto-reverb-mix: 282.55→282.63 ns | 4/37/0 | 1.20233e-11 (-218.40 dBFS) | 0.000187966 (-74.52 dBFS) |
| [R06: 通常波形の3倍密度・線形テーブル](AVX2-FMA-r06-linear-dense-2026-11-14) | Linux / C01から線形2係数のテーブルへ変更 | auto-reverb-mix: 264.17→251.22 ns | 31/9/1 | 1.07532e-06 (-119.37 dBFS) | 0.00242995 (-52.29 dBFS) |
| [R07: 通常波形の16倍密度・線形テーブル](AVX2-FMA-r07-density-2026-11-14) | Linux / C01から線形2係数のテーブルへ変更 | auto-reverb-mix: 265.45→282.48 ns | 12/16/13 | 6.35611e-07 (-123.94 dBFS) | 0.00155968 (-56.14 dBFS) |
| [AFX3: Filter係数・状態更新のFMA](AVX2-FMA-afx3-precision-2026-11-14) | Linux / AVX2/FMA指定のmainからの単独変更 | auto-reverb-mix: 283.36→269.68 ns | 32/9/0 | 4.80933e-11 (-206.36 dBFS) | 0.00013153 (-77.62 dBFS) |
| [AFX18: プリワープの有理5段近似](AVX2-FMA-afx18-precision-2026-11-14) | Linux / AVX2/FMA指定のmainからの単独変更 | auto-reverb-mix: 282.49→266.01 ns | 15/26/0 | 9.64524e-10 (-180.31 dBFS) | 151.827 (43.63 dBFS) |
| [AFX19: プリワープの有理7段近似](AVX2-FMA-afx19-precision-2026-11-14) | Linux / AVX2/FMA指定のmainからの単独変更 | auto-reverb-mix: 282.94→267.22 ns | 10/31/0 | 4.80933e-11 (-206.36 dBFS) | 0.0303809 (-30.35 dBFS) |
| [AFX20: Windows Compressorのexp換算](AVX2-FMA-afx20-precision-2026-11-14) | Windows MSVC/Wine 11 / AVX2/FMA指定のmainからの単独変更 | auto-compressor-threshold: 257.79→238.66 ns | 4/37/0 | 2.69755e-17 (-331.38 dBFS) | 0.00642759 (-43.84 dBFS) |

![速度とRMS誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/error-tradeoffs.svg)

速度はopt-level=3、AVX2/FMA有効、41ケース・対応する10ブロックによる比較。表のLinuxとWindows MSVC/Wineを区別する。無作為化・burn-in・クールタイム・対応のあるt検定とHolm補正を使用し、表の値は同じ比較から得た前後の平均値である。単独変更同士の短縮量を足し合わせた値ではない。探索測定後の最終構成は別途、他の処理を停止した条件で検証する。

標準音声は41ケース×44.1/48/96 kHz、準備2秒＋評価4秒。初期O/R候補は128フレーム、AFX3/18/19/20と密度比較R04/R06/R07の再評価は256フレーム。RMSは左右別に算出し、表はf64/f32出力の大きい方を用いる（片方だけ測定した検証は詳細ページに明記）。位相合わせ・時間ずらしはしない。ストレスの入力、長さ、増幅条件は手法ごとに異なるため、最大誤差の大小だけで手法の順位を決めることはできない。

## 最大誤差の設定

- **O01**: 連続した音源出力4秒→固定ThresholdのCompressor。44100 Hz・saw-bass・Threshold=-30.334162112946135 dB・Knee=1e-200 dB。

- **O03**: 連続した音源出力4秒→固定ThresholdのCompressor。44100 Hz・phase-mod-bell・Threshold=-28.041673982939155 dB・Knee=1e-200 dB。

- **R01**: 連続した音源出力4秒→固定ThresholdのCompressor。44100 Hz・saw-bass・Threshold=-30.334162112946135 dB・Knee=1e-200 dB。

- **R02**: 連続した音源出力4秒→固定ThresholdのCompressor。44100 Hz・saw-bass・Threshold=-28.074048232323701 dB・Knee=1e-200 dB。

- **R03**: 連続した音源出力4秒→固定ThresholdのCompressor。44100 Hz・saw-bass・Threshold=-28.074048232323701 dB・Knee=1e-200 dB。

- **R04**: 低音PMの4秒出力を同位相32ノートで合成。96000 Hz・MIDI36〜43・Osc2 Square・Mod200%・Poly32・layers32・Filter/FX/EQ/Limiter Off・Phase Zero・参照RMS7.66904（+17.69 dBFS）/peak17.9030（+25.06 dBFS）。

- **R05**: 連続した音源出力4秒→固定ThresholdのCompressor。44100 Hz・saw-bass・Threshold=-28.074048232323701 dB・Knee=1e-200 dB。

- **R06**: 低音PMの4秒出力を同位相32ノートで合成。96000 Hz・MIDI36〜43・Osc2 Square・Mod200%・Poly32・layers32・Filter/FX/EQ/Limiter Off・Phase Zero・参照RMS7.66904（+17.69 dBFS）/peak17.9030（+25.06 dBFS）。

- **R07**: 低音PMの4秒出力を同位相32ノートで合成。96000 Hz・MIDI36〜43・Osc2 Square・Mod200%・Poly32・layers32・Filter/FX/EQ/Limiter Off・Phase Zero・参照RMS7.66904（+17.69 dBFS）/peak17.9030（+25.06 dBFS）。

- **AFX3**: 997/1579 Hzのステレオ正弦入力をFilterへ1秒生成、別条件で後段Compressorへ入力。44100 Hz・LowPass1・cutoff1000 Hz/Q=.707・入力振幅.25・後段Knee1e−200 dB。

- **AFX18**: 997/1579 Hzのステレオ正弦入力をFilterへ1秒生成、別条件で後段Compressorへ入力。44100 Hz・HighPass2・入力振幅100000・29 sampleごとに20 Hz/Q=.5と20000 Hz/Q=10を切替。

- **AFX19**: 997/1579 Hzのステレオ正弦入力をFilterへ1秒生成、別条件で後段Compressorへ入力。44100 Hz・HighPass2・入力振幅100000・29 sampleごとに20 Hz/Q=.5と20000 Hz/Q=10を切替。

- **AFX20**: 振幅3の単発矩形波128sample→2段のCompressor。1段目Threshold正規化.00055/Knee0、2段目Threshold正規化.290172604559971736/Knee=(1e−200/24)×24 dB。両段Ratio4、Attack/Release0、Makeup0、Mix100%。

[一覧の数値データ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/error-tradeoffs.json)。個別の波形・周波数特性、対照条件と全計測値は各候補の詳細ページを参照。
