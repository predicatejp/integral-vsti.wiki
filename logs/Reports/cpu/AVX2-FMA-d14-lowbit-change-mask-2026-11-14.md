# D14：取り除く候補bitを再利用する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：候補走査の可変bitシフトを、既に計算する次のmaskからのXORで省けるか検証する。

比較：`d08-known-automation-mask` → `d14-lowbit-change-mask`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：1短縮・40差未検出。対象のオートメーションに改善がなく、不採用。

有意短縮 1、差未検出 40、有意悪化 0。
変更後の最大ケース平均：264.741 ns／ステレオサンプル。200 ns以下は32/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d14-lowbit-change-mask/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.338 ± 0.103 | 18.492 ± 0.277 | 0.154 ± 0.240 | 2.033 | 9 | 1 | not_detected |
| saw-bass | 36.859 ± 3.556 | 35.687 ± 0.349 | -1.172 ± 3.648 | -1.016 | 9 | 1 | not_detected |
| triangle-pluck | 52.004 ± 0.293 | 52.094 ± 0.356 | 0.090 ± 0.552 | 0.5172 | 9 | 1 | not_detected |
| square-lead | 27.859 ± 0.177 | 27.778 ± 0.595 | -0.081 ± 0.547 | -0.4672 | 9 | 1 | not_detected |
| saw-chords | 149.685 ± 0.490 | 149.246 ± 0.163 | -0.439 ± 0.452 | -3.073 | 9 | 0.5313 | not_detected |
| slow-pad | 228.670 ± 0.257 | 228.533 ± 0.269 | -0.137 ± 0.350 | -1.24 | 9 | 1 | not_detected |
| three-osc-keys | 139.541 ± 0.284 | 140.756 ± 4.224 | 1.215 ± 4.103 | 0.9362 | 9 | 1 | not_detected |
| phase-mod-bell | 141.326 ± 0.292 | 141.022 ± 0.207 | -0.304 ± 0.447 | -2.149 | 9 | 1 | not_detected |
| portamento-lead | 36.743 ± 0.150 | 36.698 ± 0.107 | -0.045 ± 0.133 | -1.077 | 9 | 1 | not_detected |
| soft-bass | 43.622 ± 0.215 | 45.921 ± 4.704 | 2.299 ± 4.614 | 1.575 | 9 | 1 | not_detected |
| hard-lead | 29.946 ± 0.168 | 29.764 ± 0.124 | -0.182 ± 0.122 | -4.717 | 9 | 0.04481 | faster |
| compressor-bass | 45.002 ± 0.295 | 44.951 ± 0.278 | -0.051 ± 0.399 | -0.4032 | 9 | 1 | not_detected |
| compressor-chords | 161.179 ± 1.031 | 160.871 ± 0.368 | -0.308 ± 1.168 | -0.8335 | 9 | 1 | not_detected |
| delay-lead | 31.367 ± 0.959 | 30.958 ± 0.261 | -0.409 ± 1.007 | -1.285 | 9 | 1 | not_detected |
| ping-pong-keys | 145.621 ± 0.632 | 145.107 ± 0.298 | -0.513 ± 0.688 | -2.361 | 9 | 1 | not_detected |
| reverb-pad | 238.624 ± 0.709 | 238.148 ± 0.368 | -0.476 ± 0.846 | -1.779 | 9 | 1 | not_detected |
| chorus-pad | 234.743 ± 0.805 | 234.508 ± 0.426 | -0.235 ± 1.015 | -0.7305 | 9 | 1 | not_detected |
| flanger-lead | 34.230 ± 0.752 | 34.069 ± 0.611 | -0.162 ± 0.958 | -0.5335 | 9 | 1 | not_detected |
| phaser-keys | 163.621 ± 2.679 | 163.666 ± 4.244 | 0.045 ± 5.431 | 0.02591 | 9 | 1 | not_detected |
| eq-keys | 156.557 ± 0.660 | 157.334 ± 3.307 | 0.777 ± 3.402 | 0.7225 | 9 | 1 | not_detected |
| limiter-chords | 150.427 ± 1.591 | 149.501 ± 0.349 | -0.926 ± 1.377 | -2.127 | 9 | 1 | not_detected |
| chain-pad | 254.687 ± 0.824 | 254.336 ± 0.385 | -0.351 ± 0.932 | -1.189 | 9 | 1 | not_detected |
| chain-lead | 63.942 ± 0.356 | 63.711 ± 0.284 | -0.231 ± 0.471 | -1.553 | 9 | 1 | not_detected |
| release-tail | 63.556 ± 0.257 | 63.708 ± 0.607 | 0.153 ± 0.701 | 0.6892 | 9 | 1 | not_detected |
| idle-pad | 3.345 ± 0.054 | 3.383 ± 0.035 | 0.038 ± 0.042 | 2.86 | 9 | 0.7325 | not_detected |
| auto-cutoff | 162.747 ± 1.923 | 163.140 ± 2.748 | 0.393 ± 3.684 | 0.3375 | 9 | 1 | not_detected |
| auto-resonance | 182.715 ± 1.420 | 182.754 ± 1.240 | 0.040 ± 1.981 | 0.06318 | 9 | 1 | not_detected |
| auto-cutoff-amount | 229.847 ± 0.287 | 230.093 ± 0.450 | 0.247 ± 0.580 | 1.346 | 9 | 1 | not_detected |
| auto-drive | 203.567 ± 0.434 | 203.425 ± 0.430 | -0.142 ± 0.629 | -0.7124 | 9 | 1 | not_detected |
| auto-mix | 198.457 ± 0.645 | 199.587 ± 5.234 | 1.130 ± 4.935 | 0.7241 | 9 | 1 | not_detected |
| auto-pan | 184.817 ± 5.960 | 182.849 ± 0.404 | -1.968 ± 5.733 | -1.085 | 9 | 1 | not_detected |
| auto-volume | 165.280 ± 0.806 | 165.193 ± 1.117 | -0.087 ± 1.337 | -0.207 | 9 | 1 | not_detected |
| auto-width | 176.570 ± 0.303 | 179.996 ± 5.905 | 3.426 ± 6.046 | 1.792 | 9 | 1 | not_detected |
| auto-phase-mod | 132.829 ± 0.585 | 133.109 ± 0.471 | 0.280 ± 0.849 | 1.042 | 9 | 1 | not_detected |
| auto-pitch-bend | 79.491 ± 0.409 | 79.516 ± 0.389 | 0.025 ± 0.623 | 0.1258 | 9 | 1 | not_detected |
| auto-eq-frequency | 200.194 ± 0.498 | 199.181 ± 1.182 | -1.013 ± 1.213 | -2.641 | 9 | 1 | not_detected |
| auto-delay-feedback | 52.660 ± 0.346 | 52.759 ± 0.258 | 0.099 ± 0.458 | 0.6847 | 9 | 1 | not_detected |
| auto-reverb-mix | 263.278 ± 1.475 | 264.741 ± 5.164 | 1.463 ± 5.299 | 0.8731 | 9 | 1 | not_detected |
| auto-chorus-depth | 260.159 ± 5.579 | 259.110 ± 1.567 | -1.048 ± 5.981 | -0.5541 | 9 | 1 | not_detected |
| auto-phaser-center | 186.730 ± 6.438 | 184.267 ± 0.323 | -2.462 ± 6.541 | -1.191 | 9 | 1 | not_detected |
| auto-compressor-threshold | 203.791 ± 5.002 | 201.342 ± 0.173 | -2.449 ± 5.054 | -1.532 | 9 | 1 | not_detected |

候補の最下位bitを取り除く既存処理next=pending & (pending−1)から、取り除いたbitをpending ^ nextで得る。可変bitシフト3か所をXORへ置き換え、入力比較・NaN/±0の意味は保持する。APIとStateは変えない。D13の条件選択表現も含め、D08との比較とする。49試験成功。

同じobjdump --no-show-raw-insn方式でcaller全命令を再集計するとD08=889、D13=896、D14=895命令。stackはいずれも760B、可変シフトはD08/D13の4か所からD14の1か所へ減る（残る1か所は呼出し元の候補mask生成）。総命令数だけで性能は判断せず、標準41ケース・10ブロックで比較する。

[ASMと試験](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d14-lowbit-change-mask/preflight.json)、[比較ループ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d14-lowbit-change-mask/comparison-loop.asm)、[D08からの差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d14-lowbit-change-mask/after.patch)。

標準41ケース・10ブロックの結果はhard-leadのみ約0.182 ns短縮し、残る40ケースは差未検出、全410比較の音声は一致した。変更が対象とするオートメーションの改善は確認できないため、追加しない。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d14-lowbit-change-mask/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d14-lowbit-change-mask/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
