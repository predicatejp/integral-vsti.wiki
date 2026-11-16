# R48-output-chunks: VST3出力区間と作業領域の再利用を広げる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

VST3の出力作業領域を32→128frameへ広げ、SynthesizerのVoice用32frame作業領域をchunkループ外へ移す。Voice自体は32frame単位を保ち、区間内の呼出しと0初期化を減らす。基点3a8b07d。

## 判断

採用しない。Hardは1.03%有意短縮したが、Sineは3.72%有意に悪化した。残る17ケースは差未検出だった。257サンプル・複数キューの実VST3音声57条件は完全一致し、系列対単発の回帰にも成功した。大きい作業領域による呼出し削減だけでは、軽い音色の利益を確認できなかった。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 実際のVST3 SAMPLE64

19ケース、10ブロック、音声バッファ256サンプル、seed=120462。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R48-output-chunks/paired/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 15.073 ± 0.203 | 15.633 ± 0.056 | 0.560 ± 0.191 | 0.424 … 0.697 | 9.27 (9) | 6.699e-06 | 0.0001206 | True |
| saw-bass | 10 | 38.156 ± 2.932 | 37.304 ± 0.334 | -0.852 ± 2.987 | -2.988 … 1.285 | -0.9018 (9) | 0.3907 | 1 | True |
| triangle-pluck | 10 | 57.607 ± 0.315 | 57.590 ± 0.403 | -0.017 ± 0.496 | -0.372 … 0.338 | -0.1088 (9) | 0.9158 | 1 | True |
| square-lead | 10 | 35.464 ± 0.270 | 35.426 ± 0.349 | -0.038 ± 0.426 | -0.343 … 0.267 | -0.2834 (9) | 0.7833 | 1 | True |
| saw-chords | 10 | 190.366 ± 0.639 | 190.355 ± 1.195 | -0.011 ± 1.157 | -0.838 … 0.817 | -0.02927 (9) | 0.9773 | 1 | True |
| slow-pad | 10 | 284.356 ± 1.326 | 284.128 ± 1.078 | -0.228 ± 0.678 | -0.714 … 0.257 | -1.064 (9) | 0.315 | 1 | True |
| three-osc-keys | 10 | 187.359 ± 0.502 | 187.230 ± 0.536 | -0.129 ± 0.283 | -0.332 … 0.073 | -1.444 (9) | 0.1826 | 1 | True |
| phase-mod-bell | 10 | 88.022 ± 0.522 | 88.498 ± 0.327 | 0.475 ± 0.431 | 0.167 … 0.784 | 3.486 (9) | 0.006877 | 0.11 | True |
| soft-bass | 10 | 45.399 ± 0.515 | 44.938 ± 0.159 | -0.461 ± 0.453 | -0.786 … -0.137 | -3.22 (9) | 0.01049 | 0.1574 | True |
| hard-lead | 10 | 37.764 ± 0.113 | 37.374 ± 0.155 | -0.391 ± 0.116 | -0.474 … -0.308 | -10.64 (9) | 2.132e-06 | 4.05e-05 | True |
| idle-pad | 10 | 2.318 ± 0.066 | 2.426 ± 0.048 | 0.109 ± 0.091 | 0.043 … 0.174 | 3.77 (9) | 0.004413 | 0.07502 | True |
| auto-cutoff | 10 | 249.872 ± 1.205 | 250.858 ± 1.679 | 0.985 ± 2.162 | -0.561 … 2.532 | 1.441 (9) | 0.1834 | 1 | True |
| auto-resonance | 10 | 271.099 ± 1.025 | 272.722 ± 1.459 | 1.623 ± 1.805 | 0.332 … 2.914 | 2.844 (9) | 0.01928 | 0.2699 | True |
| auto-drive | 10 | 497.260 ± 0.938 | 497.572 ± 1.008 | 0.312 ± 1.069 | -0.453 … 1.077 | 0.9229 (9) | 0.3801 | 1 | True |
| auto-mix | 10 | 495.790 ± 2.221 | 497.621 ± 2.800 | 1.831 ± 3.704 | -0.818 … 4.480 | 1.563 (9) | 0.1524 | 1 | True |
| auto-pan | 10 | 283.192 ± 1.645 | 283.173 ± 1.867 | -0.019 ± 2.163 | -1.566 … 1.529 | -0.02752 (9) | 0.9786 | 1 | True |
| auto-volume | 10 | 265.209 ± 1.093 | 266.219 ± 1.447 | 1.009 ± 1.733 | -0.231 … 2.249 | 1.841 (9) | 0.09872 | 1 | True |
| auto-width | 10 | 278.610 ± 3.228 | 279.525 ± 3.814 | 0.916 ± 5.393 | -2.943 … 4.774 | 0.5369 (9) | 0.6044 | 1 | True |
| auto-phase-mod | 10 | 166.300 ± 0.850 | 167.233 ± 0.641 | 0.933 ± 1.135 | 0.121 … 1.745 | 2.599 (9) | 0.02879 | 0.3742 | True |

## 波形比較 audio

57条件、最大絶対誤差0。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/R48-output-chunks/audio/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R48-output-chunks/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R48-output-chunks/audio/audio.json)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R48-output-chunks/before.patch)
- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R48-output-chunks/paired.json)
