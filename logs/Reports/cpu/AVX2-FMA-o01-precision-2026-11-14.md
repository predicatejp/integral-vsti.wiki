# 通常波形のHorner FMA：精度比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

通常の波形差は小さい一方、既存Compressorの極小の正のKneeで誤差が増幅され、absolute RMS −80 dBFSの条件を超えた。この候補は採用しない。

| 比較 | 最大absolute RMS誤差 |
|---|---:|
| 標準スイート41ケース×3レート（123条件） | 1.24499e-13 (-258.097 dBFS) |
| 後段Compressor、固定Threshold・Knee=1e−200 dB | 0.000144901 (-76.779 dBFS) |
| 合格基準 | 0.0001 (−80 dBFS) |

![RMS比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o01-precision-rms.svg)

## 変更と通常条件

基準は`ba12d024181de0270be8b067b2f3d8b894181ebf`。前後ともLinux x86_64、Rust最適化レベル3、codegen-units=16、`target-feature=+avx2,+fma`で比較。Triangle/Square/Sawの3次Horner補間をscalar・2laneとも3回のFMAへ変更した。ADAAと帯域クロスフェードの計算は同じ。

標準比較は準備2秒＋評価4秒、44.1/48/96 kHz、128フレーム、同じシナリオ・ノート位置を使用。float32へ丸めた後の数値差は123条件すべて0、参照が無音の3条件も出力0。

## 継続波形からCompressorへの入力

`saw-bass, slow-pad, auto-cutoff-amount, auto-reverb-mix`の4ケース×44.1/48/96 kHzの12条件。128フレーム、準備2秒、評価4秒。エフェクト・EQ・LimiterはOff、Masterは0 dBに設定した実際の連続した音源出力を、前後とも同一の基準Compressorへ通した。 **同じサンプル番号で比較し、波形の位相合わせ・時間ずらしは行わない。**

入力の左右ピークが異なる位置で、両ピークから得たThreshold正規化値の±4 ULPを調べる。瞬時差が1e−4を超えた異なる閾値のうち上位8個を選び、それぞれを4秒間固定して再処理した。Ratio=4、Attack/Release=0 ms、Makeup=0 dB、Mix=100%。対照はKnee=0、1e−12、1e−6、0.1、6 dB。全78組中、3組がRMS基準を超えた。短い区間を切り出してRMSを算出した結果ではない。

最大反例は44100 Hz・`saw-bass`、Threshold=-30.334162112946135 dB、Knee=1.0e-200 dB。左右ともRMS=0.00014490140603432732、peak=0.030429295267208736。float32出力のRMSも0.00014490141045479546となる。

![反例の同一サンプル位置](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o01-precision-boundary.svg)

FMAの一般的な音声精度ではなく、既存Compressorの極小Kneeにおける数値不安定性が採否の制約となった。

[全条件・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o01-compressor-boundary.json)、[反例の17サンプル](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o01-compressor-boundary-trace.csv)。

## 再現資料

[候補の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o01-candidate.patch)を基準コミットへ適用する。音源から出力したinterleaved stereo f64LEの前後ファイルを、[Compressor検証ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/compressor-boundary.rs.txt)へ渡す。引数は`before.f64 after.f64 sample_rate trace.csv`。Thresholdは候補ごとに探索した後、全4秒の処理中は固定する。

[標準123条件の音声統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o01-standard-audio.json)。
