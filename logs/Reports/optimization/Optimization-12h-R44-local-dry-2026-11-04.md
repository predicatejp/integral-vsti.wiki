# R44-local-dry: Dryの前回値を系列ループのローカル変数へ保持する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

Synthesizerの系列生成では、1サンプル遅延用のDryを毎フレームStateへ読み書きしていた。系列入口で取り出し、最後に一度戻す。計算式と更新順は同じ。基点8123d26。

## 判断

採用を保留する。未発音は28.65%有意短縮したが、18発音ケースは差を検出しなかった。Sineは平均2.56%短縮したものの、10ブロックの対応差はばらつきがありHolm補正後に有意ではない。9可変長条件の出力は完全一致した。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## DSP系列生成

19ケース、10ブロック、音声バッファ256サンプル、seed=120457。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R44-local-dry/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 14.645 ± 0.108 | 14.270 ± 0.362 | -0.375 ± 0.354 | -0.628 … -0.121 | -3.344 (9) | 0.008602 | 0.1548 | True |
| saw-bass | 10 | 35.696 ± 0.487 | 35.521 ± 0.565 | -0.175 ± 0.550 | -0.569 … 0.218 | -1.007 (9) | 0.3404 | 1 | True |
| triangle-pluck | 10 | 56.364 ± 0.477 | 56.358 ± 0.788 | -0.005 ± 0.508 | -0.369 … 0.358 | -0.03419 (9) | 0.9735 | 1 | True |
| square-lead | 10 | 34.071 ± 0.373 | 33.811 ± 0.376 | -0.260 ± 0.252 | -0.440 … -0.079 | -3.253 (9) | 0.009949 | 0.1691 | True |
| saw-chords | 10 | 189.236 ± 1.690 | 189.972 ± 2.423 | 0.736 ± 2.514 | -1.063 … 2.534 | 0.9253 (9) | 0.3789 | 1 | True |
| slow-pad | 10 | 283.843 ± 2.760 | 283.788 ± 2.313 | -0.055 ± 2.853 | -2.096 … 1.986 | -0.06106 (9) | 0.9526 | 1 | True |
| three-osc-keys | 10 | 186.773 ± 1.940 | 186.585 ± 1.900 | -0.189 ± 1.565 | -1.308 … 0.931 | -0.3812 (9) | 0.7119 | 1 | True |
| phase-mod-bell | 10 | 106.829 ± 0.772 | 106.688 ± 0.894 | -0.141 ± 0.627 | -0.589 … 0.307 | -0.7119 (9) | 0.4945 | 1 | True |
| soft-bass | 10 | 45.265 ± 0.617 | 45.372 ± 0.844 | 0.107 ± 0.830 | -0.487 … 0.700 | 0.4067 (9) | 0.6937 | 1 | True |
| hard-lead | 10 | 39.477 ± 0.415 | 39.660 ± 0.752 | 0.183 ± 0.378 | -0.088 … 0.453 | 1.528 (9) | 0.1608 | 1 | True |
| idle-pad | 10 | 0.966 ± 0.008 | 0.689 ± 0.039 | -0.277 ± 0.037 | -0.303 … -0.250 | -23.7 (9) | 2.026e-09 | 3.849e-08 | True |
| auto-cutoff | 10 | 245.941 ± 5.413 | 244.220 ± 1.751 | -1.721 ± 5.711 | -5.807 … 2.364 | -0.953 (9) | 0.3655 | 1 | True |
| auto-resonance | 10 | 270.369 ± 19.064 | 264.485 ± 2.465 | -5.883 ± 20.119 | -20.276 … 8.509 | -0.9248 (9) | 0.3792 | 1 | True |
| auto-drive | 10 | 487.020 ± 3.589 | 487.061 ± 3.639 | 0.042 ± 1.691 | -1.168 … 1.252 | 0.07783 (9) | 0.9397 | 1 | True |
| auto-mix | 10 | 486.020 ± 4.211 | 485.156 ± 3.314 | -0.864 ± 4.443 | -4.042 … 2.314 | -0.6149 (9) | 0.5539 | 1 | True |
| auto-pan | 10 | 274.582 ± 2.230 | 274.018 ± 1.911 | -0.564 ± 1.539 | -1.664 … 0.537 | -1.159 (9) | 0.2763 | 1 | True |
| auto-volume | 10 | 261.033 ± 2.116 | 260.452 ± 2.092 | -0.581 ± 1.128 | -1.388 … 0.226 | -1.629 (9) | 0.1377 | 1 | True |
| auto-width | 10 | 269.673 ± 6.931 | 267.379 ± 2.255 | -2.293 ± 7.174 | -7.425 … 2.838 | -1.011 (9) | 0.3385 | 1 | True |
| auto-phase-mod | 10 | 156.668 ± 1.540 | 157.684 ± 1.276 | 1.016 ± 1.502 | -0.059 … 2.090 | 2.138 (9) | 0.06118 | 0.9788 | True |

## 波形比較 batch

9条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R44-local-dry/batch/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R44-local-dry/after.patch)
- [batch/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R44-local-dry/batch/audio.json)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R44-local-dry/before.patch)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R44-local-dry/paired.json)
