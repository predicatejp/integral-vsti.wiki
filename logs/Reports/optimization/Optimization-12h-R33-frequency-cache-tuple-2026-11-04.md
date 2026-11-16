# R33-frequency-cache-tuple: 計算済み入力の余分な有効フラグを除く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

周波数倍率と帯域選択の入力キャッシュは、有効範囲外の0ボイス・0Hzレートを初期値に使えば初回を識別できる。Optionのタグと分岐を除き、入力のタプルを直接比較する。OscillatorStateは8バイト縮小する。

## 条件

統合候補b82bbb1との23ケース、10ブロック比較。

23ケース、48 kHz、256サンプル、4秒分生成、10ブロック。各実行のburn-inは最低10 msかつ1シナリオを完走し、準備として2秒分生成する。ブロック間5秒。各ブロックの全実装・ケース順をseed=120442で無作為化した。対応のある両側t検定と全ケースを1族とするHolm補正（α=0.05）。Intel Core i9-14900K CPU 0、Rust 1.99.1、opt-level=3、codegen-units=16。ソースとバイナリの識別情報は生データに保存した。

## 結果と判断

10ケースで0.59〜1.95%有意に短縮し、有意な悪化は検出しなかった。12急変条件はf64/f32とも全サンプル一致した。rootへの適用後も108テストが成功し、319470fへ統合した。実装差分は11行追加・15行削除。

[[logs/assets/optimization-12h-2026-11-04/R33-frequency-cache-tuple/performance.png|alt=処理時間比と対応差の95%信頼区間]]

単位はns/frame。±は標準偏差。信頼区間はケース単位の95%。差未検出は同等性の証明ではない。

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 22.277 ± 0.283 | 21.843 ± 0.220 | -0.434 ± 0.164 | -0.551 … -0.317 | -8.373 (9) | 1.535e-05 | 0.0003377 | True |
| saw-bass | 10 | 44.546 ± 0.627 | 43.906 ± 0.399 | -0.640 ± 0.649 | -1.104 … -0.176 | -3.118 (9) | 0.01235 | 0.1482 | True |
| triangle-pluck | 10 | 77.273 ± 0.753 | 76.489 ± 0.907 | -0.784 ± 0.374 | -1.051 … -0.516 | -6.624 (9) | 9.662e-05 | 0.001739 | True |
| square-lead | 10 | 45.395 ± 0.495 | 44.930 ± 0.579 | -0.465 ± 0.343 | -0.711 … -0.220 | -4.29 (9) | 0.002019 | 0.03035 | True |
| saw-chords | 10 | 256.187 ± 2.377 | 256.563 ± 2.845 | 0.376 ± 2.905 | -1.702 … 2.455 | 0.4096 (9) | 0.6917 | 1 | True |
| slow-pad | 10 | 354.454 ± 3.238 | 353.895 ± 2.841 | -0.559 ± 2.265 | -2.179 … 1.061 | -0.7802 (9) | 0.4553 | 1 | True |
| three-osc-keys | 10 | 241.674 ± 2.224 | 238.433 ± 2.311 | -3.242 ± 1.264 | -4.146 … -2.338 | -8.111 (9) | 1.982e-05 | 0.0003964 | True |
| phase-mod-bell | 10 | 150.305 ± 1.275 | 148.263 ± 1.514 | -2.042 ± 0.411 | -2.336 … -1.748 | -15.7 (9) | 7.569e-08 | 1.741e-06 | True |
| soft-bass | 10 | 70.462 ± 0.771 | 69.856 ± 0.691 | -0.606 ± 0.442 | -0.922 … -0.290 | -4.333 (9) | 0.001897 | 0.03035 | True |
| hard-lead | 10 | 57.909 ± 0.566 | 57.367 ± 0.568 | -0.541 ± 0.233 | -0.708 … -0.374 | -7.331 (9) | 4.415e-05 | 0.0008389 | True |
| idle-pad | 10 | 3.330 ± 2.568 | 2.652 ± 0.095 | -0.678 ± 2.638 | -2.565 … 1.209 | -0.8127 (9) | 0.4374 | 1 | True |
| auto-cutoff | 10 | 272.128 ± 2.919 | 271.669 ± 5.101 | -0.459 ± 4.534 | -3.702 … 2.784 | -0.32 (9) | 0.7563 | 1 | True |
| auto-resonance | 10 | 294.693 ± 3.486 | 290.774 ± 2.628 | -3.918 ± 1.500 | -4.992 … -2.845 | -8.259 (9) | 1.714e-05 | 0.0003599 | True |
| auto-drive | 10 | 514.777 ± 3.945 | 515.049 ± 4.096 | 0.272 ± 3.403 | -2.163 … 2.707 | 0.2527 (9) | 0.8062 | 1 | True |
| auto-mix | 10 | 514.686 ± 4.548 | 515.273 ± 4.050 | 0.587 ± 2.326 | -1.076 … 2.251 | 0.7986 (9) | 0.4451 | 1 | True |
| auto-pan | 10 | 297.688 ± 2.597 | 295.932 ± 2.374 | -1.756 ± 0.856 | -2.369 … -1.144 | -6.488 (9) | 0.000113 | 0.00192 | True |
| auto-volume | 10 | 285.843 ± 2.804 | 283.966 ± 2.597 | -1.877 ± 1.583 | -3.010 … -0.744 | -3.749 (9) | 0.004564 | 0.05934 | True |
| auto-width | 10 | 291.732 ± 3.317 | 290.039 ± 2.990 | -1.693 ± 1.779 | -2.965 … -0.421 | -3.01 (9) | 0.01472 | 0.1619 | True |
| auto-phase-mod | 10 | 175.023 ± 1.807 | 173.039 ± 1.703 | -1.984 ± 1.595 | -3.125 … -0.842 | -3.932 (9) | 0.003449 | 0.04829 | True |
| extra-auto-detune | 10 | 574.965 ± 5.508 | 577.104 ± 5.259 | 2.139 ± 5.039 | -1.466 … 5.744 | 1.342 (9) | 0.2124 | 1 | True |
| extra-auto-amp-sustain | 10 | 427.357 ± 4.354 | 433.398 ± 16.143 | 6.042 ± 17.335 | -6.359 … 18.442 | 1.102 (9) | 0.299 | 1 | True |
| extra-auto-osc-volume | 10 | 322.576 ± 4.676 | 318.831 ± 2.651 | -3.745 ± 4.701 | -7.107 … -0.382 | -2.519 (9) | 0.03281 | 0.3281 | True |
| extra-auto-osc-tune | 10 | 331.723 ± 3.761 | 329.703 ± 3.782 | -2.020 ± 4.421 | -5.183 … 1.143 | -1.445 (9) | 0.1824 | 1 | True |

## 波形比較

stress: 12条件、最大絶対誤差 0。時間・位相・振幅の位置合わせは行わない。

[[logs/assets/optimization-12h-2026-11-04/R33-frequency-cache-tuple/stress/absolute-error.png|alt=最大絶対誤差]]

## 再現資料

比較パッチはそれぞれ固定基準27ecc45へ適用する。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R33-frequency-cache-tuple/paired.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R33-frequency-cache-tuple/statistics.md.txt)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R33-frequency-cache-tuple/before.patch)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R33-frequency-cache-tuple/after.patch)
- [stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R33-frequency-cache-tuple/stress/audio.json)
