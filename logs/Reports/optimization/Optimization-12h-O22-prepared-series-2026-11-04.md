# O22: 発振器の定常入力準備とVoice系列生成

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と設計

各サンプルで3発振器のノート世代・周波数・ユニゾン設定を繰り返し照合している。パラメーターやノートが変わらない区間の最初のサンプルで設定を反映し、その後は準備済みの入口から波形生成と状態更新を行う。

Voiceの系列入口は、最初のサンプルを従来の生成経路で処理し、残りをprepared経路で処理する。activeはAHDSRから毎サンプル渡し、位相変調も毎サンプルOsc3→Osc2→Osc1の順序を維持する。ノート・波形・周波数等が変わる区間では最初から準備し直す。入力を検証済みとする内部入口のSafety条件も明記する。

Synthesizerは32サンプルずつ固定長stack配列を使い、Voiceの加算順を維持する。フィルタまでのDryとディストーション後のWetをVoiceごとに生成し、Dryの1サンプル遅延と出力時のMixを維持する。Clipper切替中は既存の1サンプル経路へ戻す。設定をサンプルごとに変更するオートメーション区間も1サンプル経路を使う。

比較は`bbf8284`を基点とするR14（消音補助発振器だけを系列更新する案）から始めた。各比較の測定ソース差分を末尾に保存する。

## V1: 全発振器のprepared入口

Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。10ブロックで変更前後を無作為な順序で実行し、各実行10 ms以上のburn-in、ブロック間5秒。対応のある両側t検定と同時測定ケース全体のHolm補正を使い、有意水準は0.05。±は標準偏差。外れ値の除去は行わない。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 23.002 ± 0.163 | 22.810 ± 0.181 | -0.192 ± 0.146 | -0.83% | -4.151 (9) | 0.01985 |
| saw-bass | 52.007 ± 1.585 | 49.547 ± 0.485 | -2.459 ± 1.633 | -4.73% | -4.763 (9) | 0.01026 |
| triangle-pluck | 77.982 ± 0.452 | 80.112 ± 0.683 | 2.131 ± 0.520 | +2.73% | 12.964 (9) | 6.364e-06 |
| square-lead | 46.187 ± 0.497 | 45.488 ± 0.394 | -0.699 ± 0.255 | -1.51% | -8.674 (9) | 0.00015 |
| saw-chords | 272.946 ± 1.998 | 271.900 ± 1.905 | -1.046 ± 1.394 | -0.38% | -2.373 (9) | 0.2085 |
| slow-pad | 368.352 ± 2.254 | 368.644 ± 3.736 | 0.292 ± 3.830 | +0.08% | 0.241 (9) | 0.8151 |
| three-osc-keys | 283.053 ± 2.303 | 238.855 ± 2.330 | -44.198 ± 3.352 | -15.61% | -41.696 (9) | 2.356e-10 |
| phase-mod-bell | 170.682 ± 1.993 | 142.851 ± 1.025 | -27.831 ± 1.926 | -16.31% | -45.688 (9) | 1.096e-10 |
| soft-bass | 76.383 ± 0.684 | 78.130 ± 0.621 | 1.747 ± 0.245 | +2.29% | 22.574 (9) | 5.294e-08 |
| hard-lead | 61.112 ± 0.280 | 62.916 ± 0.422 | 1.804 ± 0.544 | +2.95% | 10.491 (9) | 3.597e-05 |
| idle-pad | 0.997 ± 0.058 | 0.974 ± 0.008 | -0.022 ± 0.060 | -2.26% | -1.181 (9) | 0.8031 |
| auto-cutoff | 345.176 ± 2.637 | 351.909 ± 1.604 | 6.732 ± 2.223 | +1.95% | 9.576 (9) | 7.178e-05 |
| auto-resonance | 385.583 ± 3.628 | 398.005 ± 17.684 | 12.422 ± 16.796 | +3.22% | 2.339 (9) | 0.2085 |
| auto-drive | 563.711 ± 2.182 | 567.715 ± 3.070 | 4.005 ± 1.503 | +0.71% | 8.425 (9) | 0.0001753 |
| auto-mix | 564.669 ± 2.768 | 569.683 ± 7.563 | 5.015 ± 6.383 | +0.89% | 2.484 (9) | 0.2084 |
| auto-pan | 378.581 ± 7.069 | 381.371 ± 2.487 | 2.790 ± 8.130 | +0.74% | 1.085 (9) | 0.8031 |
| auto-volume | 357.882 ± 2.499 | 364.322 ± 3.322 | 6.439 ± 4.391 | +1.80% | 4.637 (9) | 0.01102 |
| auto-width | 370.942 ± 3.084 | 375.091 ± 2.018 | 4.149 ± 3.541 | +1.12% | 3.706 (9) | 0.03414 |
| auto-phase-mod | 205.720 ± 1.874 | 202.435 ± 0.800 | -3.286 ± 1.852 | -1.60% | -5.611 (9) | 0.003624 |

