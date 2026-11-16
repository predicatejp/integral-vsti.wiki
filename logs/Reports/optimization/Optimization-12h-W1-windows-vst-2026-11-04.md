# W1: Windows MSVC版の実VST3呼び出し

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と方法

Linux向けのDSP直接呼び出しで得た改善が、Windows ABI・MSVCターゲットのコード生成と、VST3の処理経路を通っても得られるか確認する。固定基準27ecc45と統合候補b82bbb1をWindows x86_64のVST3 DLLへコンパイルし、同じWindows用の検証ハーネスからIAudioProcessor::processを呼ぶ。

Rust 1.99.1、release・panic=abort、MSVC CRT、LLVM 19 lld-linkで生成した。WineHQ 11.0.0.0~bookworm-1上で実行し、Intel Core i9-14900KのCPU 0へ固定した。Wineプロセスが起動元のCPU affinityを継承することは、別の短い検証でWindows APIのmaskとLinuxのCpus_allowed_listを照合した。

48 kHz、256サンプル、float64ステレオ。標準19音色・操作ケースの各実行で4秒分の音声を生成し、2秒分の準備と最低1周・10 ms以上のburn-inを行った。20ブロック、ブロック間5秒、seed=120435。各ブロックで変更前後と全ケースを無作為に並べ、対応のある両側t検定・Holm補正（19ケース、α=0.05）で評価した。オートメーションは1ブロックの末尾に1点を渡す。

## 結果

全19ケースで有意に短縮した。固定の発音では10.52〜39.46%、連続操作では17.13〜34.17%、未発音では97.47%短縮した。Windows用バイナリでも改善を確認でき、発音中の50%短縮には引き続き処理系列化とADAA計算を評価する。

