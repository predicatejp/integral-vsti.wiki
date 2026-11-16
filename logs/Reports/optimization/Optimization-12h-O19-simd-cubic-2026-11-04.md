# O19: 通常波形の3次補間をSSE2で評価する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

通常のTriangle/Square/Sawは、4個のf32係数をそれぞれf64へ変換して3次式を読む。1回の16バイト読出しからSSE2で2個ずつ変換し、`(c0 + c2*t²) + t*(c1 + c3*t²)`として計算する。係数とテーブルサイズは同じ。x86_64の必須命令だけを使い、10行追加・2行削除。比較元は`696e505`。

## 速度

Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。20ブロックで変更前後を無作為な順序で実行し、各実行10 ms以上のburn-in、ブロック間5秒。対応のある両側t検定と同時測定ケース全体のHolm補正を使い、有意水準は0.05。±は標準偏差。外れ値の除去は行わない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 37.351 ± 0.492 | 37.360 ± 0.569 | 0.009 ± 0.502 | +0.02% | 0.082 (19) | 0.9353 |
| saw-bass | 63.059 ± 4.845 | 61.222 ± 0.586 | -1.837 ± 4.908 | -2.91% | -1.674 (19) | 0.3315 |
| triangle-pluck | 115.288 ± 1.229 | 113.775 ± 1.676 | -1.513 ± 1.357 | -1.31% | -4.984 (19) | 0.0005768 |
| square-lead | 61.433 ± 0.707 | 60.247 ± 0.651 | -1.186 ± 0.587 | -1.93% | -9.032 (19) | 2.642e-07 |
| saw-chords | 366.640 ± 3.022 | 356.404 ± 6.396 | -10.237 ± 6.296 | -2.79% | -7.271 (19) | 5.373e-06 |
| slow-pad | 469.055 ± 4.201 | 448.152 ± 3.785 | -20.903 ± 3.359 | -4.46% | -27.833 (19) | 1.386e-15 |
| three-osc-keys | 307.219 ± 3.150 | 300.626 ± 2.913 | -6.592 ± 3.057 | -2.15% | -9.643 (19) | 1.037e-07 |
| phase-mod-bell | 176.146 ± 1.644 | 176.736 ± 1.648 | 0.590 ± 0.821 | +0.34% | 3.214 (19) | 0.02741 |
| soft-bass | 86.818 ± 0.786 | 85.950 ± 1.578 | -0.868 ± 1.518 | -1.00% | -2.557 (19) | 0.09642 |
| hard-lead | 72.304 ± 0.589 | 71.061 ± 0.644 | -1.243 ± 0.292 | -1.72% | -19.040 (19) | 1.399e-12 |
| idle-pad | 139.261 ± 1.888 | 139.827 ± 1.817 | 0.566 ± 2.094 | +0.41% | 1.208 (19) | 0.484 |
| auto-cutoff | 379.956 ± 3.428 | 368.620 ± 3.041 | -11.337 ± 3.068 | -2.98% | -16.523 (19) | 1.589e-11 |
| auto-resonance | 420.707 ± 3.975 | 408.133 ± 4.068 | -12.574 ± 3.504 | -2.99% | -16.049 (19) | 2.499e-11 |
| auto-drive | 605.185 ± 4.468 | 596.248 ± 5.450 | -8.937 ± 2.253 | -1.48% | -17.738 (19) | 4.74e-12 |
| auto-mix | 606.571 ± 6.196 | 597.134 ± 4.350 | -9.438 ± 5.223 | -1.56% | -8.080 (19) | 1.3e-06 |
| auto-pan | 413.702 ± 5.928 | 399.510 ± 3.710 | -14.192 ± 4.308 | -3.43% | -14.733 (19) | 1.056e-10 |
| auto-volume | 393.123 ± 3.913 | 380.886 ± 3.878 | -12.237 ± 4.879 | -3.11% | -11.216 (19) | 1.045e-08 |
| auto-width | 406.500 ± 4.024 | 394.261 ± 3.640 | -12.239 ± 4.952 | -3.01% | -11.054 (19) | 1.229e-08 |
| auto-phase-mod | 207.549 ± 1.980 | 208.416 ± 1.802 | 0.867 ± 1.925 | +0.42% | 2.014 (19) | 0.2335 |

[[logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-full.png|alt=標準19ケース]]

14ケースで1.31〜4.46%有意に短縮した。一方、通常波形補間を使用しないPMベルが0.335%有意に遅くなった。コード配置やインライン展開の変化も影響し得るため、統合候補へ適用した20ブロック比較も行うが、後述の追加精度試験で目標を超えたため、この再結合方式は採用しない。

## 精度と命令

100個のテストが成功。標準57条件の最終音声差は最大1.049×10⁻¹⁰、stress 12条件では最大3.352×10⁻⁵だった。テーブル端点を含むMiri試験が成功した。Windows x86_64のコード生成でも`cvtps2pd`・`mulpd`などSSE2だけで対象計算を行うことを確認した。