[[logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-vs-muted.png|alt=R14からprepared V1]]

3発振器音色は15.62%、PMベルは16.31%短縮した。Triangle、Soft/Hard、Cutoff/Drive/Volume/Widthの連続変更では0.71〜2.95%有意に遅くなった。

## V2: 元のinline属性を保持

1サンプルの本体をconst genericの内部メソッドへ移した際に、元のinline属性が失われていた。その属性を戻した変更だけを比較した。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 22.878 ± 0.371 | 22.816 ± 0.229 | -0.062 ± 0.363 | -0.27% | -0.540 (9) | 1 |
| saw-bass | 49.602 ± 0.496 | 49.678 ± 0.602 | 0.076 ± 0.624 | +0.15% | 0.386 (9) | 1 |
| triangle-pluck | 80.278 ± 0.917 | 80.035 ± 1.056 | -0.243 ± 0.728 | -0.30% | -1.057 (9) | 1 |
| square-lead | 45.491 ± 0.324 | 45.434 ± 0.333 | -0.057 ± 0.369 | -0.13% | -0.489 (9) | 1 |
| saw-chords | 272.133 ± 2.237 | 271.534 ± 2.125 | -0.599 ± 1.765 | -0.22% | -1.073 (9) | 1 |
| slow-pad | 367.065 ± 1.701 | 366.833 ± 2.200 | -0.231 ± 2.199 | -0.06% | -0.332 (9) | 1 |
| three-osc-keys | 239.750 ± 2.301 | 238.363 ± 1.576 | -1.387 ± 1.673 | -0.58% | -2.622 (9) | 0.3602 |
| phase-mod-bell | 143.234 ± 1.285 | 144.945 ± 2.075 | 1.711 ± 2.721 | +1.19% | 1.989 (9) | 0.8574 |
| soft-bass | 78.410 ± 0.774 | 77.732 ± 0.442 | -0.678 ± 0.509 | -0.86% | -4.215 (9) | 0.03158 |
| hard-lead | 62.949 ± 0.313 | 62.917 ± 0.574 | -0.032 ± 0.623 | -0.05% | -0.162 (9) | 1 |
| idle-pad | 0.980 ± 0.010 | 0.975 ± 0.011 | -0.004 ± 0.012 | -0.44% | -1.154 (9) | 1 |
| auto-cutoff | 352.490 ± 2.345 | 334.789 ± 2.137 | -17.701 ± 2.367 | -5.02% | -23.645 (9) | 3.716e-08 |
| auto-resonance | 392.177 ± 4.408 | 376.049 ± 1.345 | -16.128 ± 4.682 | -4.11% | -10.893 (9) | 2.622e-05 |
| auto-drive | 567.757 ± 3.532 | 570.230 ± 3.240 | 2.473 ± 3.138 | +0.44% | 2.493 (9) | 0.4113 |
| auto-mix | 569.026 ± 3.316 | 568.985 ± 1.610 | -0.041 ± 3.778 | -0.01% | -0.035 (9) | 1 |
| auto-pan | 382.712 ± 3.802 | 367.349 ± 3.080 | -15.363 ± 2.779 | -4.01% | -17.481 (9) | 4.746e-07 |
| auto-volume | 362.812 ± 1.950 | 347.095 ± 2.533 | -15.718 ± 1.244 | -4.33% | -39.940 (9) | 3.655e-10 |
| auto-width | 376.088 ± 2.222 | 360.943 ± 2.264 | -15.145 ± 2.617 | -4.03% | -18.300 (9) | 3.373e-07 |
| auto-phase-mod | 203.309 ± 1.630 | 203.106 ± 1.416 | -0.203 ± 1.864 | -0.10% | -0.345 (9) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-inline.png|alt=inline属性の差]]

