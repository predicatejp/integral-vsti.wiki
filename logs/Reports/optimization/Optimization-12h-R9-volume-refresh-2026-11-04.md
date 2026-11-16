# R9-volume-refresh: 音量補正の再計算を変更時だけに限定する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

波形・ユニゾン数が同じときに音量補正を再計算しない。Osc2/3のTuneだけが変わったときにも、波形とVolが同じなら音量を更新しない。

## 測定条件

標準19ケースにDetune・Amp Sustain・Osc2 Volume・Osc2 Tuneの連続変化4ケースを加えた。

23ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間は5秒。ブロック内の実装・ケース順をseed=120409で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。

比較パッチは固定基準27ecc45から適用する。ソースとバイナリの識別情報は生データに記録した。

## 結果と判断

採用しない。Amp Sustainは0.70%、Osc2 Tuneは2.08%有意に短縮したが、Osc2 Volumeが3.01%、Widthが0.70%有意に遅くなった。条件比較の追加が常に有利とはならない。69波形比較は全サンプル一致した。

[[logs/assets/optimization-12h-2026-11-04/R9-volume-refresh/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 36.982 ± 0.146 | 36.980 ± 0.209 | -0.002 ± 0.244 | -0.176 … 0.173 | -0.02274 (9) | 0.9824 | 1 | True |
| saw-bass | 10 | 61.703 ± 0.177 | 61.821 ± 0.376 | 0.117 ± 0.482 | -0.228 … 0.462 | 0.7678 (9) | 0.4623 | 1 | True |
| triangle-pluck | 10 | 114.267 ± 0.151 | 114.463 ± 0.277 | 0.196 ± 0.377 | -0.074 … 0.466 | 1.645 (9) | 0.1343 | 1 | True |
| square-lead | 10 | 61.131 ± 0.288 | 61.201 ± 0.206 | 0.069 ± 0.335 | -0.170 … 0.309 | 0.6555 (9) | 0.5286 | 1 | True |
| saw-chords | 10 | 364.615 ± 2.210 | 365.350 ± 1.134 | 0.735 ± 2.801 | -1.269 … 2.739 | 0.8294 (9) | 0.4283 | 1 | True |
| slow-pad | 10 | 466.269 ± 1.288 | 465.907 ± 0.914 | -0.361 ± 1.551 | -1.471 … 0.748 | -0.7372 (9) | 0.4798 | 1 | True |
| three-osc-keys | 10 | 305.724 ± 2.372 | 304.688 ± 0.859 | -1.036 ± 2.875 | -3.092 … 1.021 | -1.14 (9) | 0.2839 | 1 | True |
| phase-mod-bell | 10 | 174.970 ± 0.487 | 175.903 ± 1.284 | 0.933 ± 1.292 | 0.009 … 1.857 | 2.283 (9) | 0.0483 | 0.821 | True |
| soft-bass | 10 | 86.463 ± 0.337 | 86.252 ± 0.263 | -0.211 ± 0.537 | -0.595 … 0.174 | -1.24 (9) | 0.2463 | 1 | True |
| hard-lead | 10 | 74.248 ± 6.887 | 72.147 ± 0.402 | -2.101 ± 7.002 | -7.110 … 2.908 | -0.9488 (9) | 0.3675 | 1 | True |
| idle-pad | 10 | 138.733 ± 1.152 | 138.947 ± 0.923 | 0.214 ± 1.508 | -0.865 … 1.293 | 0.4486 (9) | 0.6643 | 1 | True |
| auto-cutoff | 10 | 378.885 ± 2.179 | 378.689 ± 1.898 | -0.196 ± 3.070 | -2.392 … 1.999 | -0.2024 (9) | 0.8441 | 1 | True |
| auto-resonance | 10 | 420.214 ± 1.475 | 420.618 ± 1.992 | 0.404 ± 1.931 | -0.977 … 1.785 | 0.6621 (9) | 0.5245 | 1 | True |
| auto-drive | 10 | 604.384 ± 1.590 | 604.478 ± 2.431 | 0.094 ± 3.136 | -2.149 … 2.338 | 0.09502 (9) | 0.9264 | 1 | True |
| auto-mix | 10 | 604.490 ± 0.433 | 605.070 ± 8.957 | 0.580 ± 9.020 | -5.872 … 7.033 | 0.2035 (9) | 0.8433 | 1 | True |
| auto-pan | 10 | 410.249 ± 1.492 | 412.473 ± 1.449 | 2.223 ± 2.007 | 0.788 … 3.659 | 3.504 (9) | 0.006682 | 0.127 | True |
| auto-volume | 10 | 390.786 ± 2.094 | 390.615 ± 1.540 | -0.171 ± 2.857 | -2.215 … 1.873 | -0.1896 (9) | 0.8539 | 1 | True |
| auto-width | 10 | 403.628 ± 0.956 | 406.466 ± 1.678 | 2.838 ± 1.952 | 1.441 … 4.234 | 4.597 (9) | 0.001296 | 0.02592 | True |
| auto-phase-mod | 10 | 207.246 ± 1.977 | 205.956 ± 1.104 | -1.291 ± 2.119 | -2.807 … 0.225 | -1.926 (9) | 0.08624 | 1 | True |
| extra-auto-detune | 10 | 710.641 ± 3.275 | 706.979 ± 5.376 | -3.662 ± 4.885 | -7.156 … -0.168 | -2.371 (9) | 0.04185 | 0.7533 | True |
| extra-auto-amp-sustain | 10 | 507.206 ± 1.866 | 503.679 ± 2.160 | -3.528 ± 2.359 | -5.215 … -1.840 | -4.729 (9) | 0.001075 | 0.02257 | True |
| extra-auto-osc-volume | 10 | 441.651 ± 1.895 | 454.954 ± 1.553 | 13.303 ± 2.863 | 11.255 … 15.351 | 14.7 (9) | 1.348e-07 | 2.965e-06 | True |
| extra-auto-osc-tune | 10 | 459.095 ± 1.498 | 449.559 ± 1.727 | -9.535 ± 2.018 | -10.979 … -8.092 | -14.94 (9) | 1.168e-07 | 2.687e-06 | True |

## 波形比較

audio: 69条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R9-volume-refresh/audio/absolute-error.png|alt=最大絶対波形誤差]]

## 再現資料

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R9-volume-refresh/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R9-volume-refresh/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R9-volume-refresh/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R9-volume-refresh/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R9-volume-refresh/audio/audio.json)