[20ブロック全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-full.json)・[予備10ブロック](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic.json)・[実測ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic.patch)・[標準音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-standard/audio.json)・[stress音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-stress/audio.json)・[Windows命令一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-windows-instructions.json)

## 低音の3段変調で目標を超過

MIDI0/12/24、3発振器を同じTriangle/Square/Saw、Osc1のMod=200%、Osc2 Tune−500/0cent、Osc3 Tune+2400cent・Mod10/200%、32同位相・各Osc/Master+12dB・44.1/96kHz・3秒の72条件を追加した。最大差はf64で0.0192065、float32で0.0191956となり、絶対0.001を超えた。最悪はMIDI0のSaw、Osc2 Tune−500cent、Osc3 Mod10%だった。

補間式を再結合した微小な差が、後続のADAA位相変調で増幅するため、この版は採用しない。f32からf64への2要素並列変換だけを残し、Horner式の元の演算順を保つ別案を用意する。

[[logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-steep/absolute-error.png|alt=低音3段変調の誤差]]

[追加72条件の全比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-steep/audio.json)

## 統合候補21db175での20ブロック比較

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 22.994 ± 0.113 | 22.961 ± 0.127 | -0.034 ± 0.130 | -0.15% | -1.166 (19) | 0.4858 |
| saw-bass | 45.124 ± 0.147 | 44.875 ± 0.209 | -0.249 ± 0.292 | -0.55% | -3.819 (19) | 0.005789 |
| triangle-pluck | 78.196 ± 0.284 | 77.655 ± 0.180 | -0.541 ± 0.315 | -0.69% | -7.690 (19) | 2.099e-06 |
| square-lead | 46.209 ± 0.285 | 45.448 ± 0.197 | -0.761 ± 0.165 | -1.65% | -20.645 (19) | 2.681e-13 |
| saw-chords | 264.879 ± 1.279 | 254.249 ± 0.575 | -10.630 ± 1.583 | -4.01% | -30.038 (19) | 3.181e-16 |
| slow-pad | 360.403 ± 0.756 | 345.563 ± 2.753 | -14.840 ± 2.836 | -4.12% | -23.402 (19) | 3.06e-14 |
| three-osc-keys | 245.900 ± 2.384 | 240.294 ± 1.106 | -5.606 ± 2.448 | -2.28% | -10.240 (19) | 3.585e-08 |
| phase-mod-bell | 150.273 ± 0.311 | 150.612 ± 0.773 | 0.339 ± 0.668 | +0.23% | 2.274 (19) | 0.139 |
| soft-bass | 71.244 ± 0.297 | 70.936 ± 0.137 | -0.307 ± 0.349 | -0.43% | -3.932 (19) | 0.005366 |
| hard-lead | 58.334 ± 0.141 | 57.763 ± 0.297 | -0.571 ± 0.280 | -0.98% | -9.115 (19) | 1.833e-07 |
| idle-pad | 2.597 ± 0.134 | 2.539 ± 0.142 | -0.058 ± 0.178 | -2.23% | -1.455 (19) | 0.4858 |
| auto-cutoff | 278.336 ± 1.386 | 267.848 ± 1.864 | -10.488 ± 2.457 | -3.77% | -19.090 (19) | 1.038e-12 |
| auto-resonance | 302.187 ± 1.239 | 291.243 ± 2.576 | -10.943 ± 3.001 | -3.62% | -16.309 (19) | 1.503e-11 |
| auto-drive | 519.034 ± 2.230 | 509.268 ± 0.982 | -9.766 ± 2.403 | -1.88% | -18.172 (19) | 2.346e-12 |
| auto-mix | 519.360 ± 2.269 | 510.482 ± 3.075 | -8.878 ± 3.078 | -1.71% | -12.900 (19) | 8.324e-10 |
| auto-pan | 305.760 ± 1.559 | 296.377 ± 4.042 | -9.383 ± 4.276 | -3.07% | -9.813 (19) | 6.418e-08 |
| auto-volume | 293.271 ± 1.201 | 282.626 ± 0.772 | -10.645 ± 1.469 | -3.63% | -32.400 (19) | 8.185e-17 |
| auto-width | 298.970 ± 1.509 | 289.357 ± 1.649 | -9.613 ± 2.062 | -3.22% | -20.848 (19) | 2.393e-13 |
| auto-phase-mod | 173.968 ± 1.261 | 174.339 ± 0.913 | 0.372 ± 1.195 | +0.21% | 1.392 (19) | 0.4858 |

[[logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-combined.png|alt=統合候補からの差]]

15ケースで0.43〜4.12%有意に短縮し、PMの悪化は検出しなかった。ただし、低音3段変調の絶対誤差超過があるため、この再結合版は採用しない。

[統合版比較の全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-combined.json)

## 元のHorner演算順を維持する変換版

