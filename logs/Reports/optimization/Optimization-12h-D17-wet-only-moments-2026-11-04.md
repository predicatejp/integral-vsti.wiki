# 純Wet・低Gainに限定したSoft小振幅近似

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

Mix=100%かつ線形Gain≤4のときだけ小振幅P5近似を使う2案を比較した。両案とも174音声条件が最大絶対差0.001未満を満たし、以前問題になった高Dryの63条件はf64/f32とも差0だった。しかし、どちらにも有意な速度低下が残ったため不採用とする。

通常の経路へ条件を追加した版はNoise 0dBで9.03%短縮した一方、標準のSoft条件は2.98〜6.56%、Noise 9dBは15.20%遅くなった。入口で近似の有無を特殊化した版でもNoise 0dBは7.33%短縮したが、Noise 9dBは21.67%遅くなり、適用外の複数条件にも0.30〜0.85%の有意な悪化があった。

[[logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/standard-performance.png|alt=標準条件]]

[[logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/holdout-performance.png|alt=追加条件]]

## 課題と制約

[先行のP5実験](https://github.com/predicatejp/integral-vsti/wiki/Optimization-12h-D9-soft-moments-2026-11-04)では、f64の微小なWet誤差を非常に大きいDryへ加えたとき、f32の丸め差が0.001を超えた。そこで、近似は現在のMixが厳密に1、Gainが4以下の場合に限定した。4は約12.0412dBに相当する。入力3点がすべて±0.4以内なら従来のP5対称多項式を使い、それ以外は既存SoftのF2と第2差商へ戻る。

比較元は`8c9754d`。両案とも追加Stateは左右の`integral_valid`1項目で、Distortionは64→72 B。通常版の製品コードは正味53行、特殊化版は66行の追加となった。境界テスト等を含む差分はそれぞれ2ファイル+102/-10、+117/-12である。

## 誤差予算

P5とtanhの連続関数誤差上界は1.21569048×10⁻⁶、既存Hermite補間の上界は`4*(1/64)^3/81 = 1.88380112×10⁻⁷`。ADAA2は非負で重みの和が1となる平均なので、これらの関数誤差をそのままADAA2へ適用できる。32Voice・Master +12dBへ拡大すると、実数演算を想定した誤差予算は0.0001788706となる。

純Wetの最大振幅は約127.3945で128未満。最終f32変換の丸め誤差を両出力分足しても2⁻¹⁷=0.0000076294以内となるため、合計予算は0.0001865000、目標0.001に対する余裕は約5.36倍となる。

これは連続関数の近似誤差と最終f32丸めの予算であり、途中の全f64演算を保証する機械的な証明ではない。実装の評価には、次節のサンプル・状態比較も使用した。

[[logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/error-budget.png|alt=誤差予算と実測]]

## 履歴と入口の扱い

小振幅経路でも、過去2点のGain適用済み入力は通常どおり更新する。F2だけを省略して左右別の有効フラグをfalseにする。Mix<1またはGain>4へ変わった当該サンプルで、その過去入力から元のF2を再計算してから既存の一般式を使う。過去入力へ現在のGainを掛け直さない。

Distortionの出力は発振器やフィルタへ帰還しないため、近似はDry、位相、フィルタの履歴を変えない。左右が同じ場合は有効フラグも共有し、Clipper変更・停止は既存のresetで履歴を初期化する。

通常版は可否boolを内部計算へ渡す。特殊化版は入口で`APPROX`のconst値を選び、近似を使わない系列では左右F2の復元を先頭の1回へ移した。計算式と有効フラグは共通である。

## 音声と境界

両案の結果は次の通り。各条件を44.1/48/96kHzで生成し、時間・振幅の合わせ込みは行っていない。

| 条件群 | 数 | f64最大差 | f32最大差 |
|---|---:|---:|---:|
| 標準 | 57 | 0 | 0 |
| 急速変更・最大Voice等 | 12 | 0.0000400114 | 0.0000400543 |
| 同位相32Voice・Master +12dB | 18 | 0.0001612163 | 0.0001621246 |
| 高Dry・小さい1Voice混在 | 63 | 0 | 0 |
| Mix/Gain境界・切替 | 24 | 0.0001584795 | 0.0001602173 |

境界24条件は、Mix=1と直下のf64値の毎サンプル切替、Gain=4の前後、モノ／ステレオ、Clipper変更、10.5秒間の純Wetから高Dry混合への切替を含む。高Dryでは31個の大音量Voiceと1個の小音量Voiceを組み合わせた。

追加の単体試験では200万ステレオサンプルを処理した。近似の非適用時3,809,410チャンネルサンプルは変更前とビット単位で一致。7,544回の履歴復元でもF2が一致し、過去入力は全サンプル一致した。近似適用時のraw Wet最大差は1.22928621×10⁻⁶だった。両案とも112テスト、Clippy、fmtが成功した。元の高精度テストは近似の非適用条件で維持し、適用側には誤差上界と境界復元のテストを追加した。

## 性能と採否

48kHz・256フレーム・4秒分生成、各実行10ms以上burn-in、ブロック間5秒、CPU0固定。各ブロックで前後とケース順を無作為化し、10ブロックの対応t検定と各比較群のHolm補正を使った。通常版のseedは120572/120573、特殊化版は120574/120575。追加15条件のNoiseは初期seedを両側で固定した。各候補は同じ比較元との独立比較であり、候補間の直接検定ではない。

| 版 | 条件群 | 有意短縮 | 有意悪化 | 差未検出 |
|---|---|---:|---:|---:|
| runtime | 標準23 | 0 | 4 | 19 |
| runtime | 追加15 | 4 | 3 | 8 |
| specialized | 標準23 | 0 | 1 | 22 |
| specialized | 追加15 | 2 | 5 | 8 |

特殊化により適用外Softの費用は減ったが、State増加や配置の影響を受ける一般条件にも悪化が残った。特殊化版の近似適用側では、一般経路の`restore_integral`がインライン化されず、有効フラグがtrueでもcallが発生していた。呼出し側へ有効フラグの条件を戻せば、この不要callを除けるが、部分改善に対して追加Stateと広い副作用が大きいため、この案も実装せず記録する。

両版を不採用とし、音声の精度条件を満たしたことと、Noise等での部分的な速度改善は実験結果として残す。

## 全測定値

前後は平均±標準偏差、単位はステレオフレーム当たりns。各ケース10ブロック、自由度9。差の標準偏差・95%信頼区間・生データは各JSONへ保存した。

### runtime: 標準23条件

| ケース | 前 ns | 後 ns | 対応差 ns | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.354 ± 0.310 | 13.288 ± 0.159 | -0.066 | -0.49% | -0.547 | 1 |
| saw-bass | 36.259 ± 0.422 | 36.354 ± 0.444 | +0.095 | +0.26% | 0.400 | 1 |
| triangle-pluck | 57.482 ± 0.562 | 57.597 ± 0.649 | +0.115 | +0.20% | 0.663 | 1 |
| square-lead | 34.784 ± 0.438 | 34.649 ± 0.384 | -0.136 | -0.39% | -1.144 | 1 |
| saw-chords | 191.938 ± 0.440 | 191.860 ± 0.496 | -0.078 | -0.04% | -0.432 | 1 |
| slow-pad | 287.705 ± 2.189 | 286.952 ± 0.961 | -0.753 | -0.26% | -1.535 | 1 |
| three-osc-keys | 188.723 ± 0.551 | 188.557 ± 0.469 | -0.166 | -0.09% | -1.093 | 1 |
| phase-mod-bell | 84.432 ± 0.375 | 84.953 ± 0.438 | +0.522 | +0.62% | 2.766 | 0.416 |
| soft-bass | 44.160 ± 0.380 | 47.057 ± 0.561 | +2.897 | +6.56% | 13.925 | 4.51e-06 |
| hard-lead | 36.857 ± 0.425 | 37.045 ± 0.340 | +0.187 | +0.51% | 1.174 | 1 |
| idle-pad | 0.991 ± 0.016 | 0.981 ± 0.006 | -0.010 | -0.99% | -1.640 | 1 |
| auto-cutoff | 224.546 ± 0.474 | 224.512 ± 0.486 | -0.034 | -0.02% | -0.161 | 1 |
| auto-resonance | 242.963 ± 0.478 | 242.692 ± 0.650 | -0.270 | -0.11% | -1.265 | 1 |
| auto-drive | 468.382 ± 1.711 | 482.336 ± 0.690 | +13.954 | +2.98% | 27.581 | 1.16e-08 |
| auto-mix | 466.931 ± 0.801 | 481.331 ± 0.345 | +14.400 | +3.08% | 47.877 | 8.72e-11 |
| auto-pan | 254.058 ± 0.698 | 253.846 ± 0.781 | -0.212 | -0.08% | -0.678 | 1 |
| auto-volume | 239.509 ± 0.515 | 240.771 ± 2.871 | +1.262 | +0.53% | 1.422 | 1 |
| auto-width | 245.813 ± 1.022 | 245.346 ± 0.360 | -0.467 | -0.19% | -1.142 | 1 |
| auto-phase-mod | 153.037 ± 0.459 | 153.539 ± 0.456 | +0.502 | +0.33% | 4.306 | 0.0395 |
| extra-auto-detune | 500.897 ± 4.225 | 503.825 ± 4.824 | +2.929 | +0.58% | 1.605 | 1 |
| extra-auto-amp-sustain | 368.640 ± 5.999 | 365.311 ± 2.613 | -3.329 | -0.90% | -2.224 | 0.957 |
| extra-auto-osc-volume | 268.273 ± 0.425 | 268.247 ± 0.493 | -0.026 | -0.01% | -0.167 | 1 |
| extra-auto-osc-tune | 298.536 ± 2.999 | 297.468 ± 0.823 | -1.068 | -0.36% | -1.075 | 1 |

### runtime: 追加15条件

| ケース | 前 ns | 後 ns | 対応差 ns | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| hard-lead | 36.435 ± 0.875 | 36.032 ± 0.403 | -0.403 | -1.11% | -1.500 | 1 |
| hard-noise0 | 66.667 ± 0.703 | 66.742 ± 0.946 | +0.074 | +0.11% | 0.284 | 1 |
| hard-noise9 | 70.238 ± 0.927 | 70.518 ± 1.123 | +0.280 | +0.40% | 1.004 | 1 |
| soft-noise0 | 97.156 ± 4.694 | 88.383 ± 1.125 | -8.772 | -9.03% | -6.717 | 0.000781 |
| soft-noise9 | 95.128 ± 0.785 | 109.590 ± 1.002 | +14.461 | +15.20% | 84.910 | 3.31e-13 |
| soft-stereo-normal | 194.999 ± 2.157 | 190.212 ± 1.752 | -4.787 | -2.45% | -13.775 | 2.36e-06 |
| soft-stereo-drive | 192.235 ± 1.777 | 203.363 ± 1.734 | +11.128 | +5.79% | 81.625 | 4.41e-13 |
| soft-drive-8voices | 386.297 ± 3.666 | 409.866 ± 2.939 | +23.569 | +6.10% | 26.151 | 1.01e-08 |
| soft-drive-32voices | 1515.044 ± 12.253 | 1668.384 ± 196.023 | +153.340 | +10.12% | 2.484 | 0.243 |
| hard-stereo-normal | 154.377 ± 1.667 | 154.495 ± 1.717 | +0.118 | +0.08% | 0.695 | 1 |
| hard-stereo-drive | 155.801 ± 1.627 | 156.763 ± 3.732 | +0.962 | +0.62% | 0.818 | 1 |
| hard-drive-8voices | 313.887 ± 2.721 | 313.298 ± 2.299 | -0.589 | -0.19% | -2.809 | 0.163 |
| hard-drive-32voices | 1234.950 ± 11.078 | 1235.439 ± 7.990 | +0.489 | +0.04% | 0.204 | 1 |
| soft-width | 326.789 ± 2.904 | 316.062 ± 2.653 | -10.727 | -3.28% | -51.677 | 2.48e-11 |
| soft-pan | 337.326 ± 3.061 | 322.466 ± 2.587 | -14.860 | -4.41% | -17.542 | 3.16e-07 |

### specialized: 標準23条件

| ケース | 前 ns | 後 ns | 対応差 ns | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.136 ± 0.166 | 13.199 ± 0.364 | +0.064 | +0.48% | 0.558 | 1 |
| saw-bass | 35.510 ± 0.349 | 35.600 ± 0.363 | +0.090 | +0.25% | 0.569 | 1 |
| triangle-pluck | 56.519 ± 0.947 | 56.012 ± 0.431 | -0.507 | -0.90% | -1.406 | 1 |
| square-lead | 33.994 ± 0.402 | 34.018 ± 0.410 | +0.024 | +0.07% | 0.109 | 1 |
| saw-chords | 189.064 ± 1.322 | 188.508 ± 0.805 | -0.556 | -0.29% | -2.127 | 1 |
| slow-pad | 282.436 ± 0.918 | 282.714 ± 1.407 | +0.279 | +0.10% | 0.708 | 1 |
| three-osc-keys | 186.153 ± 1.541 | 185.535 ± 1.036 | -0.618 | -0.33% | -0.914 | 1 |
| phase-mod-bell | 83.694 ± 1.207 | 82.891 ± 0.572 | -0.803 | -0.96% | -1.787 | 1 |
| soft-bass | 43.377 ± 0.654 | 43.482 ± 0.503 | +0.105 | +0.24% | 0.462 | 1 |
| hard-lead | 35.960 ± 0.105 | 36.060 ± 0.391 | +0.100 | +0.28% | 0.708 | 1 |
| idle-pad | 0.969 ± 0.013 | 0.974 ± 0.011 | +0.005 | +0.49% | 0.984 | 1 |
| auto-cutoff | 221.740 ± 2.667 | 221.796 ± 2.049 | +0.056 | +0.03% | 0.049 | 1 |
| auto-resonance | 239.437 ± 1.611 | 239.016 ± 1.402 | -0.420 | -0.18% | -0.532 | 1 |
| auto-drive | 461.126 ± 1.607 | 462.508 ± 1.116 | +1.382 | +0.30% | 2.714 | 0.501 |
| auto-mix | 459.626 ± 1.632 | 461.766 ± 3.392 | +2.140 | +0.47% | 2.458 | 0.725 |
| auto-pan | 255.939 ± 14.778 | 251.100 ± 2.601 | -4.839 | -1.89% | -1.000 | 1 |
| auto-volume | 236.766 ± 1.931 | 235.396 ± 0.518 | -1.370 | -0.58% | -2.159 | 1 |
| auto-width | 241.696 ± 1.058 | 242.723 ± 2.299 | +1.026 | +0.42% | 1.600 | 1 |
| auto-phase-mod | 150.592 ± 0.787 | 151.605 ± 1.054 | +1.013 | +0.67% | 5.374 | 0.0103 |
| extra-auto-detune | 494.284 ± 4.008 | 493.583 ± 5.527 | -0.701 | -0.14% | -0.264 | 1 |
| extra-auto-amp-sustain | 363.142 ± 2.787 | 431.600 ± 220.219 | +68.458 | +18.85% | 0.987 | 1 |
| extra-auto-osc-volume | 264.878 ± 1.941 | 265.086 ± 1.290 | +0.209 | +0.08% | 0.283 | 1 |
| extra-auto-osc-tune | 293.166 ± 0.565 | 296.212 ± 2.551 | +3.046 | +1.04% | 3.834 | 0.088 |

### specialized: 追加15条件

| ケース | 前 ns | 後 ns | 対応差 ns | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| hard-lead | 35.867 ± 0.137 | 36.014 ± 0.137 | +0.147 | +0.41% | 3.816 | 0.037 |
| hard-noise0 | 66.750 ± 0.785 | 66.641 ± 0.655 | -0.109 | -0.16% | -0.328 | 1 |
| hard-noise9 | 70.081 ± 0.722 | 70.886 ± 0.382 | +0.805 | +1.15% | 3.429 | 0.0602 |
| soft-noise0 | 94.649 ± 0.879 | 87.715 ± 0.805 | -6.934 | -7.33% | -19.014 | 1.98e-07 |
| soft-noise9 | 94.392 ± 0.882 | 114.844 ± 0.769 | +20.451 | +21.67% | 60.542 | 6.92e-12 |
| soft-stereo-normal | 194.213 ± 0.807 | 191.439 ± 3.090 | -2.774 | -1.43% | -2.702 | 0.122 |
| soft-stereo-drive | 191.513 ± 0.798 | 192.340 ± 0.622 | +0.826 | +0.43% | 3.048 | 0.083 |
| soft-drive-8voices | 384.478 ± 1.288 | 385.635 ± 1.102 | +1.158 | +0.30% | 3.947 | 0.0352 |
| soft-drive-32voices | 1508.075 ± 1.595 | 1520.858 ± 10.783 | +12.783 | +0.85% | 3.981 | 0.0352 |
| hard-stereo-normal | 153.509 ± 0.480 | 154.649 ± 1.281 | +1.140 | +0.74% | 3.223 | 0.0731 |
| hard-stereo-drive | 156.123 ± 2.779 | 156.040 ± 1.103 | -0.083 | -0.05% | -0.083 | 1 |
| hard-drive-8voices | 312.620 ± 1.044 | 314.615 ± 1.133 | +1.995 | +0.64% | 6.626 | 0.00116 |
| hard-drive-32voices | 1230.745 ± 5.889 | 1268.207 ± 95.834 | +37.462 | +3.04% | 1.216 | 0.765 |
| soft-width | 325.277 ± 1.807 | 323.555 ± 1.293 | -1.722 | -0.53% | -2.267 | 0.198 |
| soft-pan | 335.650 ± 1.229 | 330.622 ± 0.829 | -5.028 | -1.50% | -10.233 | 3.84e-05 |

## 再現資料

- 通常版: [パッチ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/runtime/candidate.patch)、[標準性能](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/runtime/standard-paired.json)、[追加性能](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/runtime/holdout-paired.json)
- 特殊化版: [パッチ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/specialized/candidate.patch)、[標準性能](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/specialized/standard-paired.json)、[追加性能](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/specialized/holdout-paired.json)、[機械語集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/specialized-assembly.json)
- 誤差: [予算JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/budget.json)、[予算の計算・描画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/wet_error_budget.py)、[性能描画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/plot-performance.py)
- 検証fixture: [単体runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/compare_wet_component.py)、[単体main](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/wet-component-main.rs)、[同位相](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/coherent-main.rs)、[高Dry](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/high-output-main.rs)、[境界](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/boundary-main.rs)、[標準23](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/standard.rs)、[追加15](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/holdout.rs)
- 特殊化版の全音声結果: [標準](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/specialized/audio.json)、[stress](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/specialized/stress.json)、[同位相](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/specialized/coherent.json)、[高Dry](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/specialized/high-output.json)、[境界](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/specialized/boundary.json)、[単体](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D17-wet-only-moments/assets/moments-wet/specialized/component.json)

```sh
python3 compare_wet_component.py --before /path/to/before --after /path/to/after --output component
```
