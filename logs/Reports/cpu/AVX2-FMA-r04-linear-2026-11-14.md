# R04: 通常波形の線形テーブル補間

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

帯域と格子数を維持して3次補間を線形補間へ変更すると、通常の標準123条件はRMS −80 dBFS以内だった。一方、低音のSquare/Sawを強い位相変調の入力にすると、この条件を超える。誤差目標を超える候補として比較する。

## 処理と容量

Triangle/Square/Sawのセルを4個のf64係数から2個のf64係数へ変え、3段Hornerを`base + fraction × delta`にする。deltaは隣接するFourierサンプルの差。サンプルは従来と同じf32丸めの値、deltaはf64で保持する。格子数は`max(4096,8×最高倍音)`を4の倍数へ切上げた従来値を使用する。SineとADAA原始関数は同じ計算を使う。

共有係数は16,103,200→8,051,600 bytes（15.36→7.68 MiB）。生成器と読出しが簡単になり、帯域選択・クロスフェード・符号の対称性は維持する。[生成器・読出しの差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-linear-source.patch)。[基準mainからの全ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-main-source.patch)を適用して`scripts/generate-wavetables.py`を実行すれば生成できる。[生成条件とSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-generation.json)。

## 音声誤差

全条件で前後を同じサンプル番号で比較し、位相合わせ・時間ずらしは行わない。評価は4秒、準備2秒、block=128。合格基準は左右別のabsolute RMS 1e−4（−80 dBFS）以内で、float64とfloat32の双方を確認する。

| 条件 | 条件数 | 最大float64 RMS | 最大float32 RMS | 基準超過 |
|---|---:|---:|---:|---:|
| 標準41ケース×3レート | 123 | 1.01364721e-05 (-99.88 dBFS) | 1.01364929e-05 (-99.88 dBFS) | 0 |
| MIDI60〜72、変調源3波形×3深さ×3レート | 27 | 9.90062592e-05 (-80.09 dBFS) | 9.90062766e-05 (-80.09 dBFS) | 0 |
| MIDI36〜43、同じ変調源条件 | 27 | 0.000668266974 (-63.50 dBFS) | 0.000668266982 (-63.50 dBFS) | 11 |
| 継続波形→固定ThresholdのCompressor | 576 | 0.000188724801 (-74.48 dBFS) | 0.000188724795 (-74.48 dBFS) | 20 |

標準の最大は96 kHzのSoft Bass。標準BassのLPFは高次成分を減らすため、線形補間の差も抑えられる。

追加の変調試験はOsc1 Sine、Osc2 Triangle/Square/Saw、Mod25/100/200%、Osc2/3の音量は消音、Osc3 Mod=0。Unison=1、Polyphony=1、Phase=Zero、Tune=0、Filter/FX/EQ/Limiter Off、Master=0 dB。低音の試験ではPortamento=0。96 kHz、Square、Mod200%の低音が最大で、RMS6.682669741534656e−4（−63.50 dBFS）。極小Kneeを使用しない条件でも誤差目標を超える。

![低音の強い位相変調: 波形差とスペクトル](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-linear-error.svg)

左は最大点差の前後256サンプル、右は全4秒のWelchパワー密度（Hann窓2048、重複1024）。スペクトルを基準波形へ合わせる正規化は行わない。[描画条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-linear-error.json)・[同時刻の波形値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-linear-error-trace.csv)・[パワー密度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-linear-error-spectrum.csv)。

継続波形からのCompressor試験は、両方に同一の基準Compressorを適用し、Ratio4、Attack/Release0、Makeup0、Mix100%でThresholdを4秒間固定する。Kneeの0/1e−200/1e−12/1e−6/0.1/6 dBを比較する。最大は44.1 kHz Saw Bass、Knee1e−200でRMS約1.88725e−4。

[標準123条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-standard-audio.json)・[中高音の変調27条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-modulators.json)・[低音の変調27条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-modulators-bass.json)・[Compressor条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-compressor-boundary.json)。

## 既存検査

native167件中162件が成功し、5件の音声精度検査が失敗した。Fourier波形との差、ADAA参照波形との差、周波数sweepの差、sustain RMSの許容値を変更せずに保持した。帯域選択・scalar/pair一致・範囲検証は成功した。[native出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r04-native-tests.log)。

Miriでは全生成Tableの最大セル・端点と、scalar/pairの全帯域・クロスフェード一致の2件が成功した（1.40秒、5.90秒）。nightly-2026-10-18、AVX2/FMA、`-Zmiri-no-extra-rounding-error`を使用。[境界記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-r04-generated_table_positions_fit_fast_integer_conversion.json)・[pair記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/miri-r04-paired_unison_matches_scalar_cells_and_crossfades.json)。

## 速度

C01との41ケース・10ブロックの対応比較で、短縮34・差未検出7・悪化0。

| ケース | C01平均 ns | R04平均 ns | 平均差 ns |
|---|---:|---:|---:|
| slow-pad | 211.377 | 197.560 | -13.816 |
| chain-pad | 236.990 | 223.327 | -13.664 |
| auto-reverb-mix | 264.318 | 249.477 | -14.841 |
| auto-chorus-depth | 258.979 | 245.762 | -13.217 |

## 同位相32ノートでの密度比較

96 kHz・低音Squareモジュレータ・Mod200%・Phase Zero・同位相32ノートを、block256で再評価した。R04のabsolute RMS誤差は0.0213845434（−33.40 dBFS）。参照出力のRMSは7.66904472（+17.69 dBFS）、peakは17.9030451（+25.06 dBFS）で、Master0 dBの単純加算による0 dBFS超の出力である。判定は出力レベルで正規化せず、絶対−80 dBFSを維持する。

[1倍・3倍・16倍密度の同一条件比較](AVX2-FMA-r07-density-2026-11-14)。