[[logs/assets/optimization-12h-2026-11-04/W1-windows-vst/performance.png|alt=Windows VST3処理時間の比較と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 20 | 42.223 ± 0.378 | 25.561 ± 0.477 | -16.662 ± 0.543 | -16.916 … -16.407 | -137.1 (19) | 6.25e-30 | 6.875e-29 | False |
| saw-bass | 20 | 95.421 ± 18.059 | 77.008 ± 19.111 | -18.413 ± 27.137 | -31.114 … -5.712 | -3.034 (19) | 0.006821 | 0.01094 | False |
| triangle-pluck | 20 | 127.203 ± 0.763 | 84.019 ± 0.614 | -43.184 ± 0.913 | -43.611 … -42.756 | -211.5 (19) | 1.662e-33 | 2.327e-32 | False |
| square-lead | 20 | 67.693 ± 0.963 | 50.283 ± 0.423 | -17.410 ± 1.122 | -17.934 … -16.885 | -69.42 (19) | 2.518e-24 | 1.259e-23 | False |
| saw-chords | 20 | 395.693 ± 2.658 | 280.886 ± 0.947 | -114.807 ± 2.998 | -116.210 … -113.404 | -171.3 (19) | 9.183e-32 | 1.102e-30 | False |
| slow-pad | 20 | 540.436 ± 0.758 | 416.642 ± 1.356 | -123.794 ± 1.516 | -124.503 … -123.084 | -365.2 (19) | 5.199e-38 | 8.839e-37 | False |
| three-osc-keys | 20 | 335.612 ± 2.261 | 257.644 ± 2.095 | -77.968 ± 3.138 | -79.437 … -76.500 | -111.1 (19) | 3.375e-28 | 2.363e-27 | False |
| phase-mod-bell | 20 | 187.466 ± 5.214 | 157.466 ± 0.737 | -30.000 ± 5.390 | -32.523 … -27.477 | -24.89 (19) | 5.775e-16 | 2.31e-15 | False |
| soft-bass | 20 | 120.457 ± 0.547 | 107.790 ± 18.305 | -12.667 ± 18.077 | -21.127 … -4.207 | -3.134 (19) | 0.005468 | 0.01094 | False |
| hard-lead | 20 | 85.340 ± 18.988 | 67.173 ± 0.702 | -18.167 ± 18.914 | -27.018 … -9.315 | -4.295 (19) | 0.0003904 | 0.001171 | False |
| idle-pad | 20 | 165.805 ± 0.793 | 4.202 ± 0.155 | -161.604 ± 0.791 | -161.974 … -161.233 | -913.1 (19) | 1.429e-45 | 2.716e-44 | True |
| auto-cutoff | 20 | 431.522 ± 1.146 | 296.265 ± 0.766 | -135.257 ± 1.141 | -135.791 … -134.723 | -529.9 (19) | 4.411e-41 | 7.94e-40 | False |
| auto-resonance | 20 | 491.008 ± 1.673 | 323.237 ± 3.255 | -167.771 ± 3.354 | -169.341 … -166.202 | -223.7 (19) | 5.747e-34 | 8.621e-33 | False |
| auto-drive | 20 | 676.022 ± 6.552 | 559.498 ± 2.963 | -116.524 ± 7.177 | -119.883 … -113.165 | -72.61 (19) | 1.076e-24 | 6.454e-24 | False |
| auto-mix | 20 | 676.048 ± 3.209 | 560.208 ± 2.895 | -115.840 ± 3.820 | -117.628 … -114.052 | -135.6 (19) | 7.71e-30 | 7.71e-29 | False |
| auto-pan | 20 | 475.427 ± 5.195 | 330.340 ± 0.986 | -145.086 ± 5.246 | -147.542 … -142.631 | -123.7 (19) | 4.426e-29 | 3.541e-28 | False |
| auto-volume | 20 | 461.005 ± 0.768 | 315.509 ± 3.056 | -145.496 ± 3.297 | -147.039 … -143.953 | -197.4 (19) | 6.215e-33 | 8.079e-32 | False |
| auto-width | 20 | 467.922 ± 2.229 | 326.061 ± 1.015 | -141.861 ± 2.236 | -142.908 … -140.815 | -283.7 (19) | 6.292e-36 | 1.007e-34 | False |
| auto-phase-mod | 20 | 251.714 ± 1.798 | 191.157 ± 1.017 | -60.557 ± 2.004 | -61.495 … -59.619 | -135.2 (19) | 8.21e-30 | 7.71e-29 | False |

## 波形

Windows用DLLの実出力を44.1/48/96 kHzの57条件で比較した。時間・位相・振幅の合わせ込みは行わない。最大絶対差は3.24697×10⁻¹⁰、float32へ換算した差は最大5.96046×10⁻⁸で、この57条件は両形式とも0.001未満だった。

[[logs/assets/optimization-12h-2026-11-04/W1-windows-vst/audio/absolute-error.png|alt=Windows版の最大絶対誤差]]

[[logs/assets/optimization-12h-2026-11-04/W1-windows-vst/audio/absolute-error-f32.png|alt=float32変換後の最大絶対誤差]]

## 再現資料

差分パッチは27ecc45へ適用する。DLLはREADMEのWindowsクロスビルド手順で生成し、同じMSVCターゲット・opt-level=3・panic=abort・codegen-units=16で検証ハーネスをコンパイルする。`SAMPLE_VSTI_BENCH_LIB`へDLLのパスを渡し、`standard.exe 48000 256 4 CASE 10`で1回の測定を行う。Wine上ではWindowsから見えるDLLパスを使う。乱数化した全実行順・測定時刻・生値・検定量はpaired.jsonへ保存した。

- [paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W1-windows-vst/paired.json)
- [metadata.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W1-windows-vst/metadata.json)
- [statistics.md](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W1-windows-vst/statistics.md.txt)
- [audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W1-windows-vst/audio/audio.json)
- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W1-windows-vst/after.patch)
- [standard.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W1-windows-vst/standard.rs)
- [affinity.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W1-windows-vst/affinity.rs)
- [affinity-check.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/W1-windows-vst/affinity-check.json)