Cutoff/Resonance/Pan/Volume/Width連続変更が4.01〜5.02%、Soft bassが0.86%有意に短縮した。有意な悪化は検出しなかった。

## V3: ディストーション有効時も系列生成

Voiceのフィルタまでを系列生成してから、同じVoice固有の履歴で各サンプルをADAA2処理する。VoiceごとのDry/Wet加算順を保持する。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 22.873 ± 0.382 | 22.713 ± 0.275 | -0.159 ± 0.509 | -0.70% | -0.990 (9) | 1 |
| saw-bass | 49.265 ± 0.142 | 49.331 ± 0.169 | 0.066 ± 0.171 | +0.13% | 1.216 (9) | 1 |
| triangle-pluck | 79.614 ± 0.238 | 79.555 ± 0.397 | -0.059 ± 0.522 | -0.07% | -0.356 (9) | 1 |
| square-lead | 46.087 ± 2.859 | 45.200 ± 0.192 | -0.886 ± 2.883 | -1.92% | -0.972 (9) | 1 |
| saw-chords | 270.531 ± 0.558 | 270.590 ± 1.063 | 0.058 ± 1.235 | +0.02% | 0.149 (9) | 1 |
| slow-pad | 365.769 ± 0.542 | 365.782 ± 2.172 | 0.013 ± 2.312 | +0.00% | 0.018 (9) | 1 |
| three-osc-keys | 237.475 ± 0.269 | 238.218 ± 1.328 | 0.744 ± 1.168 | +0.31% | 2.014 (9) | 1 |
| phase-mod-bell | 144.155 ± 1.211 | 145.543 ± 5.800 | 1.388 ± 6.004 | +0.96% | 0.731 (9) | 1 |
| soft-bass | 77.607 ± 0.315 | 63.671 ± 0.339 | -13.936 ± 0.198 | -17.96% | -222.221 (9) | 7.315e-17 |
| hard-lead | 62.650 ± 0.278 | 51.115 ± 0.090 | -11.535 ± 0.280 | -18.41% | -130.258 (9) | 8.472e-15 |
| idle-pad | 0.976 ± 0.010 | 0.975 ± 0.015 | -0.001 ± 0.021 | -0.08% | -0.114 (9) | 1 |
| auto-cutoff | 334.999 ± 2.494 | 333.929 ± 0.832 | -1.070 ± 2.264 | -0.32% | -1.495 (9) | 1 |
| auto-resonance | 376.855 ± 4.236 | 377.085 ± 3.015 | 0.230 ± 3.890 | +0.06% | 0.187 (9) | 1 |
| auto-drive | 568.380 ± 1.057 | 571.923 ± 1.446 | 3.543 ± 1.672 | +0.62% | 6.699 (9) | 0.001506 |
| auto-mix | 578.798 ± 34.510 | 571.799 ± 0.898 | -7.000 ± 34.826 | -1.21% | -0.636 (9) | 1 |
| auto-pan | 365.590 ± 1.228 | 367.517 ± 2.258 | 1.926 ± 2.001 | +0.53% | 3.045 (9) | 0.2225 |
| auto-volume | 346.594 ± 1.306 | 346.105 ± 0.415 | -0.489 ± 1.588 | -0.14% | -0.973 (9) | 1 |
| auto-width | 359.513 ± 0.856 | 361.795 ± 3.368 | 2.282 ± 3.078 | +0.63% | 2.344 (9) | 0.6558 |
| auto-phase-mod | 202.417 ± 1.032 | 202.991 ± 1.493 | 0.575 ± 2.117 | +0.28% | 0.859 (9) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-distortion.png|alt=ディストーション系列化]]

