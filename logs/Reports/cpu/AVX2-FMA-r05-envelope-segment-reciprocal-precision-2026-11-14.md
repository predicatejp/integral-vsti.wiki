# R05：エンベロープの時刻と区間長を逆数化

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

R02に加え、段階更新時に時間パラメーターの逆数を保持して、各サンプルのrampの除算を乗算へ変える。逆数が非有限となる微小値は元の除算を使う。境界判定の式は維持する。

誤差上限を超える代案として速度を比較する。基準はmain `ba12d024181de0270be8b067b2f3d8b894181ebf`、前後ともLinux x86_64、AVX2/FMA、Rust 1.99.1、opt-level=3、codegen-units=16。

| 比較 | 最大絶対RMS誤差 |
| --- | ---: |
| 標準41ケース×44.1/48/96 kHz、f64 | 3.9862983e-13 (-247.99 dBFS) |
| 同じ波形をf32へ丸めた後 | 1.2023323e-11 (-218.40 dBFS) |
| 後段Compressorの極小Knee | 0.00018796556 (-74.52 dBFS) |

![条件別の絶対RMS誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r05-envelope-segment-reciprocal/precision.svg)

標準比較は準備2秒・評価4秒、128sample/block。同じ時刻・同じチャンネルで全4秒を比較し、位相合わせや時間ずらしを行わない。

後段は同一の基準Compressor、Ratio=4、Attack/Release=0 ms、Makeup=0 dB、Mix=100%。連続波形のピークから閾値の候補を探し、それぞれを4秒間固定して評価する。最大反例は44100 Hzの`saw-bass`、Threshold=-28.074048232323701 dB、Knee=1.0e-200 dB、出力差のpeak=0.039472769。Knee=0、1e−12、1e−6、0.1、6 dBも同じ条件で比較した。微小な入力差が既存Compressorの極小Kneeで増幅される。

Envelope/Voice/Synthの既存試験結果を個別記録へ保存した。

[標準条件の全RMS・peak](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r05-envelope-segment-reciprocal/standard-audio.json)、[Compressorの全条件と結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/r05-envelope-segment-reciprocal/compressor-boundary.json)。

[速度測定](AVX2-FMA-r05-envelope-segment-reciprocal-2026-11-14)、[誤差制約を外した候補一覧](AVX2-FMA-error-tradeoffs-2026-11-14)。
