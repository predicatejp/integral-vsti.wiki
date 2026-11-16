# R54-thinlto: 系列化後のThin LTOを再評価する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

初期実装に対するR3では位相変調が遅くなった。現在の系列化・準備maskを含む0faf609を同じソースのままThin LTOでビルドし、コード生成単位16・最適化レベル3を保って再比較する。

## 判断

採用しない。Triangleは6.91%有意に短縮したが、Oscillator Volume連続変更は0.95%有意に悪化した。残る21ケースは差未検出、全ケースの出力fingerprintは一致した。実行ファイルは54,300,136→52,014,256バイトへ縮小したが、この全体設定を採用する一貫した利益は得られなかった。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## DSP系列生成・標準19＋追加操作4

23ケース、10ブロック、音声バッファ256サンプル、seed=120469。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R54-thinlto/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 13.150 ± 0.171 | 13.045 ± 0.179 | -0.105 ± 0.257 | -0.289 … 0.080 | -1.285 (9) | 0.2308 | 1 | True |
| saw-bass | 10 | 35.575 ± 0.523 | 35.569 ± 0.481 | -0.006 ± 0.420 | -0.306 … 0.295 | -0.04298 (9) | 0.9667 | 1 | True |
| triangle-pluck | 10 | 60.479 ± 0.871 | 56.300 ± 0.795 | -4.179 ± 0.449 | -4.500 … -3.858 | -29.43 (9) | 2.946e-10 | 6.775e-09 | True |
| square-lead | 10 | 33.878 ± 0.370 | 33.782 ± 0.205 | -0.096 ± 0.265 | -0.286 … 0.093 | -1.152 (9) | 0.2789 | 1 | True |
| saw-chords | 10 | 188.815 ± 1.423 | 188.836 ± 1.808 | 0.022 ± 1.756 | -1.235 … 1.278 | 0.03903 (9) | 0.9697 | 1 | True |
| slow-pad | 10 | 282.665 ± 1.858 | 283.667 ± 3.144 | 1.002 ± 2.582 | -0.845 … 2.849 | 1.228 (9) | 0.2507 | 1 | True |
| three-osc-keys | 10 | 185.534 ± 1.406 | 186.171 ± 1.356 | 0.638 ± 1.534 | -0.460 … 1.735 | 1.314 (9) | 0.2213 | 1 | True |
| phase-mod-bell | 10 | 83.999 ± 0.951 | 83.925 ± 0.907 | -0.074 ± 0.377 | -0.343 … 0.196 | -0.6184 (9) | 0.5516 | 1 | True |
| soft-bass | 10 | 43.481 ± 0.715 | 43.284 ± 0.589 | -0.197 ± 0.449 | -0.518 … 0.125 | -1.384 (9) | 0.1996 | 1 | True |
| hard-lead | 10 | 36.134 ± 0.560 | 36.217 ± 0.475 | 0.084 ± 0.466 | -0.249 … 0.417 | 0.5697 (9) | 0.5828 | 1 | True |
| idle-pad | 10 | 0.964 ± 0.008 | 0.964 ± 0.002 | -0.000 ± 0.009 | -0.007 … 0.006 | -0.1006 (9) | 0.9221 | 1 | True |
| auto-cutoff | 10 | 221.406 ± 1.764 | 221.822 ± 1.748 | 0.416 ± 0.981 | -0.286 … 1.117 | 1.341 (9) | 0.2127 | 1 | True |
| auto-resonance | 10 | 242.600 ± 5.072 | 239.998 ± 2.458 | -2.602 ± 5.570 | -6.586 … 1.383 | -1.477 (9) | 0.1738 | 1 | True |
| auto-drive | 10 | 460.382 ± 0.730 | 461.395 ± 2.688 | 1.013 ± 2.127 | -0.509 … 2.534 | 1.505 (9) | 0.1665 | 1 | True |
| auto-mix | 10 | 460.908 ± 3.355 | 459.060 ± 1.015 | -1.848 ± 3.066 | -4.041 … 0.345 | -1.907 (9) | 0.08893 | 1 | True |
| auto-pan | 10 | 251.842 ± 4.171 | 250.587 ± 2.356 | -1.256 ± 2.805 | -3.263 … 0.751 | -1.415 (9) | 0.1906 | 1 | True |
| auto-volume | 10 | 236.585 ± 3.137 | 235.889 ± 1.612 | -0.696 ± 1.752 | -1.949 … 0.557 | -1.256 (9) | 0.2407 | 1 | True |
| auto-width | 10 | 241.923 ± 1.496 | 243.447 ± 2.388 | 1.523 ± 2.227 | -0.070 … 3.117 | 2.163 (9) | 0.05881 | 1 | True |
| auto-phase-mod | 10 | 152.204 ± 1.117 | 152.266 ± 1.230 | 0.062 ± 0.813 | -0.519 … 0.644 | 0.2429 (9) | 0.8135 | 1 | True |
| extra-auto-detune | 10 | 511.626 ± 3.917 | 513.014 ± 5.567 | 1.388 ± 4.955 | -2.157 … 4.933 | 0.8857 (9) | 0.3988 | 1 | True |
| extra-auto-amp-sustain | 10 | 377.327 ± 3.936 | 376.462 ± 3.077 | -0.865 ± 4.457 | -4.053 … 2.324 | -0.6134 (9) | 0.5548 | 1 | True |
| extra-auto-osc-volume | 10 | 265.140 ± 1.807 | 267.662 ± 1.532 | 2.521 ± 1.012 | 1.797 … 3.245 | 7.879 (9) | 2.5e-05 | 0.0005501 | True |
| extra-auto-osc-tune | 10 | 294.602 ± 2.827 | 296.235 ± 1.923 | 1.633 ± 2.471 | -0.135 … 3.401 | 2.09 (9) | 0.06619 | 1 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R54-thinlto/after.patch)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R54-thinlto/before.patch)
- [build-script.py.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R54-thinlto/build-script.py.txt)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R54-thinlto/metadata.json)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R54-thinlto/paired.json)
- [source.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R54-thinlto/source.patch)

## 公式資料

[Cargo: codegen-units](https://doc.rust-lang.org/cargo/reference/profiles.html#codegen-units)、[rustc: LTO](https://doc.rust-lang.org/rustc/codegen-options/index.html#lto)。設定による最適化範囲の違いは公式説明を参照し、性能判断は上記の実測による。