Soft bassは17.96%、Hard leadは18.41%有意に短縮した。Drive連続変更は0.623%有意に遅くなった。これらは途中案同士の結果であり、採用判断には最新の統合候補`21db175`からの20ブロック比較を用いる。

## 波形と検証

V3の標準19ケース×3レート×6秒、およびKeep/Zero/Random・Noise・補助発振器再有効化・Clipper切替・1/2/7/31/32/33/127サンプル長を組み合わせた9条件は、全サンプルの数値が一致した。

最新統合候補へ移した版でも、標準57条件と追加9条件がf64/float32とも数値として全サンプル一致した。106テストとClippyが成功し、系列と単発生成をノートオフ・停止・Clipper遷移・可変長の境界で比較する回帰テストも成功した。

[系列測定harness差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/block-standard.patch)・[比較元R14差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-before.patch)・[V1差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-v1.patch)・[V2差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-inline.patch)・[V3差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-distortion.patch)

[V1全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-vs-muted.json)・[V2全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-inline.json)・[V3全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-distortion.json)・[V3標準音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-distortion-standard/audio.json)・[V3境界音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-distortion-batch-stress/audio.json)・[最新統合版への差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-combined-final.patch)・[最新統合版標準音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-combined-standard/audio.json)・[最新統合版境界音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-combined-batch-stress/audio.json)

## 配列の受け渡しに残ったコピー

実バイナリを逆アセンブルしたところ、32サンプルの配列を値でzipへ渡す2箇所に、512バイトのmemcpyが残っていた。参照を渡す2行の変更で、両方の呼出しが消えた。

| アセンブリ上の量 | 値渡し | 参照渡し |
|---|---:|---:|
| Synthesizer::generate_samples内のmemcpy呼出し箇所 | 2 | 0 |
| 同関数のstack確保量 | 2248バイト | 1720バイト |

境界を含む9条件の音声はf64/float32とも数値として全サンプル一致し、系列と単発生成の回帰テストも成功した。

[参照zipの2行差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-borrow-only.patch)・[参照zip版の全差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-borrow.patch)・[音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-borrow-stress/audio.json)

