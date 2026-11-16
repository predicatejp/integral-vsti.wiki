# R27-primitive-pointers-root: ADAA静的参照を統合候補へ適用した比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

R23の静的Table参照への変更を、既に通常波形テーブル参照やEnvelope・ステレオSVFを改善した統合候補でも確認する。Stateを縮小し、Tableのコピーを省く。

## 条件

最新統合候補b82bbb1からの23ケース、20ブロック比較。

23ケース、48 kHz、256サンプル、4秒分生成、20ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120436で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用して37da2adへ統合した。Modベル−0.96%、Hard−0.57%、Detune連続変更−0.71%、Osc2 Tune−0.61%が有意で、有意な悪化は検出しなかった。12急変条件はf64・f32とも全サンプル一致、106テストに成功した。生成する波形を維持し、実装は6行置換でBankを80から32バイトへ縮小する。

[[logs/assets/optimization-12h-2026-11-04/R27-primitive-pointers-root/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 23.362 ± 5.226 | 22.727 ± 0.291 | -0.635 ± 5.097 | -3.020 … 1.750 | -0.5571 (19) | 0.584 | 1 | True |
| saw-bass | 20 | 44.823 ± 3.632 | 43.959 ± 0.369 | -0.863 ± 3.645 | -2.569 … 0.843 | -1.059 (19) | 0.3029 | 1 | True |
| triangle-pluck | 20 | 78.156 ± 5.379 | 77.183 ± 0.381 | -0.973 ± 5.331 | -3.468 … 1.522 | -0.8159 (19) | 0.4247 | 1 | True |
| square-lead | 20 | 45.114 ± 0.189 | 45.381 ± 1.571 | 0.267 ± 1.574 | -0.470 … 1.003 | 0.7576 (19) | 0.458 | 1 | True |
| saw-chords | 20 | 255.300 ± 1.067 | 254.450 ± 1.284 | -0.850 ± 1.626 | -1.611 … -0.090 | -2.339 (19) | 0.0304 | 0.5775 | True |
| slow-pad | 20 | 353.800 ± 3.682 | 352.522 ± 0.796 | -1.278 ± 4.021 | -3.160 … 0.604 | -1.421 (19) | 0.1714 | 1 | True |
| three-osc-keys | 20 | 239.904 ± 0.526 | 239.266 ± 1.140 | -0.638 ± 1.298 | -1.246 … -0.031 | -2.198 (19) | 0.04052 | 0.6888 | True |
| phase-mod-bell | 20 | 149.795 ± 0.588 | 148.362 ± 0.792 | -1.433 ± 0.894 | -1.852 … -1.015 | -7.168 (19) | 8.231e-07 | 1.893e-05 | True |
| soft-bass | 20 | 70.176 ± 0.585 | 70.026 ± 1.431 | -0.150 ± 1.555 | -0.878 … 0.578 | -0.4308 (19) | 0.6715 | 1 | True |
| hard-lead | 20 | 57.620 ± 0.352 | 57.292 ± 0.404 | -0.327 ± 0.281 | -0.459 … -0.196 | -5.204 (19) | 5.053e-05 | 0.001061 | True |
| idle-pad | 20 | 2.543 ± 0.137 | 2.580 ± 0.165 | 0.037 ± 0.214 | -0.063 … 0.137 | 0.7644 (19) | 0.454 | 1 | True |
| auto-cutoff | 20 | 269.590 ± 1.397 | 269.040 ± 1.420 | -0.550 ± 1.989 | -1.481 … 0.381 | -1.237 (19) | 0.2312 | 1 | True |
| auto-resonance | 20 | 293.850 ± 3.852 | 291.856 ± 1.211 | -1.994 ± 3.860 | -3.801 … -0.187 | -2.31 (19) | 0.03227 | 0.5809 | True |
| auto-drive | 20 | 512.923 ± 2.416 | 513.091 ± 2.566 | 0.168 ± 3.677 | -1.553 … 1.889 | 0.2044 (19) | 0.8402 | 1 | True |
| auto-mix | 20 | 512.349 ± 1.710 | 512.266 ± 0.815 | -0.083 ± 1.699 | -0.878 … 0.712 | -0.218 (19) | 0.8298 | 1 | True |
| auto-pan | 20 | 297.120 ± 2.110 | 296.037 ± 1.827 | -1.083 ± 2.571 | -2.286 … 0.120 | -1.883 (19) | 0.07504 | 1 | True |
| auto-volume | 20 | 284.401 ± 1.262 | 284.018 ± 2.040 | -0.383 ± 2.538 | -1.571 … 0.805 | -0.6742 (19) | 0.5083 | 1 | True |
| auto-width | 20 | 291.552 ± 3.507 | 289.924 ± 1.515 | -1.628 ± 3.569 | -3.298 … 0.042 | -2.04 (19) | 0.05545 | 0.8872 | True |
| auto-phase-mod | 20 | 174.153 ± 1.152 | 180.935 ± 33.125 | 6.782 ± 32.864 | -8.599 … 22.163 | 0.9229 (19) | 0.3677 | 1 | True |
| extra-auto-detune | 20 | 573.298 ± 2.568 | 569.211 ± 2.944 | -4.087 ± 4.297 | -6.098 … -2.076 | -4.254 (19) | 0.000429 | 0.008581 | True |
| extra-auto-amp-sustain | 20 | 425.758 ± 2.480 | 425.089 ± 2.417 | -0.668 ± 3.025 | -2.084 … 0.747 | -0.9883 (19) | 0.3354 | 1 | True |
| extra-auto-osc-volume | 20 | 319.399 ± 1.339 | 318.600 ± 1.814 | -0.799 ± 2.403 | -1.923 … 0.326 | -1.487 (19) | 0.1534 | 1 | True |
| extra-auto-osc-tune | 20 | 330.477 ± 1.631 | 328.454 ± 1.649 | -2.023 ± 1.518 | -2.733 … -1.312 | -5.96 (19) | 9.775e-06 | 0.0002151 | True |

## 波形比較

stress: 12条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R27-primitive-pointers-root/stress/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R27-primitive-pointers-root/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R27-primitive-pointers-root/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R27-primitive-pointers-root/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R27-primitive-pointers-root/after.patch)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R27-primitive-pointers-root/stress/audio.json)
