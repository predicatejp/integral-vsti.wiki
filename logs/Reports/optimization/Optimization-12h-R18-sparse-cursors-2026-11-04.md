# R18-sparse-cursors: 変更キューのあるパラメーターをビット集合で走査する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

R13では全パラメーターのautomatedフラグを毎サンプル確認していた。区間先頭でキューのある項目のビット集合を作り、サンプル処理では立っているビットだけを取り出す。状態フィールドや動的確保を追加せず、プリセットと同位置の変更も従来の順序で処理する。

## 条件

R13適用済み54d7bb7との比較。VST3共有ライブラリのIAudioProcessor::processへfloat64バッファ、ノート、ブロック終点のオートメーションを渡す。

19ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120425で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用候補として統合した。全8種のオートメーションで0.73〜6.48%有意に短縮し、固定Modベルも1.25%短縮した。有意な悪化は検出しなかった。57波形比較は全サンプル一致し、99テストに成功した。

[[logs/assets/optimization-12h-2026-11-04/R18-sparse-cursors/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 40.103 ± 0.611 | 40.317 ± 0.503 | 0.214 ± 0.507 | -0.149 … 0.576 | 1.334 (9) | 0.2151 | 1 | True |
| saw-bass | 10 | 64.346 ± 0.530 | 64.209 ± 0.309 | -0.137 ± 0.620 | -0.581 … 0.307 | -0.6982 (9) | 0.5027 | 1 | True |
| triangle-pluck | 10 | 117.353 ± 1.756 | 118.025 ± 2.216 | 0.672 ± 2.653 | -1.226 … 2.570 | 0.8009 (9) | 0.4438 | 1 | True |
| square-lead | 10 | 65.237 ± 2.983 | 64.471 ± 0.651 | -0.766 ± 3.091 | -2.977 … 1.446 | -0.7834 (9) | 0.4535 | 1 | True |
| saw-chords | 10 | 367.266 ± 1.489 | 366.745 ± 0.804 | -0.521 ± 1.651 | -1.702 … 0.660 | -0.9977 (9) | 0.3445 | 1 | True |
| slow-pad | 10 | 470.028 ± 3.904 | 470.150 ± 3.007 | 0.123 ± 3.811 | -2.604 … 2.849 | 0.1017 (9) | 0.9213 | 1 | True |
| three-osc-keys | 10 | 308.722 ± 1.761 | 308.717 ± 1.600 | -0.005 ± 2.892 | -2.073 … 2.064 | -0.005113 (9) | 0.996 | 1 | True |
| phase-mod-bell | 10 | 181.361 ± 1.708 | 179.093 ± 1.144 | -2.267 ± 1.581 | -3.399 … -1.136 | -4.534 (9) | 0.001418 | 0.0156 | True |
| soft-bass | 10 | 92.842 ± 0.795 | 92.535 ± 0.298 | -0.306 ± 0.742 | -0.837 … 0.224 | -1.306 (9) | 0.2239 | 1 | True |
| hard-lead | 10 | 78.678 ± 0.436 | 78.849 ± 0.605 | 0.171 ± 0.839 | -0.429 … 0.771 | 0.6451 (9) | 0.535 | 1 | True |
| idle-pad | 10 | 143.420 ± 1.417 | 143.397 ± 1.234 | -0.024 ± 1.640 | -1.197 … 1.149 | -0.04581 (9) | 0.9645 | 1 | True |
| auto-cutoff | 10 | 387.763 ± 0.788 | 384.933 ± 1.073 | -2.830 ± 1.229 | -3.709 … -1.950 | -7.279 (9) | 4.668e-05 | 0.0007002 | True |
| auto-resonance | 10 | 438.065 ± 2.196 | 429.376 ± 4.505 | -8.689 ± 3.584 | -11.253 … -6.125 | -7.667 (9) | 3.105e-05 | 0.0004968 | True |
| auto-drive | 10 | 632.065 ± 1.305 | 617.827 ± 1.463 | -14.238 ± 2.237 | -15.839 … -12.638 | -20.12 (9) | 8.595e-09 | 1.547e-07 | True |
| auto-mix | 10 | 635.763 ± 7.598 | 617.472 ± 1.010 | -18.291 ± 8.192 | -24.151 … -12.431 | -7.061 (9) | 5.915e-05 | 0.0008281 | True |
| auto-pan | 10 | 429.834 ± 2.782 | 421.297 ± 3.942 | -8.537 ± 3.951 | -11.363 … -5.710 | -6.833 (9) | 7.617e-05 | 0.0009902 | True |
| auto-volume | 10 | 408.897 ± 1.577 | 397.679 ± 0.731 | -11.218 ± 1.855 | -12.546 … -9.891 | -19.12 (9) | 1.35e-08 | 2.295e-07 | True |
| auto-width | 10 | 423.478 ± 1.572 | 416.398 ± 3.103 | -7.080 ± 3.679 | -9.712 … -4.448 | -6.085 (9) | 0.0001826 | 0.002191 | True |
| auto-phase-mod | 10 | 232.121 ± 1.951 | 217.084 ± 1.203 | -15.037 ± 1.729 | -16.273 … -13.800 | -27.51 (9) | 5.377e-10 | 1.022e-08 | True |

## 波形比較

audio: 57条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R18-sparse-cursors/audio/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R18-sparse-cursors/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R18-sparse-cursors/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R18-sparse-cursors/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R18-sparse-cursors/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R18-sparse-cursors/audio/audio.json)