## 統合候補21db175に対する20ブロック比較

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 23.299 ± 0.354 | 16.614 ± 0.197 | -6.685 ± 0.288 | -28.69% | -103.787 (19) | 1.728e-26 |
| saw-bass | 45.209 ± 0.549 | 35.872 ± 1.210 | -9.337 ± 0.967 | -20.65% | -43.196 (19) | 1.762e-19 |
| triangle-pluck | 78.907 ± 0.807 | 64.279 ± 0.983 | -14.628 ± 0.782 | -18.54% | -83.626 (19) | 8.893e-25 |
| square-lead | 46.153 ± 0.559 | 34.644 ± 0.685 | -11.510 ± 0.481 | -24.94% | -107.114 (19) | 1.017e-26 |
| saw-chords | 266.932 ± 2.302 | 212.093 ± 2.300 | -54.839 ± 1.835 | -20.54% | -133.680 (19) | 1.722e-28 |
| slow-pad | 362.845 ± 3.334 | 300.684 ± 3.247 | -62.160 ± 1.727 | -17.13% | -160.942 (19) | 5.379e-30 |
| three-osc-keys | 246.898 ± 3.328 | 206.177 ± 2.345 | -40.721 ± 2.288 | -16.49% | -79.599 (19) | 2.077e-24 |
| phase-mod-bell | 150.974 ± 1.574 | 138.086 ± 1.485 | -12.888 ± 0.893 | -8.54% | -64.552 (19) | 9.973e-23 |
| soft-bass | 71.464 ± 0.888 | 45.817 ± 1.272 | -25.646 ± 0.991 | -35.89% | -115.725 (19) | 2.503e-27 |
| hard-lead | 58.543 ± 0.634 | 40.396 ± 0.498 | -18.147 ± 0.360 | -31.00% | -225.227 (19) | 9.605e-33 |
| idle-pad | 2.255 ± 0.070 | 0.974 ± 0.010 | -1.281 ± 0.067 | -56.80% | -85.120 (19) | 6.887e-25 |
| auto-cutoff | 280.884 ± 2.918 | 285.953 ± 2.664 | 5.070 ± 1.538 | +1.80% | 14.744 (19) | 5.215e-11 |
| auto-resonance | 305.565 ± 4.032 | 302.022 ± 2.920 | -3.544 ± 3.192 | -1.16% | -4.965 (19) | 0.0001393 |
| auto-drive | 524.316 ± 5.105 | 532.440 ± 4.911 | 8.124 ± 2.825 | +1.55% | 12.862 (19) | 3.979e-10 |
| auto-mix | 523.829 ± 4.522 | 531.363 ± 4.854 | 7.534 ± 2.411 | +1.44% | 13.975 (19) | 1.139e-10 |
| auto-pan | 309.000 ± 3.384 | 314.389 ± 3.034 | 5.389 ± 3.144 | +1.74% | 7.667 (19) | 9.402e-07 |
| auto-volume | 295.311 ± 2.856 | 301.377 ± 2.759 | 6.066 ± 1.306 | +2.05% | 20.778 (19) | 1.272e-13 |
| auto-width | 303.323 ± 3.927 | 307.981 ± 3.643 | 4.658 ± 4.118 | +1.54% | 5.059 (19) | 0.0001393 |
| auto-phase-mod | 176.605 ± 1.846 | 179.452 ± 1.922 | 2.847 ± 1.476 | +1.61% | 8.623 (19) | 2.163e-07 |

[[logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-combined.png|alt=統合候補からの差]]

固定音色は8.54〜35.89%、idleは56.80%有意に短縮した。Resonance連続変更は1.16%短縮した一方、その他の連続変更は1.44〜2.05%有意に遅くなった。この測定は配列参照化前の版で行った。

逆アセンブルでは、元のVoice生成関数へ展開されていた波形生成とFilterが、共通化後には別関数呼出しになっていた。元の単発生成関数は11,200バイト、共通化後の単発経路は5,760バイトであり、コード生成の差がある。2関数のinline属性を明示し、参照zipと合わせて再比較する。

[20ブロック全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-combined.json)・[測定版の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-combined.patch)


## 波形生成とフィルタのinline指定、stack配列の参照走査

