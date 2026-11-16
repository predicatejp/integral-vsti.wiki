# R59-state-alignment: 音源Stateの先頭をキャッシュライン境界へ揃える

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

SynthesizerStateへrepr(align(64))だけを指定し、32 Voiceを含む確保領域の先頭を64byteへ揃える。配列やVoice内部の配置は維持する。基点693ab23、1行追加。

## 判断

採用しない。有意短縮0、有意悪化はMix+0.57%、Volume+1.00%、Width+0.95%、残る20条件は差未検出。全23条件の出力fingerprintは一致した。Stateは114408→114432byteで24byte増え、alignは8→64となる。配置を強制する利益は示せなかった。

全実装・ケースをブロック内で無作為に実行し、各実行は最低10 msかつシナリオ1周のburn-in、ブロック間は5秒。48 kHz・4秒分生成、準備2秒分。Intel Core i9-14900K CPU 0、Rust 1.99.1、標準設定はopt-level=3・codegen-units=16（コンパイラ比較の変更は上記とmetadataへ記載）。対応差の両側t検定、比較ごとの全ケースへHolm補正α=0.05。差未検出は同等性の証明ではない。

## 標準19＋追加操作4

23ケース、10ブロック、音声バッファ256サンプル、seed=120478。単位ns/frame、±は標準偏差、CIはケース単位95%。

[[logs/assets/optimization-12h-2026-11-04/R59-state-alignment/performance/performance.png|alt=処理時間比と対応差の信頼区間]]

| Case | Blocks | Before mean ± SD | After mean ± SD | Difference mean ± SD | Difference 95% CI | t (df) | p | Holm p | Audio identical |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: | --- |
| sine-mono | 10 | 13.501 ± 0.203 | 13.832 ± 0.191 | 0.331 ± 0.262 | 0.143 … 0.518 | 3.984 (9) | 0.003185 | 0.06051 | True |
| saw-bass | 10 | 35.332 ± 0.190 | 35.270 ± 0.192 | -0.062 ± 0.240 | -0.234 … 0.110 | -0.8159 (9) | 0.4356 | 1 | True |
| triangle-pluck | 10 | 55.971 ± 0.530 | 55.839 ± 0.292 | -0.132 ± 0.317 | -0.358 … 0.095 | -1.317 (9) | 0.2202 | 1 | True |
| square-lead | 10 | 33.683 ± 0.252 | 33.726 ± 0.178 | 0.043 ± 0.348 | -0.206 … 0.292 | 0.3868 (9) | 0.7079 | 1 | True |
| saw-chords | 10 | 187.738 ± 0.401 | 187.722 ± 0.221 | -0.015 ± 0.354 | -0.269 … 0.238 | -0.1377 (9) | 0.8935 | 1 | True |
| slow-pad | 10 | 281.094 ± 0.375 | 282.420 ± 4.254 | 1.326 ± 4.400 | -1.821 … 4.474 | 0.9531 (9) | 0.3654 | 1 | True |
| three-osc-keys | 10 | 184.881 ± 0.517 | 184.965 ± 0.493 | 0.084 ± 0.394 | -0.198 … 0.367 | 0.6776 (9) | 0.5151 | 1 | True |
| phase-mod-bell | 10 | 82.726 ± 0.233 | 82.779 ± 0.104 | 0.053 ± 0.283 | -0.150 … 0.255 | 0.5908 (9) | 0.5692 | 1 | True |
| soft-bass | 10 | 43.187 ± 0.192 | 43.008 ± 0.067 | -0.179 ± 0.146 | -0.283 … -0.075 | -3.887 (9) | 0.00369 | 0.06642 | True |
| hard-lead | 10 | 35.800 ± 0.028 | 35.786 ± 0.059 | -0.014 ± 0.063 | -0.059 … 0.031 | -0.7081 (9) | 0.4968 | 1 | True |
| idle-pad | 10 | 0.967 ± 0.005 | 0.960 ± 0.003 | -0.007 ± 0.005 | -0.010 … -0.003 | -4.127 (9) | 0.00257 | 0.05139 | True |
| auto-cutoff | 10 | 220.866 ± 1.797 | 221.328 ± 1.554 | 0.462 ± 2.361 | -1.227 … 2.151 | 0.6183 (9) | 0.5517 | 1 | True |
| auto-resonance | 10 | 238.697 ± 0.335 | 240.039 ± 1.579 | 1.343 ± 1.654 | 0.159 … 2.526 | 2.567 (9) | 0.03035 | 0.3339 | True |
| auto-drive | 10 | 460.823 ± 1.762 | 462.847 ± 0.803 | 2.023 ± 1.899 | 0.665 … 3.382 | 3.37 (9) | 0.00826 | 0.1239 | True |
| auto-mix | 10 | 458.445 ± 0.426 | 461.071 ± 0.591 | 2.626 ± 0.875 | 2.000 … 3.252 | 9.49 (9) | 5.522e-06 | 0.0001215 | True |
| auto-pan | 10 | 249.609 ± 0.416 | 253.996 ± 4.074 | 4.387 ± 4.240 | 1.354 … 7.420 | 3.272 (9) | 0.00965 | 0.1351 | True |
| auto-volume | 10 | 235.377 ± 0.427 | 237.730 ± 0.905 | 2.353 ± 0.648 | 1.890 … 2.816 | 11.49 (9) | 1.114e-06 | 2.562e-05 | True |
| auto-width | 10 | 241.992 ± 1.223 | 244.290 ± 0.462 | 2.298 ± 1.370 | 1.318 … 3.278 | 5.302 (9) | 0.0004924 | 0.01034 | True |
| auto-phase-mod | 10 | 150.325 ± 0.418 | 151.063 ± 0.487 | 0.738 ± 0.638 | 0.282 … 1.194 | 3.662 (9) | 0.005217 | 0.08869 | True |
| extra-auto-detune | 10 | 493.165 ± 4.696 | 498.550 ± 5.878 | 5.385 ± 6.406 | 0.803 … 9.968 | 2.658 (9) | 0.02611 | 0.3133 | True |
| extra-auto-amp-sustain | 10 | 361.152 ± 4.191 | 364.393 ± 2.924 | 3.241 ± 6.055 | -1.090 … 7.573 | 1.693 (9) | 0.1247 | 1 | True |
| extra-auto-osc-volume | 10 | 263.984 ± 1.205 | 265.825 ± 1.624 | 1.840 ± 2.023 | 0.393 … 3.288 | 2.876 (9) | 0.01829 | 0.2377 | True |
| extra-auto-osc-tune | 10 | 292.971 ± 1.105 | 295.510 ± 1.742 | 2.539 ± 2.305 | 0.890 … 4.188 | 3.483 (9) | 0.006903 | 0.1105 | True |

## 生データ・再現資料

ソースパッチは固定基準27ecc45との差分。ビルド・測定条件はmetadataとJSONに記録する。

- [after.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R59-state-alignment/after.patch)
- [before.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R59-state-alignment/before.patch)
- [performance.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R59-state-alignment/performance.json)
- [state-sizes.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R59-state-alignment/state-sizes.json)
