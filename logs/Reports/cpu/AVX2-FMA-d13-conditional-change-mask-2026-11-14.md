# D13：比較結果を条件選択でbitへ反映する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：f64比較からXMM→整数転送・AND・可変shiftへ続く依存関係を短くする。

比較：`d08-known-automation-mask` → `d13-conditional-change-mask`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：全41ケースで有意な差を検出せず、不採用。

有意短縮 0、差未検出 41、有意悪化 0。
変更後の最大ケース平均：263.546 ns／ステレオサンプル。200 ns以下は31/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d13-conditional-change-mask/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.246 ± 0.119 | 18.449 ± 0.238 | 0.203 ± 0.289 | 2.227 | 9 | 1 | not_detected |
| saw-bass | 35.737 ± 0.226 | 35.746 ± 0.198 | 0.010 ± 0.330 | 0.09243 | 9 | 1 | not_detected |
| triangle-pluck | 51.932 ± 0.212 | 52.630 ± 2.105 | 0.698 ± 2.161 | 1.021 | 9 | 1 | not_detected |
| square-lead | 27.816 ± 0.257 | 27.783 ± 0.291 | -0.033 ± 0.470 | -0.2219 | 9 | 1 | not_detected |
| saw-chords | 149.536 ± 0.304 | 150.779 ± 4.392 | 1.243 ± 4.365 | 0.9006 | 9 | 1 | not_detected |
| slow-pad | 229.149 ± 0.740 | 228.765 ± 0.512 | -0.384 ± 0.862 | -1.41 | 9 | 1 | not_detected |
| three-osc-keys | 139.391 ± 0.279 | 139.239 ± 0.253 | -0.152 ± 0.352 | -1.367 | 9 | 1 | not_detected |
| phase-mod-bell | 141.212 ± 0.271 | 142.424 ± 3.927 | 1.211 ± 4.018 | 0.9535 | 9 | 1 | not_detected |
| portamento-lead | 36.749 ± 0.158 | 37.098 ± 0.871 | 0.349 ± 0.937 | 1.178 | 9 | 1 | not_detected |
| soft-bass | 43.727 ± 0.293 | 43.594 ± 0.253 | -0.133 ± 0.383 | -1.098 | 9 | 1 | not_detected |
| hard-lead | 30.159 ± 0.644 | 29.828 ± 0.182 | -0.330 ± 0.644 | -1.622 | 9 | 1 | not_detected |
| compressor-bass | 45.918 ± 2.458 | 44.920 ± 0.181 | -0.999 ± 2.580 | -1.224 | 9 | 1 | not_detected |
| compressor-chords | 160.928 ± 0.298 | 160.708 ± 0.293 | -0.220 ± 0.470 | -1.481 | 9 | 1 | not_detected |
| delay-lead | 30.989 ± 0.182 | 31.263 ± 0.563 | 0.274 ± 0.594 | 1.458 | 9 | 1 | not_detected |
| ping-pong-keys | 145.430 ± 0.469 | 145.431 ± 0.940 | 0.000 ± 0.951 | 0.001531 | 9 | 1 | not_detected |
| reverb-pad | 238.602 ± 0.647 | 238.287 ± 0.379 | -0.315 ± 0.768 | -1.297 | 9 | 1 | not_detected |
| chorus-pad | 235.716 ± 3.467 | 234.532 ± 0.304 | -1.184 ± 3.531 | -1.06 | 9 | 1 | not_detected |
| flanger-lead | 34.423 ± 0.954 | 33.846 ± 0.295 | -0.577 ± 0.992 | -1.839 | 9 | 1 | not_detected |
| phaser-keys | 163.829 ± 4.520 | 162.375 ± 0.424 | -1.454 ± 4.566 | -1.007 | 9 | 1 | not_detected |
| eq-keys | 156.078 ± 0.381 | 156.968 ± 2.438 | 0.890 ± 2.396 | 1.175 | 9 | 1 | not_detected |
| limiter-chords | 149.438 ± 0.317 | 149.468 ± 0.281 | 0.031 ± 0.407 | 0.2403 | 9 | 1 | not_detected |
| chain-pad | 255.454 ± 3.869 | 261.560 ± 22.759 | 6.106 ± 23.517 | 0.8211 | 9 | 1 | not_detected |
| chain-lead | 63.995 ± 0.718 | 63.505 ± 0.289 | -0.490 ± 0.829 | -1.868 | 9 | 1 | not_detected |
| release-tail | 63.637 ± 0.317 | 63.611 ± 0.324 | -0.026 ± 0.456 | -0.1768 | 9 | 1 | not_detected |
| idle-pad | 3.436 ± 0.121 | 3.396 ± 0.109 | -0.040 ± 0.146 | -0.8571 | 9 | 1 | not_detected |
| auto-cutoff | 164.069 ± 5.987 | 162.167 ± 0.467 | -1.902 ± 6.096 | -0.9867 | 9 | 1 | not_detected |
| auto-resonance | 182.263 ± 0.271 | 183.898 ± 5.370 | 1.635 ± 5.393 | 0.9585 | 9 | 1 | not_detected |
| auto-cutoff-amount | 230.036 ± 1.062 | 231.590 ± 3.913 | 1.555 ± 4.346 | 1.131 | 9 | 1 | not_detected |
| auto-drive | 204.719 ± 3.401 | 204.946 ± 5.255 | 0.227 ± 6.570 | 0.1092 | 9 | 1 | not_detected |
| auto-mix | 197.928 ± 0.230 | 197.609 ± 0.154 | -0.319 ± 0.284 | -3.544 | 9 | 0.2511 | not_detected |
| auto-pan | 183.873 ± 5.880 | 182.982 ± 0.210 | -0.890 ± 5.807 | -0.4848 | 9 | 1 | not_detected |
| auto-volume | 165.440 ± 1.543 | 164.899 ± 0.330 | -0.541 ± 1.522 | -1.125 | 9 | 1 | not_detected |
| auto-width | 177.137 ± 1.314 | 178.697 ± 2.393 | 1.560 ± 2.940 | 1.678 | 9 | 1 | not_detected |
| auto-phase-mod | 132.455 ± 0.322 | 133.289 ± 0.505 | 0.835 ± 0.676 | 3.903 | 9 | 0.1476 | not_detected |
| auto-pitch-bend | 79.166 ± 0.492 | 79.605 ± 0.345 | 0.439 ± 0.516 | 2.689 | 9 | 0.9688 | not_detected |
| auto-eq-frequency | 201.067 ± 1.687 | 202.158 ± 7.220 | 1.091 ± 7.356 | 0.469 | 9 | 1 | not_detected |
| auto-delay-feedback | 52.624 ± 0.353 | 52.839 ± 0.250 | 0.215 ± 0.393 | 1.733 | 9 | 1 | not_detected |
| auto-reverb-mix | 262.571 ± 0.422 | 263.546 ± 1.447 | 0.975 ± 1.192 | 2.588 | 9 | 1 | not_detected |
| auto-chorus-depth | 258.472 ± 1.172 | 259.475 ± 1.672 | 1.003 ± 2.386 | 1.329 | 9 | 1 | not_detected |
| auto-phaser-center | 184.272 ± 0.402 | 185.044 ± 1.276 | 0.771 ± 1.450 | 1.683 | 9 | 1 | not_detected |
| auto-compressor-threshold | 202.503 ± 0.472 | 201.725 ± 1.172 | -0.778 ± 1.418 | -1.735 | 9 | 1 | not_detected |

D08のu64::from(a != b)によるbit生成を、if a != bでbitを追加する表現へ変更する。本体は+3/−1行で、API・State・ハーネスは同じ。

生成コードでは新しいjumpは増えず、VUCOMISDとCMOVNE/CMOVPへ変わった。bitのshiftが比較より先へ移動し、XMMから整数レジスターへの転送3か所が0になる。NaNを変更、±0を同値とする規則は保持する。callerのstack760Bとstack参照156は同じで、総命令は同じobjdump --no-show-raw-insn方式で889から896へ増える。依存関係の短縮が速度へ反映されるかをD08との標準41ケース・10ブロックで比較する。49テスト成功。

[ASM・試験記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d13-conditional-change-mask/preflight.json)、[比較ループ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d13-conditional-change-mask/comparison-loop.asm)、[変更差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d13-conditional-change-mask/after.patch)。

標準41ケース・10ブロックでは全41ケースが差未検出で、全410比較の音声は一致した。依存関係の変化は実測の短縮へ結び付かなかったため採用しない。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d13-conditional-change-mask/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d13-conditional-change-mask/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
