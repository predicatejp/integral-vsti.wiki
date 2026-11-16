# Soft ADAA2の条件付き交換をビットマスクへ置換

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

Softの3点ソートを安全なRustのu64マスクとXOR交換へ置き換えると、Linuxの系列処理の条件分岐は14から7へ減った。しかし標準のSoft 3条件は9.65〜12.36%、追加のSoft 8条件は4.74〜12.32%有意に遅くなった。命令数と整数レジスター間の演算が増え、分岐の削減が高速化につながらなかったため不採用とする。

[[logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/performance.png|alt=処理時間]]

## 手法と命令列

比較元は`8c9754d`。各比較の`a > b`から`mask = 0u64.wrapping_sub(u64::from(a > b))`を作り、`(a.to_bits() ^ b.to_bits()) & mask`を両側へXORする。入力とF2へ同じマスクを使い、元と同じ3比較のソート順を保つ。

最初にHardにも適用したところ、Linux系列の分岐は15→19、命令数は247→311へ増えた。測定対象ではconst SOFTのときだけマスク交換し、Hardは元の条件付き交換を維持した。追加State・unsafe・ISA切替はない。

| 対象 | 経路 | 命令数 | 条件分岐 | 条件付きmove |
|---|---|---:|---:|---:|
| Linux | hard-sample | 228 → 228 | 17 → 17 | 0 → 0 |
| Linux | soft-sample | 235 → 282 | 17 → 9 | 0 → 12 |
| Linux | hard-samples | 247 → 247 | 15 → 15 | 1 → 1 |
| Linux | soft-samples | 279 → 311 | 14 → 7 | 1 → 13 |
| Windows | hard-sample | 238 → 238 | 17 → 17 | 0 → 0 |
| Windows | soft-sample | 244 → 284 | 17 → 9 | 0 → 12 |
| Windows | hard-samples | 277 → 277 | 15 → 15 | 1 → 1 |
| Windows | soft-samples | 276 → 307 | 15 → 7 | 1 → 13 |

Linuxは標準ベンチ実行ファイル、WindowsはMSVCターゲットへコンパイルした4入口のprobeを逆アセンブルした。Softは両環境とも条件分岐が減り、条件付き整数moveが増えた。表は静的命令数であり、実行回数や所要時間の比率ではない。

## 精度と履歴

- 通常の浮動小数点モードで、NaNのpayload、正負ゼロ、subnormal、無限大を含む1,003,375組を比較し、3入力と対応F2の全ビットが一致した。
- 実DSPと同じFTZ/DAZモードで、9,598,425ステレオフレームと300,000回の履歴比較が全ビット一致した。Gain・振幅・モノ／ステレオ・reset・系列長0〜64を変更した。
- 標準57条件と負荷12条件のf64/f32音声も全ビット一致した。111テストとClippyが成功した。

独立したソートだけをFTZ/DAZの下でインライン展開した別probeでは、LLVMが一部の交換をminsdへ変換し、生の最小subnormal入力を0へ変える例があった。実DSPはGain乗算後の履歴を用い、測定版の交換は整数XOR/cmovへ展開されており、前項の音声・履歴比較では差を検出しなかった。この試験条件の違いも記録する。

## 性能条件

48kHz・256フレーム・4秒分生成、各実行10ms以上burn-in、ブロック間5秒、CPU0固定。標準23条件はseed120570、追加15条件はseed120571で、各10ブロック内の変更前後・ケース順を無作為化した。対応のある両側t検定と各比較群のHolm補正を使用した。追加条件のNoise初期seedは両側で同じ値へ固定した。

前後は平均±標準偏差、単位はステレオフレーム当たりns。全ケース10ブロック、自由度9。差の標準偏差・95%信頼区間と全生データはJSONへ保存した。

### 標準23条件

