# 3点ADAA原始関数のAVX2並列評価：精度

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

同じTable上のp2(a)、p2(b)、p2(c)をAVX2の3laneで並列に計算した。第4laneは0とし、結果へ使わない。Horner各段の乗算・加算順、位相の折り返し、係数選択、差商を維持する。

| 検証 | 結果 |
|---|---|
| Oscillatorの既存nativeテスト | 35件成功 |
| 独立した波形差の1152条件 | 全条件のabsolute RMS/peak誤差が0 |
| 不正メモリアクセスを防ぐ範囲 | 各6要素係数配列の先頭4要素だけをload、4要素結果配列内へstore |

![波形・レート別の検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o07-precision.svg)

基準は`ba12d024181de0270be8b067b2f3d8b894181ebf`。前後ともLinux x86_64、Rust opt-level=3、`target-feature=+avx2,+fma`。FMAは明示的に使用しない。4波形×44.1/48/96 kHz×8周波数（0、1e−9、1、20、55、440、4186、12543 Hz）×Unison 1/3/7×4変調列を比較した。Detune=25 cent、Phase=Zero。各4096サンプルを同じ位置で比較し、位相合わせ・時間ずらしは行わない。各条件のRMSは全ユニゾンの生波形に対して求めた。

変調列は0、振幅0.3の正弦波、振幅2.55の正弦波、257サンプル周期の−2.55/+2.55切替。反復点、極低音、周期・対称性の境界、変調の急変を含む。

[全1152条件のRMS/peak](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o07-raw-difference.csv)。

## 再現資料

[候補の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o07-candidate.patch)を基準コミットへ適用する。

[生波形比較ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/o07-raw-comparison.rs.txt)は同じディレクトリの`baseline/`と`candidate/`を参照する。`rustc --edition=2024 -C opt-level=3 -C target-feature=+avx2,+fma comparison.rs -o comparison`でビルドし、CSVを標準出力へ保存する。
