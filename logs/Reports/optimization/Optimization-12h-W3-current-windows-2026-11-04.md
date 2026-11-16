# W3-current-windows: 統合版をWindows用DLLで比較する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

固定基準27ecc45と統合候補8c9754dをWindows x86_64 MSVC向けVST3 DLLへビルドし、同じWindows検証ハーネスからIAudioProcessor::processを呼ぶ。Wine 11上で実行し、ステレオSAMPLE64、変更キュー・出力書込み・無音フラグ・ピーク集計を含める。

## 判断

全19ケースで有意短縮した。固定発音10ケースは33.27〜60.42%、連続操作8ケースは25.85〜46.57%、未発音は98.63%短縮した。Sine・Triangle・和音・Hardで50%短縮の目標を超えた。57条件の実DLL出力は最大絶対差5.55112e−17で、float32への換算後は差0だった。18ケースのfingerprintが一致し、Hardの微小差は全サンプル比較で確認した。極端な時間測定値も削除せず、対応差の診断値とともに保存した。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## Windows MSVC VST3・Wine 11・SAMPLE64

19ケース、20ブロック、音声バッファ256サンプル、seed=120472。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/W3-current-windows/performance/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 44.610 ± 8.106 | 17.656 ± 5.768 | -26.954 ± 10.185 | -31.720 … -22.187 | -11.84 (19) | 3.27e-10 | 1.308e-09 | True |
| saw-bass | 20 | 97.563 ± 22.492 | 65.105 ± 0.832 | -32.458 ± 22.366 | -42.925 … -21.990 | -6.49 (19) | 3.223e-06 | 3.223e-06 | True |
| triangle-pluck | 20 | 128.140 ± 1.435 | 62.167 ± 16.518 | -65.973 ± 16.648 | -73.765 … -58.181 | -17.72 (19) | 2.834e-13 | 1.7e-12 | True |
| square-lead | 20 | 71.738 ± 16.558 | 36.765 ± 8.373 | -34.973 ± 8.206 | -38.814 … -31.132 | -19.06 (19) | 7.633e-14 | 5.343e-13 | True |
| saw-chords | 20 | 398.409 ± 4.384 | 191.541 ± 2.474 | -206.867 ± 4.856 | -209.140 … -204.595 | -190.5 (19) | 1.213e-32 | 1.82e-31 | True |
| slow-pad | 20 | 545.892 ± 4.075 | 335.716 ± 27.635 | -210.177 ± 29.058 | -223.776 … -196.577 | -32.35 (19) | 4.441e-18 | 3.553e-17 | True |
| three-osc-keys | 20 | 337.292 ± 2.511 | 196.574 ± 12.961 | -140.719 ± 13.687 | -147.124 … -134.313 | -45.98 (19) | 6.042e-21 | 5.438e-20 | True |
| phase-mod-bell | 20 | 187.568 ± 1.818 | 95.977 ± 25.899 | -91.590 ± 26.314 | -103.906 … -79.275 | -15.57 (19) | 2.865e-12 | 1.432e-11 | True |
| soft-bass | 20 | 121.242 ± 1.070 | 73.666 ± 1.149 | -47.576 ± 1.347 | -48.206 … -46.945 | -157.9 (19) | 4.269e-31 | 5.55e-30 | True |
| hard-lead | 20 | 86.267 ± 19.479 | 39.782 ± 9.125 | -46.485 ± 21.863 | -56.717 … -36.253 | -9.509 (19) | 1.178e-08 | 2.355e-08 | False |
| idle-pad | 20 | 167.041 ± 1.478 | 2.286 ± 0.106 | -164.755 ± 1.491 | -165.453 … -164.057 | -494.2 (19) | 1.66e-40 | 2.988e-39 | True |
| auto-cutoff | 20 | 434.922 ± 3.408 | 232.366 ± 1.916 | -202.556 ± 2.476 | -203.715 … -201.398 | -365.9 (19) | 5.023e-38 | 8.539e-37 | True |
| auto-resonance | 20 | 493.522 ± 3.642 | 265.685 ± 9.693 | -227.838 ± 10.372 | -232.692 … -222.984 | -98.24 (19) | 3.498e-27 | 4.198e-26 | True |
| auto-drive | 20 | 677.899 ± 4.936 | 502.673 ± 4.359 | -175.226 ± 1.446 | -175.903 … -174.549 | -541.8 (19) | 2.894e-41 | 5.498e-40 | True |
| auto-mix | 20 | 679.706 ± 5.297 | 503.382 ± 6.092 | -176.324 ± 4.768 | -178.556 … -174.093 | -165.4 (19) | 1.78e-31 | 2.493e-30 | True |
| auto-pan | 20 | 475.815 ± 3.270 | 268.088 ± 11.524 | -207.727 ± 10.863 | -212.811 … -202.643 | -85.52 (19) | 4.848e-26 | 4.848e-25 | True |
| auto-volume | 20 | 463.482 ± 3.114 | 254.297 ± 10.070 | -209.185 ± 10.483 | -214.091 … -204.279 | -89.24 (19) | 2.163e-26 | 2.379e-25 | True |
| auto-width | 20 | 470.853 ± 5.190 | 260.603 ± 2.434 | -210.250 ± 4.710 | -212.455 … -208.046 | -199.6 (19) | 5.006e-33 | 8.01e-32 | True |
| auto-phase-mod | 20 | 252.511 ± 2.183 | 177.856 ± 28.251 | -74.655 ± 28.766 | -88.118 … -61.192 | -11.61 (19) | 4.542e-10 | 1.363e-09 | True |

## 波形比較 audio

57条件、最大絶対誤差5.55111512e-17。時間・振幅の合わせ込みなし。

[[logs/assets/optimization-12h-2026-11-04/W3-current-windows/audio/absolute-error.png|alt=最大絶対誤差]]

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W3-current-windows/after.patch)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W3-current-windows/audio/audio.json)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W3-current-windows/before.patch)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W3-current-windows/metadata.json)
- [performance.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W3-current-windows/performance.json)