| ケース | 変更前 ns | 変更後 ns | 差 ns | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 13.309 ± 0.552 | 13.018 ± 0.119 | -0.291 | -2.19% | -1.525 | 1 |
| saw-bass | 35.634 ± 0.560 | 35.445 ± 0.460 | -0.189 | -0.53% | -1.767 | 1 |
| triangle-pluck | 56.058 ± 0.293 | 56.011 ± 0.211 | -0.047 | -0.08% | -0.615 | 1 |
| square-lead | 33.886 ± 0.343 | 33.983 ± 0.454 | +0.097 | +0.29% | 0.656 | 1 |
| saw-chords | 188.518 ± 0.772 | 188.421 ± 0.469 | -0.097 | -0.05% | -0.360 | 1 |
| slow-pad | 282.510 ± 1.106 | 282.563 ± 2.124 | +0.052 | +0.02% | 0.064 | 1 |
| three-osc-keys | 185.912 ± 1.268 | 186.081 ± 0.936 | +0.168 | +0.09% | 0.326 | 1 |
| phase-mod-bell | 83.148 ± 0.632 | 83.387 ± 0.677 | +0.239 | +0.29% | 0.895 | 1 |
| soft-bass | 43.028 ± 0.217 | 47.178 ± 3.252 | +4.151 | +9.65% | 4.286 | 0.0427 |
| hard-lead | 36.128 ± 0.420 | 36.003 ± 0.311 | -0.124 | -0.34% | -2.149 | 1 |
| idle-pad | 0.968 ± 0.011 | 0.977 ± 0.016 | +0.009 | +0.91% | 1.267 | 1 |
| auto-cutoff | 220.867 ± 0.409 | 221.019 ± 0.769 | +0.152 | +0.07% | 0.528 | 1 |
| auto-resonance | 238.832 ± 0.836 | 238.961 ± 1.249 | +0.129 | +0.05% | 0.267 | 1 |
| auto-drive | 460.276 ± 0.701 | 514.898 ± 2.083 | +54.622 | +11.87% | 84.593 | 5.25e-13 |
| auto-mix | 458.899 ± 0.339 | 515.638 ± 2.550 | +56.739 | +12.36% | 74.154 | 1.64e-12 |
| auto-pan | 249.637 ± 0.972 | 249.784 ± 0.795 | +0.146 | +0.06% | 0.559 | 1 |
| auto-volume | 235.730 ± 1.208 | 235.364 ± 0.704 | -0.366 | -0.16% | -0.827 | 1 |
| auto-width | 241.484 ± 0.620 | 241.348 ± 0.938 | -0.136 | -0.06% | -0.410 | 1 |
| auto-phase-mod | 150.752 ± 1.383 | 151.386 ± 1.245 | +0.634 | +0.42% | 1.171 | 1 |
| extra-auto-detune | 493.545 ± 4.262 | 494.305 ± 4.021 | +0.759 | +0.15% | 0.418 | 1 |
| extra-auto-amp-sustain | 361.636 ± 2.729 | 361.387 ± 3.459 | -0.249 | -0.07% | -0.317 | 1 |
| extra-auto-osc-volume | 264.687 ± 1.560 | 263.829 ± 0.704 | -0.858 | -0.32% | -2.119 | 1 |
| extra-auto-osc-tune | 292.862 ± 0.623 | 295.228 ± 4.624 | +2.366 | +0.81% | 1.695 | 1 |

### 追加15条件

| ケース | 変更前 ns | 変更後 ns | 差 ns | 時間変化 | t | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| hard-lead | 35.842 ± 0.145 | 35.893 ± 0.239 | +0.050 | +0.14% | 0.523 | 1 |
| hard-noise0 | 66.614 ± 1.112 | 66.895 ± 0.812 | +0.281 | +0.42% | 0.678 | 1 |
| hard-noise9 | 70.155 ± 1.147 | 69.547 ± 0.317 | -0.608 | -0.87% | -1.466 | 0.965 |
| soft-noise0 | 94.562 ± 0.717 | 99.046 ± 0.463 | +4.484 | +4.74% | 16.710 | 3.96e-07 |
| soft-noise9 | 94.352 ± 0.511 | 99.333 ± 0.776 | +4.982 | +5.28% | 22.499 | 3.21e-08 |
| soft-stereo-normal | 193.880 ± 0.490 | 217.764 ± 0.394 | +23.884 | +12.32% | 155.615 | 1.43e-15 |
| soft-stereo-drive | 191.476 ± 0.930 | 210.118 ± 1.413 | +18.642 | +9.74% | 30.716 | 2.21e-09 |
| soft-drive-8voices | 384.036 ± 1.091 | 419.668 ± 1.112 | +35.631 | +9.28% | 121.221 | 1.26e-14 |
| soft-drive-32voices | 1509.912 ± 2.698 | 1666.185 ± 4.259 | +156.273 | +10.35% | 87.717 | 2.14e-13 |
| hard-stereo-normal | 153.600 ± 1.238 | 153.635 ± 0.671 | +0.034 | +0.02% | 0.086 | 1 |
| hard-stereo-drive | 155.081 ± 0.476 | 154.919 ± 0.375 | -0.162 | -0.10% | -2.386 | 0.286 |
| hard-drive-8voices | 313.226 ± 1.801 | 312.406 ± 0.918 | -0.819 | -0.26% | -1.528 | 0.965 |
| hard-drive-32voices | 1229.344 ± 3.342 | 1228.163 ± 1.184 | -1.180 | -0.10% | -1.069 | 1 |
| soft-width | 324.781 ± 0.703 | 344.864 ± 0.669 | +20.083 | +6.18% | 62.980 | 3.88e-12 |
| soft-pan | 335.462 ± 1.153 | 360.761 ± 17.809 | +25.299 | +7.54% | 4.387 | 0.014 |

## 再現資料

[候補パッチ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/candidate.patch)、[Hardにも適用した初期パッチ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/all-mask.patch)、[初期命令列集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/all-mask-assembly.json)、[Linux命令列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/linux-assembly.json)、[Windows命令列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/windows-assembly.json)、[標準測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/standard-paired.json)、[追加測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/holdout-paired.json)、[単体精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/accuracy.json)、[標準音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/standard-audio.json)、[負荷音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/stress-audio.json)を保存した。

[単体runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/compare_sort_mask.py)と[main](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/sort-mask-accuracy-main.rs)、[ASM再現runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/reproduce_sort_asm.py)と[probe](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D16-sort-mask/assets/sort-mask/sort-mask-probe-template.rs)をそれぞれ同じディレクトリへ置く。

```sh
python3 compare_sort_mask.py --before /path/to/before --after /path/to/after --output accuracy
python3 reproduce_sort_asm.py --before /path/to/before --after /path/to/after --output assembly
```
