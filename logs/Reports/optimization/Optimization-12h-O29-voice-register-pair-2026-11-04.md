# O29: Voice内部のステレオ戻り値をレジスターで渡す

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と方法

Voiceの1サンプル生成は、戻り値の配列 `[f64; 2]` を呼出し元のバッファへ書き、Synthesizerが読み戻して加算している。公開入口をinlineの配列wrapperとして保ち、内部にinline(never)の `(f64, f64)` 戻り値を設けた。Rust内部ABIはLinux・WindowsともXMM0/XMM1で左右を返す命令列になった。VST3の公開ABIを変更する操作ではない。

ただし単純なtuple化では、関数末尾のEnvelope更新2回のcallを跨いで出力を保存するため、Voice自身のstackへのstore/loadが残った。そこで当該sampleのamplitude・cutoff level・activeを取り出した直後に両Envelopeを更新し、その値でOscillator・Filterを処理した。各Envelope自身は生成→更新の順序を守る。Filterの出力が最終処理になり、出力をstackへ戻さずXMMレジスターからreturnできた。更新順序は共通の1サンプル本体で変更したため、準備済みの系列経路にも適用される。

## 精度と状態

3種類のPhaseモード×40区間について、初期乱数seedを固定した一時的な検証環境で、全DSP Stateの各フィールドをDebug表現へ展開して比較した。未初期化paddingを読む操作は行わず、120区間の値は完全一致した。Noise・Mod・各Clipper・ノートの重なり・stop・再発音・可変長区間を含む。69標準/control条件と9可変長条件も、最終音声がf64/f32とも数値として全サンプル一致した。109テストとClippyが成功した。

## 性能

比較元は0f73c89。Intel Core i9-14900K、CPU0固定、Rust 1.99.1、48 kHz・256 frames・4秒分生成。23ケース×10ブロックで変更前後を無作為順に実行し、各実行10 ms以上burn-in、ブロック間5秒。対応のある両側t検定と全23ケースのHolm補正。±は標準偏差。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 16.314 ± 0.101 | 16.058 ± 0.162 | -0.257 ± 0.217 | -1.57% | -3.732 (9) | 0.0468 |
| saw-bass | 35.365 ± 0.199 | 33.486 ± 0.085 | -1.879 ± 0.204 | -5.31% | -29.073 (9) | 5.914e-09 |
| triangle-pluck | 56.162 ± 0.361 | 57.071 ± 1.168 | 0.909 ± 1.166 | +1.62% | 2.466 (9) | 0.2506 |
| square-lead | 33.801 ± 0.071 | 34.825 ± 0.095 | 1.024 ± 0.085 | +3.03% | 38.036 (9) | 6.257e-10 |
| saw-chords | 188.256 ± 0.533 | 191.923 ± 2.107 | 3.667 ± 2.220 | +1.95% | 5.223 (9) | 0.006563 |
| slow-pad | 282.384 ± 0.479 | 283.071 ± 2.581 | 0.687 ± 2.653 | +0.24% | 0.819 (9) | 1 |
| three-osc-keys | 185.275 ± 0.182 | 187.532 ± 0.124 | 2.257 ± 0.154 | +1.22% | 46.233 (9) | 1.193e-10 |
| phase-mod-bell | 113.043 ± 0.328 | 111.933 ± 0.272 | -1.110 ± 0.483 | -0.98% | -7.275 (9) | 0.0006562 |
| soft-bass | 44.755 ± 0.077 | 43.040 ± 0.059 | -1.716 ± 0.129 | -3.83% | -41.931 (9) | 2.738e-10 |
| hard-lead | 39.476 ± 0.078 | 40.477 ± 0.049 | 1.001 ± 0.091 | +2.54% | 34.855 (9) | 1.301e-09 |
| idle-pad | 0.970 ± 0.010 | 0.966 ± 0.010 | -0.004 ± 0.014 | -0.43% | -0.941 (9) | 1 |
| auto-cutoff | 243.696 ± 1.672 | 245.756 ± 0.195 | 2.060 ± 1.706 | +0.85% | 3.819 (9) | 0.04505 |
| auto-resonance | 265.986 ± 9.476 | 263.879 ± 1.118 | -2.106 ± 9.689 | -0.79% | -0.687 (9) | 1 |
| auto-drive | 487.045 ± 0.662 | 495.725 ± 2.738 | 8.680 ± 2.831 | +1.78% | 9.695 (9) | 7.337e-05 |
| auto-mix | 486.164 ± 0.548 | 493.494 ± 0.662 | 7.330 ± 0.679 | +1.51% | 34.135 (9) | 1.49e-09 |
| auto-pan | 272.533 ± 1.872 | 275.324 ± 2.111 | 2.791 ± 2.789 | +1.02% | 3.165 (9) | 0.1031 |
| auto-volume | 258.834 ± 0.451 | 261.887 ± 0.584 | 3.053 ± 0.864 | +1.18% | 11.170 (9) | 2.404e-05 |
| auto-width | 267.666 ± 2.952 | 268.853 ± 2.265 | 1.187 ± 4.020 | +0.44% | 0.934 (9) | 1 |
| auto-phase-mod | 162.729 ± 2.220 | 162.159 ± 0.529 | -0.570 ± 2.236 | -0.35% | -0.807 (9) | 1 |
| extra-auto-detune | 536.692 ± 1.180 | 538.339 ± 1.406 | 1.647 ± 1.799 | +0.31% | 2.894 (9) | 0.1422 |
| extra-auto-amp-sustain | 396.989 ± 1.462 | 402.400 ± 1.474 | 5.411 ± 2.623 | +1.36% | 6.523 (9) | 0.00141 |
| extra-auto-osc-volume | 293.085 ± 0.504 | 295.016 ± 0.786 | 1.931 ± 0.629 | +0.66% | 9.706 (9) | 7.337e-05 |
| extra-auto-osc-tune | 305.169 ± 3.635 | 305.721 ± 1.079 | 0.553 ± 4.217 | +0.18% | 0.414 (9) | 1 |

[[logs/assets/optimization-12h-2026-11-04/O29-voice-register-pair/voice-pair-reorder.png|alt=ステレオtuple戻り値と更新順序]]

Sawは5.31%、Softは3.83%短縮した一方、Squareは3.03%、Hardは2.54%、chordsは1.95%、Drive自動化は1.78%悪化するなど10ケースで悪化が生じた。レジスター戻り値への変更だけでは全体の改善にならず、この構成は採用しない。

[全測定と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O29-voice-register-pair/voice-pair-reorder.json) / [測定ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O29-voice-register-pair/voice-pair-reorder.patch) / [tuple化だけの差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O29-voice-register-pair/voice-pair-only.patch) / [全State比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O29-voice-register-pair/voice-pair-state.json) / [69条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O29-voice-register-pair/voice-pair-reorder-standard/audio.json) / [9境界条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O29-voice-register-pair/voice-pair-reorder-stress/audio.json) / [Linux命令](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O29-voice-register-pair/voice-pair-reorder-after-voice.asm) / [Windows命令](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O29-voice-register-pair/voice-pair-reorder-windows-after.asm)
