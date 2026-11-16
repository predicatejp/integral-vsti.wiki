# R37-constant-automation: パラメーターが一定の区間を検出する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

各変更点の適用後、次に値が変わる時刻を全有効キューから求め、区間内は値の適用を省く。連続補間は次サンプル、離散値・同値保持は次の変更点、終了済みはブロック末尾を返す。基点319470f。

## 判断

そのままでは採用しない。Cutoff連続変更は5.04%短縮したが、Sine +2.69%、Soft +0.77%、Mod連続変更 +0.99%の有意悪化が出た。各サンプルで終了時刻を再計算する費用を、変更点の更新時へ移す方法を次に検討する。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 実際のVST3 SAMPLE64

19ケース、10ブロック、音声バッファ256サンプル、seed=120448。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R37-constant-automation/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 22.118 ± 0.126 | 22.714 ± 0.124 | 0.596 ± 0.104 | 0.521 … 0.670 | 18.09 (9) | 2.2e-08 | 4.18e-07 | True |
| saw-bass | 10 | 44.464 ± 0.143 | 44.460 ± 0.064 | -0.003 ± 0.124 | -0.092 … 0.086 | -0.08337 (9) | 0.9354 | 1 | True |
| triangle-pluck | 10 | 64.566 ± 2.275 | 64.253 ± 0.237 | -0.314 ± 2.310 | -1.966 … 1.339 | -0.4295 (9) | 0.6776 | 1 | True |
| square-lead | 10 | 45.822 ± 0.094 | 45.792 ± 0.088 | -0.030 ± 0.131 | -0.124 … 0.064 | -0.7313 (9) | 0.4832 | 1 | True |
| saw-chords | 10 | 234.518 ± 3.538 | 234.744 ± 0.443 | 0.226 ± 3.404 | -2.209 … 2.662 | 0.2102 (9) | 0.8382 | 1 | True |
| slow-pad | 10 | 342.720 ± 41.403 | 330.039 ± 0.211 | -12.680 ± 41.572 | -42.419 … 17.058 | -0.9646 (9) | 0.36 | 1 | True |
| three-osc-keys | 10 | 208.666 ± 0.305 | 210.004 ± 1.355 | 1.338 ± 1.289 | 0.416 … 2.261 | 3.283 (9) | 0.009485 | 0.1328 | True |
| phase-mod-bell | 10 | 135.173 ± 0.453 | 135.608 ± 0.333 | 0.435 ± 0.624 | -0.011 … 0.881 | 2.204 (9) | 0.05497 | 0.6047 | True |
| soft-bass | 10 | 72.838 ± 0.085 | 73.402 ± 0.143 | 0.564 ± 0.163 | 0.448 … 0.680 | 10.97 (9) | 1.644e-06 | 2.794e-05 | True |
| hard-lead | 10 | 61.015 ± 0.270 | 61.164 ± 0.079 | 0.149 ± 0.289 | -0.058 … 0.356 | 1.628 (9) | 0.1379 | 1 | True |
| idle-pad | 10 | 4.169 ± 0.016 | 4.227 ± 0.074 | 0.058 ± 0.075 | 0.005 … 0.112 | 2.473 (9) | 0.03538 | 0.4246 | True |
| auto-cutoff | 10 | 248.812 ± 1.424 | 236.272 ± 2.593 | -12.540 ± 3.310 | -14.908 … -10.172 | -11.98 (9) | 7.81e-07 | 1.406e-05 | True |
| auto-resonance | 10 | 269.679 ± 2.552 | 271.240 ± 0.383 | 1.561 ± 2.612 | -0.307 … 3.430 | 1.89 (9) | 0.09133 | 0.822 | True |
| auto-drive | 10 | 499.607 ± 1.349 | 501.476 ± 0.754 | 1.868 ± 1.751 | 0.616 … 3.121 | 3.375 (9) | 0.008196 | 0.1229 | True |
| auto-mix | 10 | 498.328 ± 1.025 | 499.748 ± 1.446 | 1.420 ± 1.776 | 0.149 … 2.690 | 2.528 (9) | 0.03233 | 0.4203 | True |
| auto-pan | 10 | 282.124 ± 1.621 | 285.135 ± 3.883 | 3.011 ± 4.468 | -0.185 … 6.207 | 2.131 (9) | 0.06189 | 0.6189 | True |
| auto-volume | 10 | 265.328 ± 4.030 | 265.609 ± 1.086 | 0.281 ± 4.379 | -2.851 … 3.414 | 0.2031 (9) | 0.8436 | 1 | True |
| auto-width | 10 | 285.052 ± 24.262 | 281.654 ± 2.013 | -3.399 ± 24.310 | -20.789 … 13.991 | -0.4421 (9) | 0.6688 | 1 | True |
| auto-phase-mod | 10 | 166.183 ± 0.503 | 167.823 ± 0.612 | 1.640 ± 0.550 | 1.246 … 2.033 | 9.422 (9) | 5.862e-06 | 9.379e-05 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R37-constant-automation/after.patch)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R37-constant-automation/before.patch)
- [multiqueue/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R37-constant-automation/multiqueue/audio.json)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R37-constant-automation/paired.json)
- [sample32/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R37-constant-automation/sample32/audio.json)
- [source-metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R37-constant-automation/source-metadata.json)
