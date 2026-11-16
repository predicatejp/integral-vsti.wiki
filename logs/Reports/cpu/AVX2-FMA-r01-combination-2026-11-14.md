# R01: 厳密改善と通常波形FMAの組合せ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

C01へ通常波形の3段Horner FMAだけを加えると、標準41ケースで16ケースを短縮し、25ケースは差未検出、悪化は0ケースだった。一方、既存Compressorの極小Kneeでabsolute RMS −80 dBFSを超えるため、誤差目標を満たす候補とは分けて扱う。

| ケース | C01平均 ns | R01平均 ns | 対応差の平均 ns |
|---|---:|---:|---:|
| slow-pad | 210.963 | 205.931 | -5.031 |
| chain-pad | 238.435 | 230.250 | -8.186 |
| auto-reverb-mix | 264.446 | 258.367 | -6.079 |
| auto-chorus-depth | 259.377 | 253.067 | -6.309 |

C01はf64係数事前展開、Sineの有界整数変換、Modフラグの設定時更新、単声の位相更新をまとめた版。比較はC01からR01への差であり、mainからの短縮量とは区別する。Linux x86_64、opt-level=3、AVX2/FMA、41ケース×10ブロック、無作為化、burn-in、クールタイム、対応のあるt検定とHolm補正を使用した。[全41ケースの統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r01-performance.csv)。

## 音声誤差

標準41ケース×3レートの123条件では最大RMS1.2449946403117515e−13、float32出力の差は0。全条件の統計はO01単独と一致した。評価区間は4秒、同じサンプル位置で比較し、位相合わせは行わない。[標準123条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r01-standard-audio.json)。

実際の継続波形を同じ基準Compressorへ通す12条件で最大RMS0.00014490140603432732（−76.78 dBFS）。44.1 kHzのSaw Bass、Threshold −30.334162112946135 dB、Knee1e−200 dB、Ratio4、Attack/Release0、Mix100%、Makeup0 dBで発生する。Thresholdは4秒間固定する。通常波形の僅かな差が、後段の数値不安定性によって拡大した。計算の詳細と波形は[O01の精度比較](AVX2-FMA-o01-precision-2026-11-14)を参照。[R01の全ストレス条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r01-compressor-boundary.json)。

候補は`fa25f8e`、変更は1ファイル+5/−8行。Oscillatorのnative35件が成功した。[C01からの差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r01-fma.patch)。
