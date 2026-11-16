# ADAA原始関数のHorner FMA：精度比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

通常の波形差は小さい一方、既存Compressorの極小の正のKneeで誤差が増幅され、absolute RMS −80 dBFSの条件を超えた。この候補は採用しない。

| 比較 | 最大absolute RMS誤差 |
|---|---:|
| 独立したオシレータ1152条件 | 6.11883e-10 (-184.267 dBFS) |
| 後段Compressor、固定Threshold・Knee=1e−200 dB | 0.000133408 (-77.496 dBFS) |
| 合格基準 | 0.0001 (−80 dBFS) |

![RMS比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o03-precision-rms.svg)

## 変更と通常条件

基準は`ba12d024181de0270be8b067b2f3d8b894181ebf`。前後ともLinux x86_64、Rust最適化レベル3、codegen-units=16、`target-feature=+avx2,+fma`で比較。ADAAのp2・p1・rawを求めるHorner式だけをFMAにした。区間選択、近接点式、差商の順序を保持した。

独立比較は4波形（Sine/Triangle/Square/Saw）×3レート×8周波数（0、1e−9、1、20、55、440、4186、12543 Hz）×Unison 1/3/7×4種類の変調列、各4096サンプル。各条件の全ユニゾンでRMSを集計。

## 継続波形からCompressorへの入力

`phase-mod-bell, auto-phase-mod, ping-pong-keys, slow-pad`の4ケース×44.1/48/96 kHzの12条件。128フレーム、準備2秒、評価4秒。エフェクト・EQ・LimiterはOff、Masterは0 dBに設定した実際の連続した音源出力を、前後とも同一の基準Compressorへ通した。slow-padだけOsc2/Osc3 Modを100%にして3段の位相変調を追加した。 **同じサンプル番号で比較し、波形の位相合わせ・時間ずらしは行わない。**

入力の左右ピークが異なる位置で、両ピークから得たThreshold正規化値の±4 ULPを調べる。瞬時差が1e−4を超えた異なる閾値のうち上位8個を選び、それぞれを4秒間固定して再処理した。Ratio=4、Attack/Release=0 ms、Makeup=0 dB、Mix=100%。対照はKnee=0、1e−12、1e−6、0.1、6 dB。全240組中、6組がRMS基準を超えた。短い区間を切り出してRMSを算出した結果ではない。

最大反例は44100 Hz・`phase-mod-bell`、Threshold=-28.041673982939155 dB、Knee=1.0e-200 dB。左右ともRMS=0.00013340804142088371、peak=0.039620166916479529。float32出力のRMSも0.00013340804677677858となる。

![反例の同一サンプル位置](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o03-precision-boundary.svg)

FMAの一般的な音声精度ではなく、既存Compressorの極小Kneeにおける数値不安定性が採否の制約となった。

[全条件・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o03-compressor-boundary.json)、[反例の17サンプル](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o03-compressor-boundary-trace.csv)。

## 再現資料

[候補の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o03-candidate.patch)を基準コミットへ適用する。音源から出力したinterleaved stereo f64LEの前後ファイルを、[Compressor検証ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/compressor-boundary.rs.txt)へ渡す。引数は`before.f64 after.f64 sample_rate trace.csv`。Thresholdは候補ごとに探索した後、全4秒の処理中は固定する。

[生波形比較ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o03-raw-comparison.rs.txt)は同じディレクトリの`baseline/`と`candidate/`を参照する。`rustc --edition=2024 -C opt-level=3 -C target-feature=+avx2,+fma comparison.rs -o comparison`でビルドし、CSVを標準出力へ保存する。

[生波形1152条件の音声統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o03-raw-difference.csv)。