定常区間の512バイト配列を`zip`へ値渡ししていた2箇所を参照渡しへ変え、実バイナリの`memcpy`を2個から0個へ減らした。さらに`Oscillator::generate_waveform_sample`と外側の`Filter::process_sample`を`inline(always)`とし、既存1サンプル経路に新たに現れた呼出しを除いた。C5 (`21db175`) と20ブロックで比較した。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 23.197 ± 0.317 | 15.007 ± 0.771 | -8.190 ± 0.869 | -35.31% | -42.139 (19) | 3.433e-19 |
| saw-bass | 45.175 ± 0.500 | 32.915 ± 0.471 | -12.260 ± 0.459 | -27.14% | -119.490 (19) | 1.278e-27 |
| triangle-pluck | 78.507 ± 0.766 | 60.562 ± 0.563 | -17.946 ± 0.626 | -22.86% | -128.204 (19) | 3.585e-28 |
| square-lead | 46.580 ± 2.396 | 34.013 ± 0.504 | -12.567 ± 2.524 | -26.98% | -22.271 (19) | 4.47e-14 |
| saw-chords | 266.028 ± 2.521 | 202.825 ± 1.856 | -63.203 ± 1.260 | -23.76% | -224.267 (19) | 9.869e-33 |
| slow-pad | 362.831 ± 3.460 | 291.079 ± 4.655 | -71.753 ± 5.214 | -19.78% | -61.540 (19) | 2.955e-22 |
| three-osc-keys | 246.005 ± 2.614 | 199.157 ± 2.302 | -46.848 ± 2.637 | -19.04% | -79.439 (19) | 2.55e-24 |
| phase-mod-bell | 150.297 ± 1.339 | 131.545 ± 1.258 | -18.752 ± 0.942 | -12.48% | -89.011 (19) | 3.179e-25 |
| soft-bass | 71.330 ± 0.746 | 42.543 ± 0.455 | -28.788 ± 0.399 | -40.36% | -322.652 (19) | 1.04e-35 |
| hard-lead | 58.456 ± 0.532 | 39.808 ± 0.330 | -18.648 ± 0.391 | -31.90% | -213.259 (19) | 2.424e-32 |
| idle-pad | 2.649 ± 1.817 | 0.974 ± 0.011 | -1.675 ± 1.816 | -63.24% | -4.127 (19) | 0.001721 |
| auto-cutoff | 280.930 ± 3.266 | 286.273 ± 3.422 | 5.343 ± 3.545 | +1.90% | 6.739 (19) | 7.747e-06 |
| auto-resonance | 303.908 ± 2.849 | 300.755 ± 2.905 | -3.152 ± 1.901 | -1.04% | -7.417 (19) | 3.037e-06 |
| auto-drive | 522.278 ± 4.314 | 525.881 ± 6.287 | 3.603 ± 4.239 | +0.69% | 3.801 (19) | 0.002416 |
| auto-mix | 522.424 ± 4.161 | 524.520 ± 4.344 | 2.096 ± 2.785 | +0.40% | 3.365 (19) | 0.003251 |
| auto-pan | 308.016 ± 4.035 | 313.159 ± 2.870 | 5.143 ± 3.287 | +1.67% | 6.998 (19) | 5.761e-06 |
| auto-volume | 294.908 ± 2.714 | 301.162 ± 2.693 | 6.254 ± 2.018 | +2.12% | 13.857 (19) | 1.76e-10 |
| auto-width | 301.991 ± 2.967 | 308.201 ± 4.205 | 6.210 ± 1.927 | +2.06% | 14.408 (19) | 1.004e-10 |
| auto-phase-mod | 176.493 ± 1.594 | 183.358 ± 4.033 | 6.866 ± 3.789 | +3.89% | 8.103 (19) | 9.704e-07 |

[[logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-inline-all.png|alt=参照走査とinline指定の結果]]

固定音色は12.48〜40.36%短縮したが、Modオートメーションは3.89%、Cutoff/Pan/Volume/Widthは1.67〜2.12%、Drive/Mixは0.40〜0.69%遅くなった。107テストとClippyは成功し、可変長・Random・Noise・再発音・Clipper切替を含む9条件の出力は両精度とも全サンプルの数値が一致した。

追加の命令解析では、C5のSynthesizer 1サンプル本体は435行でVoiceを呼び出すのに対し、この版はVoice本体が展開され3183行になっていた。大きいVoice本体の展開範囲を固定する必要がある。

[全ブロックと統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-inline-all.json) / [測定ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-inline-all.patch) / [音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-inline-all-stress/audio.json)


## 採用候補: 通常のVoice呼出し境界を保つ

