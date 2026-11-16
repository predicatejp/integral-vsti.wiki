# R38-prepared-combined: 定常入力の準備を系列の先頭へまとめる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

設定が同じ32サンプルの区間では、先頭サンプルで発振器の周波数・ユニゾン・波形・位相モードを準備し、残りは準備済み入力を使用する。Voiceごとの系列を同じ順で加算し、Dryの1サンプル遅延とClipper切替は維持する。

## 条件

統合候補319470fとcbdd7d2の23ケース、20ブロック比較。同じ系列呼出しハーネスを使用し、旧実装だけスカラー呼出しへフォールバックする。

23ケース、48 kHz、256サンプル、4秒分生成、20ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120449で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

採用した。固定音色10ケースは13.90〜39.97%、未発音は56.47%有意に短縮した。12連続操作ケースは差を検出しなかった。標準・追加操作69条件、可変長9条件、実VST3の複数キュー57条件、実SAMPLE32の57条件で出力は完全一致した。

[[logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 19.922 ± 0.182 | 13.814 ± 0.151 | -6.108 ± 0.229 | -6.215 … -6.001 | -119.4 (19) | 8.624e-29 | 1.466e-27 | True |
| saw-bass | 20 | 41.911 ± 0.292 | 31.135 ± 0.217 | -10.776 ± 0.338 | -10.934 … -10.618 | -142.7 (19) | 2.924e-30 | 5.555e-29 | True |
| triangle-pluck | 20 | 63.117 ± 8.642 | 53.093 ± 1.049 | -10.024 ± 8.779 | -14.133 … -5.915 | -5.106 (19) | 6.273e-05 | 0.0008155 | True |
| square-lead | 20 | 43.769 ± 0.224 | 32.167 ± 0.190 | -11.602 ± 0.292 | -11.738 … -11.465 | -177.9 (19) | 4.437e-32 | 8.874e-31 | True |
| saw-chords | 20 | 231.621 ± 1.810 | 185.196 ± 14.411 | -46.424 ± 14.981 | -53.436 … -39.413 | -13.86 (19) | 2.194e-11 | 3.072e-10 | True |
| slow-pad | 20 | 326.580 ± 0.894 | 271.960 ± 2.386 | -54.620 ± 2.556 | -55.816 … -53.423 | -95.56 (19) | 5.908e-27 | 8.863e-26 | True |
| three-osc-keys | 20 | 206.927 ± 0.812 | 178.159 ± 0.434 | -28.769 ± 0.905 | -29.192 … -28.345 | -142.2 (19) | 3.121e-30 | 5.618e-29 | True |
| phase-mod-bell | 20 | 132.420 ± 0.695 | 104.111 ± 0.943 | -28.309 ± 0.604 | -28.592 … -28.026 | -209.5 (19) | 1.996e-33 | 4.192e-32 | True |
| soft-bass | 20 | 67.621 ± 0.307 | 40.593 ± 0.180 | -27.029 ± 0.268 | -27.154 … -26.903 | -450.2 (19) | 9.758e-40 | 2.147e-38 | True |
| hard-lead | 20 | 54.736 ± 0.187 | 37.810 ± 0.108 | -16.925 ± 0.128 | -16.985 … -16.866 | -592.5 (19) | 5.285e-42 | 1.216e-40 | True |
| idle-pad | 20 | 2.215 ± 0.050 | 0.964 ± 0.008 | -1.251 ± 0.049 | -1.274 … -1.227 | -113.5 (19) | 2.27e-28 | 3.631e-27 | True |
| auto-cutoff | 20 | 244.279 ± 3.230 | 245.026 ± 3.970 | 0.747 ± 3.247 | -0.772 … 2.267 | 1.029 (19) | 0.3164 | 1 | True |
| auto-resonance | 20 | 261.235 ± 2.662 | 261.449 ± 1.451 | 0.214 ± 2.937 | -1.161 … 1.589 | 0.3259 (19) | 0.7481 | 1 | True |
| auto-drive | 20 | 484.732 ± 2.367 | 483.142 ± 1.052 | -1.591 ± 2.344 | -2.688 … -0.494 | -3.035 (19) | 0.006814 | 0.08177 | True |
| auto-mix | 20 | 483.247 ± 1.453 | 482.558 ± 1.270 | -0.689 ± 2.188 | -1.713 … 0.335 | -1.408 (19) | 0.1752 | 1 | True |
| auto-pan | 20 | 272.176 ± 1.482 | 272.756 ± 1.957 | 0.580 ± 1.582 | -0.160 … 1.321 | 1.641 (19) | 0.1172 | 1 | True |
| auto-volume | 20 | 258.784 ± 0.806 | 259.615 ± 1.442 | 0.831 ± 1.577 | 0.093 … 1.569 | 2.357 (19) | 0.02932 | 0.3225 | True |
| auto-width | 20 | 266.184 ± 1.372 | 266.223 ± 1.889 | 0.039 ± 1.916 | -0.858 … 0.936 | 0.09134 (19) | 0.9282 | 1 | True |
| auto-phase-mod | 20 | 156.534 ± 1.022 | 156.529 ± 2.033 | -0.005 ± 1.861 | -0.876 … 0.866 | -0.01248 (19) | 0.9902 | 1 | True |
| extra-auto-detune | 20 | 533.933 ± 4.084 | 531.478 ± 3.118 | -2.455 ± 5.693 | -5.120 … 0.209 | -1.929 (19) | 0.06885 | 0.6885 | True |
| extra-auto-amp-sustain | 20 | 396.929 ± 13.693 | 393.544 ± 1.607 | -3.385 ± 13.905 | -9.893 … 3.123 | -1.089 (19) | 0.2899 | 1 | True |
| extra-auto-osc-volume | 20 | 291.423 ± 1.140 | 291.904 ± 1.991 | 0.481 ± 2.432 | -0.657 … 1.619 | 0.8841 (19) | 0.3877 | 1 | True |
| extra-auto-osc-tune | 20 | 301.338 ± 3.259 | 301.248 ± 1.993 | -0.090 ± 3.940 | -1.934 … 1.754 | -0.1021 (19) | 0.9197 | 1 | True |

## 波形比較

audio: 69条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/audio/absolute-error.png|alt=最大絶対誤差]]

batch: 9条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/batch/absolute-error.png|alt=最大絶対誤差]]

multiqueue: 57条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/multiqueue/absolute-error.png|alt=最大絶対誤差]]

sample32: 57条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/sample32/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/audio/audio.json)
- [batch/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/batch/audio.json)
- [multiqueue/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/multiqueue/audio.json)
- [sample32/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R38-prepared-combined/sample32/audio.json)
