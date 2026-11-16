# R41-cached-automation: パラメーターの一定区間の終端を保持する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

変更点を読む時とProgramで値を復元する時だけ、次に値が変わる時刻をParameterPointsへ保持する。サンプルごとのOption・補間モード・同値判定を整数minへ置換し、一定区間は系列生成を使う。基点0f73c89。

## 判断

そのままでは採用しない。Cutoffは23.43%、Mod固定音色は0.88%短縮したが、Sine +1.71%、Mix連続変更 +0.70%が有意悪化した。109テスト、実VST3複数キュー57条件と実SAMPLE32の57条件は完全一致。追加キャッシュの更新管理も必要になるため、変更点ごとに区間を分類するR42を比較する。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 実際のVST3 SAMPLE64

19ケース、10ブロック、音声バッファ256サンプル、seed=120454。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R41-cached-automation/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 17.028 ± 0.122 | 17.319 ± 0.156 | 0.291 ± 0.185 | 0.159 … 0.424 | 4.978 (9) | 0.0007618 | 0.01295 | True |
| saw-bass | 10 | 37.331 ± 1.279 | 37.027 ± 0.380 | -0.303 ± 0.911 | -0.955 … 0.348 | -1.053 (9) | 0.3199 | 1 | True |
| triangle-pluck | 10 | 57.487 ± 0.213 | 57.569 ± 0.287 | 0.082 ± 0.398 | -0.203 … 0.367 | 0.6501 (9) | 0.5319 | 1 | True |
| square-lead | 10 | 35.358 ± 0.225 | 35.225 ± 0.052 | -0.133 ± 0.200 | -0.276 … 0.010 | -2.099 (9) | 0.06519 | 0.7171 | True |
| saw-chords | 10 | 189.849 ± 0.654 | 189.903 ± 0.260 | 0.054 ± 0.712 | -0.456 … 0.563 | 0.2388 (9) | 0.8166 | 1 | True |
| slow-pad | 10 | 283.681 ± 0.643 | 285.762 ± 4.410 | 2.081 ± 3.850 | -0.673 … 4.836 | 1.709 (9) | 0.1216 | 1 | True |
| three-osc-keys | 10 | 186.779 ± 0.351 | 187.493 ± 0.480 | 0.715 ± 0.572 | 0.306 … 1.124 | 3.952 (9) | 0.003344 | 0.05017 | True |
| phase-mod-bell | 10 | 115.159 ± 0.220 | 114.150 ± 0.103 | -1.009 ± 0.239 | -1.180 … -0.839 | -13.38 (9) | 3.038e-07 | 5.468e-06 | True |
| soft-bass | 10 | 46.802 ± 0.211 | 46.812 ± 0.132 | 0.010 ± 0.170 | -0.112 … 0.132 | 0.1838 (9) | 0.8583 | 1 | True |
| hard-lead | 10 | 41.277 ± 0.087 | 41.332 ± 0.104 | 0.055 ± 0.086 | -0.007 … 0.117 | 2.004 (9) | 0.07606 | 0.7606 | True |
| idle-pad | 10 | 2.392 ± 0.069 | 2.361 ± 0.128 | -0.031 ± 0.101 | -0.103 … 0.041 | -0.9687 (9) | 0.358 | 1 | True |
| auto-cutoff | 10 | 250.666 ± 1.503 | 191.937 ± 1.788 | -58.728 ± 2.138 | -60.258 … -57.199 | -86.87 (9) | 1.799e-14 | 3.418e-13 | True |
| auto-resonance | 10 | 272.885 ± 2.439 | 272.992 ± 0.576 | 0.107 ± 2.690 | -1.817 … 2.031 | 0.1255 (9) | 0.9029 | 1 | True |
| auto-drive | 10 | 497.957 ± 1.042 | 501.845 ± 4.401 | 3.888 ± 4.560 | 0.625 … 7.150 | 2.696 (9) | 0.02456 | 0.2947 | True |
| auto-mix | 10 | 496.214 ± 1.672 | 499.700 ± 1.170 | 3.485 ± 2.375 | 1.786 … 5.184 | 4.64 (9) | 0.001219 | 0.0195 | True |
| auto-pan | 10 | 284.485 ± 1.946 | 284.640 ± 0.727 | 0.155 ± 2.225 | -1.437 … 1.747 | 0.2202 (9) | 0.8306 | 1 | True |
| auto-volume | 10 | 265.753 ± 1.041 | 266.725 ± 0.472 | 0.971 ± 1.063 | 0.211 … 1.732 | 2.89 (9) | 0.01789 | 0.2504 | True |
| auto-width | 10 | 279.193 ± 1.940 | 281.836 ± 2.916 | 2.643 ± 2.962 | 0.524 … 4.762 | 2.822 (9) | 0.01999 | 0.2599 | True |
| auto-phase-mod | 10 | 171.085 ± 0.674 | 171.070 ± 0.866 | -0.016 ± 0.837 | -0.615 … 0.583 | -0.05874 (9) | 0.9544 | 1 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R41-cached-automation/after.patch)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R41-cached-automation/before.patch)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R41-cached-automation/metadata.json)
- [multiqueue/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R41-cached-automation/multiqueue/audio.json)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R41-cached-automation/paired.json)
- [sample32/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R41-cached-automation/sample32/audio.json)
