# O22: 発振器の定常入力準備とVoice系列生成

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

[[assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-vs-muted.png|alt=R14からprepared V1]]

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

[[assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-inline.png|alt=inline属性の差]]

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

[[assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-distortion.png|alt=ディストーション系列化]]

Soft bassは17.96%、Hard leadは18.41%有意に短縮した。Drive連続変更は0.623%有意に遅くなった。これらは途中案同士の結果であり、採用判断には最新の統合候補`21db175`からの20ブロック比較を用いる。

## 波形と検証

V3の標準19ケース×3レート×6秒、およびKeep/Zero/Random・Noise・補助発振器再有効化・Clipper切替・1/2/7/31/32/33/127サンプル長を組み合わせた9条件は、全サンプルが完全一致した。

最新統合候補へ移した版でも、標準57条件と追加9条件がf64/float32とも完全一致した。106テストとClippyが成功し、系列と単発生成をノートオフ・停止・Clipper遷移・可変長の境界で比較する回帰テストも成功した。

[系列測定harness差分](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/block-standard.patch)・[比較元R14差分](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-before.patch)・[V1差分](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-v1.patch)・[V2差分](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-inline.patch)・[V3差分](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-distortion.patch)

[V1全統計](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-vs-muted.json)・[V2全統計](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-inline.json)・[V3全統計](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-distortion.json)・[V3標準音声](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-distortion-standard/audio.json)・[V3境界音声](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-distortion-batch-stress/audio.json)・[最新統合版への差分](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-combined-final.patch)・[最新統合版標準音声](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-combined-standard/audio.json)・[最新統合版境界音声](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-combined-batch-stress/audio.json)

## 配列の受け渡しに残ったコピー

実バイナリを逆アセンブルしたところ、32サンプルの配列を値でzipへ渡す2箇所に、512バイトのmemcpyが残っていた。参照を渡す2行の変更で、両方の呼出しが消えた。

| アセンブリ上の量 | 値渡し | 参照渡し |
|---|---:|---:|
| Synthesizer::generate_samples内のmemcpy呼出し箇所 | 2 | 0 |
| 同関数のstack確保量 | 2248バイト | 1720バイト |

境界を含む9条件の音声はf64/float32とも完全一致し、系列と単発生成の回帰テストも成功した。

[参照zipの2行差分](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-borrow-only.patch)・[参照zip版の全差分](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-borrow.patch)・[音声比較](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/O22-prepared-series/prepared-borrow-stress/audio.json)
