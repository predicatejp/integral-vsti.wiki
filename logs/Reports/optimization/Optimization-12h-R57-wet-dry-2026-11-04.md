# R57-wet-dry: 純Wet区間のDry加算を最終サンプルへ限定する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

Mixが100%で一定の系列ではDryは出力に使われず、次区間へ渡す最終フレームの遅延履歴だけが必要になる。全VoiceのWet加算は維持し、Dryは最終フレームだけを同じ順序で加算する。通常Mixでは全フレームを加算する。基点8c9754d、Synthesizerの11行追加・1行削除、追加Stateなし。

## 判断

採用しない。標準23ケースと、純WetのSoft/Hard・Noise・4/8/32発音等を含む追加15ケースで、すべて有意差を検出しなかった。追加側の平均短縮は最大0.78%で、構造を変更する明確な性能利益を示せなかった。69通常音声と、Mix1/直下/0/0.65、Note、Clipper、Waveformを切り替える9系列境界条件は、f64/f32とも差0。111テストに成功した。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 標準19＋追加操作4

23ケース、10ブロック、音声バッファ256サンプル、seed=120474。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R57-wet-dry/performance/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 13.158 ± 0.272 | 13.016 ± 0.143 | -0.141 ± 0.327 | -0.375 … 0.093 | -1.366 (9) | 0.205 | 1 | True |
| saw-bass | 10 | 36.102 ± 2.866 | 35.212 ± 0.094 | -0.889 ± 2.921 | -2.979 … 1.200 | -0.9628 (9) | 0.3608 | 1 | True |
| triangle-pluck | 10 | 56.106 ± 0.389 | 55.936 ± 0.345 | -0.170 ± 0.436 | -0.482 … 0.142 | -1.231 (9) | 0.2495 | 1 | True |
| square-lead | 10 | 33.803 ± 0.248 | 33.647 ± 0.059 | -0.156 ± 0.262 | -0.343 … 0.031 | -1.885 (9) | 0.092 | 1 | True |
| saw-chords | 10 | 187.944 ± 0.352 | 187.882 ± 0.570 | -0.062 ± 0.811 | -0.642 … 0.518 | -0.2419 (9) | 0.8143 | 1 | True |
| slow-pad | 10 | 281.568 ± 0.248 | 281.177 ± 0.377 | -0.391 ± 0.433 | -0.701 … -0.082 | -2.859 (9) | 0.01882 | 0.4329 | True |
| three-osc-keys | 10 | 185.066 ± 0.712 | 184.599 ± 0.378 | -0.466 ± 0.853 | -1.076 … 0.144 | -1.73 (9) | 0.1177 | 1 | True |
| phase-mod-bell | 10 | 82.731 ± 0.399 | 82.790 ± 0.278 | 0.060 ± 0.504 | -0.301 … 0.420 | 0.3745 (9) | 0.7167 | 1 | True |
| soft-bass | 10 | 42.998 ± 0.177 | 43.218 ± 0.521 | 0.220 ± 0.436 | -0.092 … 0.532 | 1.596 (9) | 0.1449 | 1 | True |
| hard-lead | 10 | 35.832 ± 0.064 | 35.983 ± 0.242 | 0.151 ± 0.260 | -0.035 … 0.337 | 1.837 (9) | 0.09932 | 1 | True |
| idle-pad | 10 | 0.966 ± 0.006 | 0.967 ± 0.006 | 0.001 ± 0.011 | -0.007 … 0.009 | 0.2998 (9) | 0.7711 | 1 | True |
| auto-cutoff | 10 | 221.901 ± 2.518 | 221.984 ± 5.208 | 0.084 ± 6.283 | -4.411 … 4.578 | 0.04205 (9) | 0.9674 | 1 | True |
| auto-resonance | 10 | 239.489 ± 3.428 | 238.903 ± 1.502 | -0.586 ± 4.065 | -3.494 … 2.321 | -0.4563 (9) | 0.659 | 1 | True |
| auto-drive | 10 | 459.729 ± 0.775 | 459.425 ± 0.813 | -0.304 ± 1.243 | -1.194 … 0.585 | -0.7739 (9) | 0.4589 | 1 | True |
| auto-mix | 10 | 459.524 ± 1.876 | 458.599 ± 2.666 | -0.925 ± 3.365 | -3.332 … 1.483 | -0.8691 (9) | 0.4074 | 1 | True |
| auto-pan | 10 | 249.404 ± 0.824 | 249.890 ± 1.342 | 0.486 ± 1.537 | -0.614 … 1.585 | 0.9987 (9) | 0.344 | 1 | True |
| auto-volume | 10 | 234.951 ± 0.313 | 235.379 ± 0.627 | 0.429 ± 0.590 | 0.006 … 0.851 | 2.296 (9) | 0.0473 | 1 | True |
| auto-width | 10 | 242.977 ± 4.564 | 241.098 ± 0.705 | -1.879 ± 4.157 | -4.853 … 1.095 | -1.429 (9) | 0.1867 | 1 | True |
| auto-phase-mod | 10 | 150.478 ± 1.441 | 150.687 ± 0.573 | 0.208 ± 1.572 | -0.916 … 1.333 | 0.4193 (9) | 0.6848 | 1 | True |
| extra-auto-detune | 10 | 493.063 ± 4.501 | 497.437 ± 10.451 | 4.374 ± 10.667 | -3.257 … 12.004 | 1.297 (9) | 0.227 | 1 | True |
| extra-auto-amp-sustain | 10 | 361.695 ± 3.452 | 360.257 ± 3.507 | -1.438 ± 4.676 | -4.783 … 1.907 | -0.9725 (9) | 0.3562 | 1 | True |
| extra-auto-osc-volume | 10 | 263.789 ± 0.781 | 263.354 ± 0.748 | -0.435 ± 0.801 | -1.008 … 0.139 | -1.715 (9) | 0.1205 | 1 | True |
| extra-auto-osc-tune | 10 | 293.416 ± 2.430 | 292.584 ± 1.658 | -0.832 ± 3.051 | -3.014 … 1.350 | -0.8625 (9) | 0.4108 | 1 | True |

