# O23: 位相3点のソートをSSE2 min/maxへ置き換える

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

ADAA2の位相3点を、3回の条件付きswapから6個のSSE2 min/maxによるネットワークへ置き換える。入力位相は有限値であり、x86_64の必須命令だけを使う。比較元は`696e505`。

## 速度

Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。10ブロックで変更前後を無作為な順序で実行し、各実行10 ms以上のburn-in、ブロック間5秒。対応のある両側t検定と同時測定ケース全体のHolm補正を使い、有意水準は0.05。±は標準偏差。外れ値の除去は行わない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| phase-mod-bell | 174.113 ± 0.406 | 182.001 ± 0.433 | 7.888 ± 0.558 | +4.53% | 44.693 (9) | 4.919e-11 |
| phase-mod-triangle | 189.537 ± 1.199 | 194.277 ± 0.350 | 4.740 ± 1.107 | +2.50% | 13.546 (9) | 1.09e-06 |
| phase-mod-square | 189.495 ± 0.514 | 196.818 ± 0.475 | 7.324 ± 0.744 | +3.86% | 31.137 (9) | 8.911e-10 |
| phase-mod-saw | 188.270 ± 0.730 | 198.653 ± 0.560 | 10.383 ± 0.580 | +5.51% | 56.625 (9) | 6.728e-12 |
| phase-mod-strong-sine | 205.638 ± 0.436 | 212.636 ± 0.351 | 6.998 ± 0.593 | +3.40% | 37.290 (9) | 2.134e-10 |
| phase-mod-strong-triangle | 231.413 ± 2.217 | 240.602 ± 1.661 | 9.189 ± 2.615 | +3.97% | 11.113 (9) | 4.43e-06 |
| phase-mod-strong-square | 228.116 ± 1.043 | 225.413 ± 0.356 | -2.704 ± 0.847 | -1.19% | -10.091 (9) | 6.638e-06 |
| phase-mod-strong-saw | 216.643 ± 0.375 | 240.412 ± 1.171 | 23.769 ± 1.243 | +10.97% | 60.449 (9) | 4.209e-12 |
| auto-phase-mod | 205.701 ± 1.310 | 213.623 ± 2.809 | 7.922 ± 3.101 | +3.85% | 8.080 (9) | 2.044e-05 |

[[logs/assets/optimization-12h-2026-11-04/O23-simd-phase-sort/simd-sort.png|alt=9種類のPM設定]]

通常のPMと強いModを含む9ケース中8ケースで2.50〜10.97%有意に遅くなった。強いSquare変調だけ1.19%短縮した。分岐の削除による利点より、min/maxの依存列を毎回評価する負担が大きいと考えられる。この版は採用しない。

## 精度

31個のOscillatorテストが成功。stress 12条件はf64/float32とも数値として全サンプル一致した。±0、subnormal、周期・半周期・セル境界等の16座標を4波形・5帯域の全3点組合せで確認し、81,920組中36組だけbitが異なった。最大差3.071×10⁻¹³は[-0,-0,+0]で、同値時に選ぶ符号付き0の違いによる。

[全試行と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O23-simd-phase-sort/simd-sort.json)・[差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O23-simd-phase-sort/simd-sort.patch)・[測定ケース追加](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O23-simd-phase-sort/pm-sort-suite.patch)・[stress音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O23-simd-phase-sort/simd-sort-stress/audio.json)・[境界81,920組](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O23-simd-phase-sort/simd-sort-edges.json)
