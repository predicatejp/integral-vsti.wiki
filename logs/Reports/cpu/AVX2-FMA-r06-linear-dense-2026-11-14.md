# R06: 線形波形テーブルを3倍密度へ増やす

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

[R04](AVX2-FMA-r04-linear-2026-11-14)の線形補間で生じた位相変調時の誤差を、処理式を増やさずにテーブル密度で減らせるかを調べた。格子数だけを3倍にし、帯域選択・クロスフェード・残す倍音の振幅を維持する。単音の位相変調はRMS目標内へ改善したが、同位相32ノートと後段Compressorでは目標を超える。

通常波形の係数は24,152,208 bytes（23.03 MiB）。C01のcubicは15.36 MiB、R04の同一密度linearは7.68 MiB。1セル2個のf64で、Fourierサンプルはf32丸めを維持し、隣接差をf64で保存する。最大393216区間、折返し位置の最大196608は従来のi32変換に収まる。Sine・ADAA原始関数の式は維持する。

## 誤差

同じサンプル位置・左右別に全4秒を比較し、位相合わせや時間ずらしはしない。準備2秒、block128、44.1/48/96 kHz。主判定はf64/f32のabsolute RMS≤1e−4（−80 dBFS）。

| 条件 | 条件数 | 最大f64 RMS | 最大f32 RMS | RMS超過 |
|---|---:|---:|---:|---:|
| 標準41×3レート | 123 | 1.07531762e-06 | 1.07531644e-06 | 0 |
| MIDI60〜72・変調27条件 | 27 | 1.08447394e-05 | 1.08447555e-05 | 0 |
| MIDI36〜43・変調27条件 | 27 | 7.59358209e-05 | 7.59358041e-05 | 0 |
| 4秒の後段Compressor境界 | 576 | 0.000187965739 | 0.000187965735 | 18 |
| 低音PM・同位相32ノート | 1 | 0.00242994627 | 0.00242994573 | 1 |

![密度と誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/precision.svg)

低音PMの最悪は96 kHz・Square・Mod200%で、RMS7.59358e−5（−82.39 dBFS）。R04の6.68267e−4から約8.80倍低下した。Osc1 Sine、Osc2を変調源、Osc2/3は消音、Osc3 Mod0、Unison1、Polyphony1、Phase Zero、Tune0、Filter/FX/EQ/Limiter Off、Master0。MIDI36〜43の低音とMIDI60〜72の中高音でTriangle/Square/Saw×Mod25/100/200%を比較した。

同じ96 kHz・Square・Mod200%の低音をPoly32、32個の同位相ノートで合成すると、RMS0.002429946（−52.29 dBFS）となった。Compressorを使用しない許容範囲内の設定でも、絶対誤差は多音加算で増える。[同位相32ノートの全条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/coherent-pm.json)。

後段Compressorは両入力へ同じ基準実装を適用し、Ratio4、Attack/Release0、Makeup0、Mix100%。各Thresholdは評価4秒の全区間で固定した。最大条件は44100 Hz・saw-bass・Threshold=-28.074048232323701 dB・Knee=1e-200 dB。Knee0/1e−200/1e−12/1e−6/.1/6も同時に測定した。

[標準全条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/standard-audio.json)・[中高音PM](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/modulators.json)・[低音PM](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/modulators-bass.json)・[Compressor全条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/compressor-boundary.json)。

## 速度と検査

C01に対する全41ケース・10ブロックの対応比較は短縮31、差未検出9、悪化1。Linux x86_64、AVX2/FMA、opt-level3、codegen-units16。

| ケース | C01平均 ns | R06平均 ns | 平均差 ns |
|---|---:|---:|---:|
| slow-pad | 212.273 | 198.906 | -13.367 |
| chain-pad | 236.724 | 224.689 | -12.035 |
| auto-reverb-mix | 264.168 | 251.224 | -12.944 |
| auto-chorus-depth | 259.226 | 247.747 | -11.479 |

既存native167件中163件成功・4件失敗。Fourier波形・周波数sweep・ADAA参照との差を厳密に要求する既存閾値は変更しなかった。R04で失敗したsustain RMS検査は成功へ変わった。[native結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/native-tests.log)。

Miriの全Table端点検査1.26秒、全帯域のscalar/pair・クロスフェード一致5.93秒が成功。nightly-2026-10-18、AVX2/FMA、`-Zmiri-no-extra-rounding-error`を使用。[端点記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/miri-r06-generated_table_positions_fit_fast_integer_conversion.json)・[pair記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/miri-r06-paired_unison_matches_scalar_cells_and_crossfades.json)。

[生成条件/hash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/metadata.json)・[mainからのソースpatch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r06-linear-dense/source.patch)。patch適用後に`scripts/generate-wavetables.py`を実行してテーブルを再生成する。

[誤差と速度の一覧](AVX2-FMA-error-tradeoffs-2026-11-14)。

## 同位相32ノートでの密度比較

96 kHz・低音Squareモジュレータ・Mod200%・Phase Zero・同位相32ノートを、block256で再評価した。R06のabsolute RMS誤差は0.00242994627（−52.29 dBFS）。参照出力のRMSは7.66904472（+17.69 dBFS）、peakは17.9030451（+25.06 dBFS）で、Master0 dBの単純加算による0 dBFS超の出力である。判定は出力レベルで正規化せず、絶対−80 dBFSを維持する。

[1倍・3倍・16倍密度の同一条件比較](AVX2-FMA-r07-density-2026-11-14)。