係数のf32→f64変換だけをSSE2で2個ずつ行い、補間式は元の`c0 + t*(c1 + t*(c2 + t*c3))`へ戻した。31個のOscillatorテストが成功し、再結合版で差が増幅した72条件はf64/float32とも全サンプルの数値が一致した。

[演算順を保つ差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-exact.patch)・[72条件の音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-exact-steep/audio.json)


Horner順を保持した版は、全帯域の始端・中間・終端を読むMiriテストにも成功した。x86_64-pc-windows-msvc向けのベンチマークobjectをコンパイルし、SSE2の`cvtps2pd`を確認した。実Linuxベンチの帯域波形生成では`cvtss2sd` 16個が`cvtps2pd` 8個へ減り、`mulsd`と`addsd`は各20個のままである。乗算・加算の順序を保ち、型変換だけを2要素ずつ処理している。

[Linux命令情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-exact-instructions.json) / [Windows objectの命令情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-exact-windows-instructions.json)


## Horner順保持版の統合候補上での性能

`b82bbb1`から型変換だけを変更し、20ブロック・19ケースで比較した。全ケースの音声fingerprintは一致した。測定条件・検定方法は前節と同じ。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 22.168 ± 0.105 | 22.215 ± 0.222 | 0.046 ± 0.228 | +0.21% | 0.906 (19) | 1 |
| saw-bass | 44.053 ± 0.193 | 44.709 ± 0.255 | 0.657 ± 0.236 | +1.49% | 12.454 (19) | 2.484e-09 |
| triangle-pluck | 76.961 ± 0.360 | 77.625 ± 0.425 | 0.664 ± 0.496 | +0.86% | 5.986 (19) | 0.0001388 |
| square-lead | 45.140 ± 0.262 | 45.614 ± 0.108 | 0.474 ± 0.262 | +1.05% | 8.085 (19) | 2.292e-06 |
| saw-chords | 254.761 ± 0.851 | 254.310 ± 1.550 | -0.450 ± 1.714 | -0.18% | -1.175 (19) | 1 |
| slow-pad | 352.840 ± 0.611 | 347.651 ± 0.582 | -5.189 ± 0.743 | -1.47% | -31.242 (19) | 1.615e-16 |
| three-osc-keys | 240.293 ± 1.568 | 239.959 ± 1.331 | -0.335 ± 2.275 | -0.14% | -0.658 (19) | 1 |
| phase-mod-bell | 149.788 ± 0.406 | 149.958 ± 0.468 | 0.170 ± 0.457 | +0.11% | 1.669 (19) | 0.7809 |
| soft-bass | 69.994 ± 0.226 | 70.646 ± 0.243 | 0.652 ± 0.271 | +0.93% | 10.769 (19) | 2.677e-08 |
| hard-lead | 57.496 ± 0.182 | 57.740 ± 0.575 | 0.245 ± 0.595 | +0.43% | 1.837 (19) | 0.7145 |
| idle-pad | 2.480 ± 0.112 | 2.566 ± 0.166 | 0.085 ± 0.206 | +3.44% | 1.854 (19) | 0.7145 |
| auto-cutoff | 269.472 ± 1.785 | 268.008 ± 1.060 | -1.464 ± 1.755 | -0.54% | -3.731 (19) | 0.01557 |
| auto-resonance | 292.623 ± 1.172 | 291.378 ± 0.499 | -1.245 ± 1.258 | -0.43% | -4.425 (19) | 0.003489 |
| auto-drive | 512.654 ± 2.327 | 509.520 ± 1.466 | -3.134 ± 2.912 | -0.61% | -4.813 (19) | 0.001691 |
| auto-mix | 511.665 ± 0.742 | 509.961 ± 3.455 | -1.704 ± 3.465 | -0.33% | -2.200 (19) | 0.4041 |
| auto-pan | 296.514 ± 1.056 | 295.102 ± 1.084 | -1.412 ± 1.414 | -0.48% | -4.465 (19) | 0.003448 |
| auto-volume | 288.042 ± 18.062 | 282.490 ± 0.622 | -5.551 ± 18.160 | -1.93% | -1.367 (19) | 1 |
| auto-width | 289.626 ± 0.618 | 289.312 ± 2.015 | -0.314 ± 2.122 | -0.11% | -0.662 (19) | 1 |
| auto-phase-mod | 173.872 ± 0.586 | 173.895 ± 0.843 | 0.024 ± 0.879 | +0.01% | 0.120 (19) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-exact-combined.png|alt=Horner順を保持したSSE2変換]]

Padは1.47%、Cutoff/Resonance/Drive/Panの連続変更は0.43〜0.61%短縮した。一方、Saw/Triangle/Square/Softは0.86〜1.49%遅くなったため、この版も採用しない。命令数だけではなく、c3を取り出すshuffleがHorner評価の依存列へ加わる点が速度へ影響する可能性がある。

[全ブロックと統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-exact-combined.json) / [測定ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O19-simd-cubic/simd-cubic-exact.patch)
