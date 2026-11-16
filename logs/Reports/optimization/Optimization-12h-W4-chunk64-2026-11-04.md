# W4-chunk64: 64サンプル区間をWindows実DLLで確認する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

ff680ffの32サンプル区間と、0365d80の64サンプル区間をWindows x86_64 MSVCのDLLで比較する。実際のVST3 IAudioProcessor::processをWine 11から呼び、SAMPLE64の書込み・変更キュー・ピーク集計を含む。Linuxでの23条件10/20ブロック結果と、16/32/64の精度・stack比較はE1/E2へ記録した。

## 判断

採用しない。10ブロックではPad−0.49%が有意短縮したが、Drive+1.24%、Mix+0.95%が有意悪化した。並行ビルドをすべて終了して行った独立20ブロックでは、有意改善0、Sine+3.38%、Mix+1.05%が有意悪化、17条件は差未検出だった。全ケースの出力fingerprintは一致。外れ値も全数を保持した。系列を使わないオートメーションも共通関数の入口を通り、そのstack確保は808→1320bytesになる。stack・spill・コード配置による影響は考えられるが、この測定だけで原因を確定しない。最終版は32サンプルを維持する。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 探索19条件・10ブロック

19ケース、10ブロック、音声バッファ256サンプル、seed=120479。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/W4-chunk64/performance/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 16.535 ± 5.999 | 15.219 ± 0.403 | -1.316 ± 6.080 | -5.665 … 3.034 | -0.6844 (9) | 0.511 | 1 | True |
| saw-bass | 10 | 67.091 ± 6.145 | 65.181 ± 0.520 | -1.910 ± 6.051 | -6.238 … 2.419 | -0.9981 (9) | 0.3443 | 1 | True |
| triangle-pluck | 10 | 66.911 ± 28.067 | 64.123 ± 21.498 | -2.788 ± 36.902 | -29.187 … 23.610 | -0.239 (9) | 0.8165 | 1 | True |
| square-lead | 10 | 34.948 ± 1.417 | 39.704 ± 15.625 | 4.757 ± 15.648 | -6.437 … 15.951 | 0.9613 (9) | 0.3615 | 1 | True |
| saw-chords | 10 | 187.917 ± 1.054 | 186.292 ± 1.722 | -1.624 ± 1.926 | -3.002 … -0.247 | -2.667 (9) | 0.02575 | 0.4121 | True |
| slow-pad | 10 | 321.711 ± 0.500 | 320.131 ± 0.629 | -1.579 ± 0.830 | -2.173 … -0.986 | -6.016 (9) | 0.0001985 | 0.003573 | True |
| three-osc-keys | 10 | 185.185 ± 2.369 | 185.419 ± 2.725 | 0.234 ± 3.725 | -2.430 … 2.899 | 0.1989 (9) | 0.8467 | 1 | True |
| phase-mod-bell | 10 | 96.443 ± 0.668 | 95.721 ± 0.647 | -0.722 ± 1.047 | -1.471 … 0.027 | -2.18 (9) | 0.05721 | 0.8582 | True |
| soft-bass | 10 | 73.572 ± 0.506 | 73.500 ± 0.607 | -0.072 ± 0.855 | -0.683 … 0.540 | -0.265 (9) | 0.797 | 1 | True |
| hard-lead | 10 | 37.291 ± 0.543 | 37.226 ± 0.758 | -0.065 ± 1.031 | -0.803 … 0.672 | -0.2007 (9) | 0.8454 | 1 | True |
| idle-pad | 10 | 2.249 ± 0.121 | 2.188 ± 0.168 | -0.062 ± 0.205 | -0.208 … 0.085 | -0.9507 (9) | 0.3666 | 1 | True |
| auto-cutoff | 10 | 228.246 ± 3.255 | 228.658 ± 0.688 | 0.412 ± 3.535 | -2.117 … 2.941 | 0.3683 (9) | 0.7211 | 1 | True |
| auto-resonance | 10 | 247.730 ± 1.593 | 249.122 ± 1.637 | 1.392 ± 2.307 | -0.259 … 3.042 | 1.908 (9) | 0.08879 | 1 | True |
| auto-drive | 10 | 486.866 ± 0.807 | 492.877 ± 1.377 | 6.011 ± 1.696 | 4.798 … 7.224 | 11.21 (9) | 1.373e-06 | 2.609e-05 | True |
| auto-mix | 10 | 488.513 ± 2.960 | 493.151 ± 2.607 | 4.638 ± 3.219 | 2.336 … 6.941 | 4.556 (9) | 0.001373 | 0.02335 | True |
| auto-pan | 10 | 255.528 ± 0.649 | 255.984 ± 0.921 | 0.455 ± 1.110 | -0.338 … 1.249 | 1.298 (9) | 0.2266 | 1 | True |
| auto-volume | 10 | 261.106 ± 28.368 | 248.671 ± 0.891 | -12.435 ± 28.615 | -32.905 … 8.036 | -1.374 (9) | 0.2026 | 1 | True |
| auto-width | 10 | 252.374 ± 3.163 | 251.899 ± 1.237 | -0.474 ± 3.807 | -3.198 … 2.249 | -0.394 (9) | 0.7028 | 1 | True |
| auto-phase-mod | 10 | 185.791 ± 26.706 | 177.330 ± 0.424 | -8.461 ± 26.593 | -27.484 … 10.562 | -1.006 (9) | 0.3406 | 1 | True |