## 純Wet中心の追加15条件

15ケース、10ブロック、音声バッファ256サンプル、seed=120475。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R57-wet-dry/wet-performance/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| hard-lead | 10 | 35.898 ± 0.362 | 35.939 ± 0.309 | 0.041 ± 0.087 | -0.021 … 0.103 | 1.488 (9) | 0.1708 | 1 | True |
| hard-noise0 | 10 | 66.579 ± 0.897 | 66.092 ± 1.111 | -0.487 ± 0.776 | -1.042 … 0.069 | -1.983 (9) | 0.07869 | 0.7724 | True |
| hard-noise9 | 10 | 70.099 ± 0.836 | 70.005 ± 1.289 | -0.094 ± 1.386 | -1.086 … 0.898 | -0.2146 (9) | 0.8348 | 1 | True |
| soft-noise0 | 10 | 94.988 ± 1.031 | 94.401 ± 1.122 | -0.587 ± 1.172 | -1.425 … 0.251 | -1.584 (9) | 0.1476 | 1 | True |
| soft-noise9 | 10 | 94.560 ± 0.769 | 94.173 ± 0.680 | -0.387 ± 0.412 | -0.681 … -0.092 | -2.965 (9) | 0.01583 | 0.2058 | True |
| soft-stereo-normal | 10 | 194.884 ± 1.802 | 193.489 ± 1.416 | -1.395 ± 1.298 | -2.324 … -0.467 | -3.4 (9) | 0.007869 | 0.118 | True |
| soft-stereo-drive | 10 | 192.128 ± 1.658 | 191.075 ± 1.275 | -1.053 ± 1.549 | -2.161 … 0.055 | -2.15 (9) | 0.06008 | 0.721 | True |
| soft-drive-8voices | 10 | 385.111 ± 2.987 | 383.764 ± 2.623 | -1.346 ± 2.079 | -2.834 … 0.141 | -2.048 (9) | 0.07088 | 0.7724 | True |
| soft-drive-32voices | 10 | 1513.684 ± 13.432 | 1505.187 ± 8.034 | -8.497 ± 7.954 | -14.187 … -2.807 | -3.378 (9) | 0.008149 | 0.118 | True |
| hard-stereo-normal | 10 | 154.056 ± 1.283 | 153.807 ± 2.855 | -0.248 ± 3.041 | -2.424 … 1.927 | -0.2582 (9) | 0.802 | 1 | True |
| hard-stereo-drive | 10 | 156.204 ± 2.867 | 154.990 ± 1.365 | -1.214 ± 3.005 | -3.364 … 0.936 | -1.278 (9) | 0.2334 | 1 | True |
| hard-drive-8voices | 10 | 313.897 ± 3.924 | 312.392 ± 2.145 | -1.505 ± 3.761 | -4.195 … 1.185 | -1.266 (9) | 0.2374 | 1 | True |
| hard-drive-32voices | 10 | 1230.735 ± 7.414 | 1226.559 ± 6.899 | -4.177 ± 6.432 | -8.778 … 0.424 | -2.053 (9) | 0.07022 | 0.7724 | True |
| soft-width | 10 | 327.426 ± 6.454 | 326.578 ± 2.559 | -0.848 ± 5.710 | -4.933 … 3.237 | -0.4696 (9) | 0.6498 | 1 | True |
| soft-pan | 10 | 335.892 ± 1.825 | 335.765 ± 2.160 | -0.127 ± 0.926 | -0.790 … 0.535 | -0.434 (9) | 0.6745 | 1 | True |

## 波形比較 audio

69条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R57-wet-dry/audio/absolute-error.png|alt=最大絶対誤差]]

## 波形比較 batch

9条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R57-wet-dry/batch/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R57-wet-dry/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R57-wet-dry/audio/audio.json)
- [batch/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R57-wet-dry/batch/audio.json)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R57-wet-dry/before.patch)
- [performance.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R57-wet-dry/performance.json)
- [wet-performance.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R57-wet-dry/wet-performance.json)