公開Voice::generate_sampleをinline(never)とし、通常経路をC5と同じ呼出し構造へ戻した。実バイナリのSynthesizer 1サンプル本体は435行、Voice本体は2591行となり、C5と同じ命令数・呼出し先になった。定常区間のprepared生成は維持する。比較元はC5 (`21db175`)、20ブロック・19ケース。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 23.055 ± 0.283 | 15.803 ± 0.166 | -7.252 ± 0.322 | -31.45% | -100.821 (19) | 2.995e-26 |
| saw-bass | 45.318 ± 3.039 | 32.961 ± 1.621 | -12.357 ± 3.520 | -27.27% | -15.701 (19) | 2.212e-11 |
| triangle-pluck | 78.193 ± 1.095 | 60.799 ± 1.061 | -17.393 ± 1.591 | -22.24% | -48.885 (19) | 1.904e-20 |
| square-lead | 45.710 ± 0.150 | 33.572 ± 0.116 | -12.138 ± 0.108 | -26.55% | -503.372 (19) | 2.226e-39 |
| saw-chords | 264.555 ± 0.545 | 201.229 ± 1.082 | -63.327 ± 1.162 | -23.94% | -243.791 (19) | 2.022e-33 |
| slow-pad | 360.133 ± 2.528 | 287.736 ± 1.232 | -72.397 ± 2.903 | -20.10% | -111.545 (19) | 5.03e-27 |
| three-osc-keys | 244.538 ± 2.014 | 199.302 ± 2.043 | -45.236 ± 3.070 | -18.50% | -65.888 (19) | 7.447e-23 |
| phase-mod-bell | 149.405 ± 0.354 | 131.802 ± 0.976 | -17.603 ± 0.998 | -11.78% | -78.912 (19) | 2.67e-24 |
| soft-bass | 70.651 ± 0.156 | 42.594 ± 1.536 | -28.057 ± 1.514 | -39.71% | -82.860 (19) | 1.147e-24 |
| hard-lead | 58.015 ± 0.379 | 39.434 ± 0.177 | -18.581 ± 0.436 | -32.03% | -190.738 (19) | 2.019e-31 |
| idle-pad | 2.236 ± 0.042 | 0.975 ± 0.027 | -1.261 ± 0.055 | -56.40% | -102.832 (19) | 2.206e-26 |
| auto-cutoff | 278.248 ± 1.416 | 279.289 ± 4.106 | 1.041 ± 4.002 | +0.37% | 1.163 (19) | 1 |
| auto-resonance | 302.505 ± 3.677 | 301.254 ± 0.846 | -1.251 ± 3.715 | -0.41% | -1.506 (19) | 0.8203 |
| auto-drive | 520.181 ± 2.791 | 520.379 ± 4.812 | 0.198 ± 5.795 | +0.04% | 0.153 (19) | 1 |
| auto-mix | 519.858 ± 3.530 | 518.477 ± 0.624 | -1.381 ± 3.762 | -0.27% | -1.641 (19) | 0.8203 |
| auto-pan | 305.336 ± 0.761 | 306.606 ± 4.577 | 1.270 ± 5.037 | +0.42% | 1.128 (19) | 1 |
| auto-volume | 293.095 ± 0.977 | 293.615 ± 2.670 | 0.519 ± 2.877 | +0.18% | 0.807 (19) | 1 |
| auto-width | 299.210 ± 1.064 | 301.134 ± 4.660 | 1.924 ± 4.748 | +0.64% | 1.812 (19) | 0.6862 |
| auto-phase-mod | 175.839 ± 2.536 | 174.930 ± 0.396 | -0.909 ± 2.537 | -0.52% | -1.602 (19) | 0.8203 |

[[logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-barrier.png|alt=通常呼出し境界を保ったprepared生成]]

全固定音色を11.8〜39.7%短縮し、オートメーションで有意な悪化を検出しなかった。この構成を採用候補とする。最終コミットは`28c681c`。107テストとClippyに成功し、系列と1サンプル経路を同じ乱数初期状態で比較する回帰テストを1つにまとめた。全Phase・Mono/Noise/Mod・両AHDSR・同時刻Note On/Off両順序・停止/再発音・Clipper切替・0/1/2/7/31/32/33/127分割を含む。

[20ブロック全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-barrier.json) / [実測ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-barrier.patch) / [回帰テストを含む最終差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-barrier-final.patch) / [9境界条件の音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-barrier-stress/audio.json)
