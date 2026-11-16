# R34-exhausted-automation: 変更キューの最終点以降をまとめて処理する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

VST3変更キューの全点を消費した後も、各サンプルで変更適用入口を呼んでいた。残る点のビット集合を返し、全て終了したらその区間の呼出しを省く。基点b82bbb1。

## 判断

末尾1点を渡す標準19ケースでは有意差を検出しなかった。先頭1点を渡す8オートメーションでは3.91〜9.30%有意に短縮した。最終点以降だけでなく、同じ値が続く区間もまとめるR37へ進める。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## ブロック末尾の変更点

19ケース、10ブロック、音声バッファ256サンプル、seed=120443。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 24.910 ± 0.402 | 24.774 ± 0.338 | -0.136 ± 0.556 | -0.533 … 0.262 | -0.7724 (9) | 0.4597 | 1 | True |
| saw-bass | 10 | 46.184 ± 0.454 | 46.207 ± 0.629 | 0.023 ± 0.222 | -0.136 … 0.181 | 0.3253 (9) | 0.7524 | 1 | True |
| triangle-pluck | 10 | 79.252 ± 0.719 | 79.534 ± 1.018 | 0.282 ± 0.817 | -0.303 … 0.867 | 1.091 (9) | 0.3038 | 1 | True |
| square-lead | 10 | 47.411 ± 0.456 | 47.481 ± 0.549 | 0.071 ± 0.401 | -0.216 … 0.357 | 0.5591 (9) | 0.5897 | 1 | True |
| saw-chords | 10 | 260.142 ± 2.451 | 259.965 ± 2.168 | -0.177 ± 0.926 | -0.840 … 0.486 | -0.6042 (9) | 0.5606 | 1 | True |
| slow-pad | 10 | 357.962 ± 3.088 | 357.861 ± 2.977 | -0.102 ± 1.276 | -1.014 … 0.811 | -0.2525 (9) | 0.8063 | 1 | True |
| three-osc-keys | 10 | 243.411 ± 2.043 | 245.045 ± 3.427 | 1.634 ± 3.532 | -0.893 … 4.160 | 1.463 (9) | 0.1775 | 1 | True |
| phase-mod-bell | 10 | 152.728 ± 1.398 | 152.200 ± 1.313 | -0.528 ± 1.204 | -1.390 … 0.333 | -1.387 (9) | 0.1987 | 1 | True |
| soft-bass | 10 | 75.113 ± 0.785 | 75.294 ± 0.928 | 0.181 ± 0.375 | -0.087 … 0.449 | 1.526 (9) | 0.1612 | 1 | True |
| hard-lead | 10 | 63.145 ± 0.651 | 63.132 ± 0.590 | -0.013 ± 0.280 | -0.213 … 0.188 | -0.1423 (9) | 0.89 | 1 | True |
| idle-pad | 10 | 4.192 ± 0.048 | 4.222 ± 0.047 | 0.030 ± 0.060 | -0.013 … 0.073 | 1.583 (9) | 0.1478 | 1 | True |
| auto-cutoff | 10 | 276.805 ± 2.270 | 277.417 ± 2.711 | 0.613 ± 2.228 | -0.981 … 2.207 | 0.8694 (9) | 0.4072 | 1 | True |
| auto-resonance | 10 | 304.094 ± 2.773 | 304.255 ± 3.269 | 0.161 ± 1.650 | -1.020 … 1.341 | 0.3079 (9) | 0.7651 | 1 | True |
| auto-drive | 10 | 531.312 ± 6.847 | 530.384 ± 5.536 | -0.928 ± 2.922 | -3.018 … 1.163 | -1.004 (9) | 0.3416 | 1 | True |
| auto-mix | 10 | 530.144 ± 4.011 | 531.138 ± 3.873 | 0.994 ± 2.814 | -1.019 … 3.007 | 1.117 (9) | 0.2929 | 1 | True |
| auto-pan | 10 | 309.129 ± 2.376 | 310.092 ± 2.754 | 0.963 ± 1.827 | -0.344 … 2.270 | 1.666 (9) | 0.13 | 1 | True |
| auto-volume | 10 | 292.145 ± 3.246 | 291.883 ± 2.447 | -0.262 ± 2.840 | -2.294 … 1.770 | -0.2919 (9) | 0.777 | 1 | True |
| auto-width | 10 | 305.655 ± 3.899 | 305.658 ± 4.362 | 0.003 ± 1.830 | -1.306 … 1.313 | 0.005724 (9) | 0.9956 | 1 | True |
| auto-phase-mod | 10 | 186.062 ± 2.025 | 185.149 ± 1.555 | -0.913 ± 1.433 | -1.938 … 0.112 | -2.016 (9) | 0.07464 | 1 | True |

## ブロック先頭の変更点

8ケース、10ブロック、音声バッファ256サンプル、seed=120444。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/startpoint-paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| auto-cutoff | 10 | 275.849 ± 0.593 | 260.077 ± 0.681 | -15.772 ± 0.631 | -16.223 … -15.320 | -79.04 (9) | 4.205e-14 | 3.364e-13 | True |
| auto-resonance | 10 | 276.266 ± 1.151 | 259.259 ± 0.745 | -17.007 ± 1.202 | -17.866 … -16.147 | -44.74 (9) | 6.955e-12 | 3.478e-11 | True |
| auto-drive | 10 | 504.323 ± 2.740 | 484.303 ± 1.145 | -20.019 ± 3.112 | -22.245 … -17.793 | -20.34 (9) | 7.813e-09 | 7.813e-09 | True |
| auto-mix | 10 | 503.013 ± 1.566 | 483.359 ± 0.346 | -19.655 ± 1.397 | -20.654 … -18.655 | -44.49 (9) | 7.324e-12 | 3.478e-11 | True |
| auto-pan | 10 | 275.877 ± 1.700 | 259.199 ± 0.931 | -16.678 ± 1.412 | -17.688 … -15.668 | -37.34 (9) | 3.511e-11 | 1.053e-10 | True |
| auto-volume | 10 | 275.057 ± 1.168 | 258.784 ± 0.849 | -16.273 ± 1.461 | -17.319 … -15.228 | -35.22 (9) | 5.931e-11 | 1.186e-10 | True |
| auto-width | 10 | 275.661 ± 0.863 | 259.402 ± 1.433 | -16.259 ± 1.123 | -17.062 … -15.456 | -45.8 (9) | 5.642e-12 | 3.385e-11 | True |
| auto-phase-mod | 10 | 166.954 ± 0.866 | 151.426 ± 0.179 | -15.528 ± 0.877 | -16.156 … -14.901 | -56 (9) | 9.296e-13 | 6.507e-12 | True |

## 波形比較 sample32-audio

57条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/sample32-audio/absolute-error.png|alt=最大絶対誤差]]

## 波形比較 startpoint-audio

57条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/startpoint-audio/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/after.patch)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/before.patch)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/metadata.json)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/paired.json)
- [sample32-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/sample32-audio/audio.json)
- [startpoint-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/startpoint-audio/audio.json)
- [startpoint-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R34-exhausted-automation/startpoint-paired.json)