## 並行ビルド終了後の確認19条件・20ブロック

19ケース、20ブロック、音声バッファ256サンプル、seed=120480。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/W4-chunk64/confirmation/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 14.509 ± 0.358 | 14.999 ± 0.275 | 0.490 ± 0.485 | 0.263 … 0.717 | 4.519 (19) | 0.0002349 | 0.004229 | True |
| saw-bass | 20 | 67.947 ± 14.240 | 64.584 ± 0.621 | -3.363 ± 14.320 | -10.065 … 3.339 | -1.05 (19) | 0.3068 | 1 | True |
| triangle-pluck | 20 | 61.113 ± 14.877 | 60.049 ± 13.220 | -1.064 ± 20.504 | -10.660 … 8.533 | -0.232 (19) | 0.819 | 1 | True |
| square-lead | 20 | 36.396 ± 9.547 | 34.990 ± 3.926 | -1.406 ± 10.622 | -6.377 … 3.565 | -0.5919 (19) | 0.5609 | 1 | True |
| saw-chords | 20 | 186.785 ± 1.186 | 190.259 ± 24.646 | 3.474 ± 24.533 | -8.007 … 14.956 | 0.6334 (19) | 0.5341 | 1 | True |
| slow-pad | 20 | 320.146 ± 0.724 | 327.429 ± 26.766 | 7.283 ± 26.948 | -5.329 … 19.895 | 1.209 (19) | 0.2416 | 1 | True |
| three-osc-keys | 20 | 184.096 ± 0.722 | 194.014 ± 44.809 | 9.918 ± 44.935 | -11.112 … 30.949 | 0.9871 (19) | 0.336 | 1 | True |
| phase-mod-bell | 20 | 106.913 ± 33.089 | 95.838 ± 2.232 | -11.075 ± 32.528 | -26.298 … 4.149 | -1.523 (19) | 0.1443 | 1 | True |
| soft-bass | 20 | 73.002 ± 0.426 | 72.861 ± 0.462 | -0.142 ± 0.543 | -0.396 … 0.113 | -1.166 (19) | 0.2582 | 1 | True |
| hard-lead | 20 | 38.828 ± 9.547 | 36.654 ± 0.617 | -2.174 ± 9.690 | -6.709 … 2.362 | -1.003 (19) | 0.3284 | 1 | True |
| idle-pad | 20 | 2.105 ± 0.043 | 2.358 ± 1.250 | 0.254 ± 1.232 | -0.323 … 0.830 | 0.9206 (19) | 0.3688 | 1 | True |
| auto-cutoff | 20 | 226.702 ± 1.197 | 231.503 ± 19.133 | 4.801 ± 19.401 | -4.279 … 13.881 | 1.107 (19) | 0.2822 | 1 | True |
| auto-resonance | 20 | 246.341 ± 1.194 | 247.113 ± 0.422 | 0.772 ± 1.300 | 0.164 … 1.380 | 2.656 (19) | 0.01561 | 0.2653 | True |
| auto-drive | 20 | 485.708 ± 0.894 | 495.512 ± 18.852 | 9.804 ± 18.843 | 0.986 … 18.623 | 2.327 (19) | 0.03118 | 0.4989 | True |
| auto-mix | 20 | 485.992 ± 2.843 | 491.073 ± 0.625 | 5.081 ± 3.128 | 3.617 … 6.545 | 7.264 (19) | 6.819e-07 | 1.296e-05 | True |
| auto-pan | 20 | 260.405 ± 24.202 | 255.942 ± 2.232 | -4.463 ± 24.580 | -15.966 … 7.041 | -0.812 (19) | 0.4269 | 1 | True |
| auto-volume | 20 | 248.164 ± 4.160 | 256.545 ± 26.125 | 8.382 ± 26.477 | -4.010 … 20.773 | 1.416 (19) | 0.173 | 1 | True |
| auto-width | 20 | 250.514 ± 1.219 | 256.544 ± 20.995 | 6.030 ± 20.997 | -3.797 … 15.857 | 1.284 (19) | 0.2145 | 1 | True |
| auto-phase-mod | 20 | 176.465 ± 1.961 | 178.577 ± 9.135 | 2.112 ± 9.500 | -2.334 … 6.558 | 0.9941 (19) | 0.3327 | 1 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W4-chunk64/after.patch)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W4-chunk64/before.patch)
- [chunk32-windows-assembly.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W4-chunk64/chunk32-windows-assembly.json)
- [chunk32-windows-assembly.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W4-chunk64/chunk32-windows-assembly.txt)
- [chunk64-windows-assembly.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W4-chunk64/chunk64-windows-assembly.json)
- [chunk64-windows-assembly.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W4-chunk64/chunk64-windows-assembly.txt)
- [confirmation.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W4-chunk64/confirmation.json)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W4-chunk64/metadata.json)
- [performance.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W4-chunk64/performance.json)
