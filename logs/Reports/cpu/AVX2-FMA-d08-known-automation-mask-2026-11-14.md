# D08：既知の変更候補から数値差分を確定する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：VSTが持つautomation項目をSynthへ伝えず、全134値を毎sample再走査している。

比較：`d07-borrowed-parameters` → `d08-known-automation-mask`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：15短縮・26差未検出・悪化0、全音声一致。実製品で既に持つ候補indexを再利用する変更をC03および最適化候補4736ce6へ採用した。

有意短縮 15、差未検出 26、有意悪化 0。
変更後の最大ケース平均：264.276 ns／ステレオサンプル。200 ns以下は31/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d08-known-automation-mask/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.389 ± 0.168 | 18.389 ± 0.171 | -0.000 ± 0.157 | -0.009848 | 9 | 1 | not_detected |
| saw-bass | 36.854 ± 3.604 | 35.841 ± 0.270 | -1.013 ± 3.421 | -0.9363 | 9 | 1 | not_detected |
| triangle-pluck | 51.977 ± 0.301 | 52.088 ± 0.349 | 0.111 ± 0.523 | 0.6702 | 9 | 1 | not_detected |
| square-lead | 27.729 ± 0.127 | 27.913 ± 0.244 | 0.184 ± 0.302 | 1.932 | 9 | 1 | not_detected |
| saw-chords | 149.620 ± 0.238 | 151.327 ± 4.368 | 1.707 ± 4.349 | 1.241 | 9 | 1 | not_detected |
| slow-pad | 228.763 ± 0.411 | 228.899 ± 0.259 | 0.136 ± 0.465 | 0.9259 | 9 | 1 | not_detected |
| three-osc-keys | 139.784 ± 0.789 | 139.622 ± 0.205 | -0.162 ± 0.800 | -0.6391 | 9 | 1 | not_detected |
| phase-mod-bell | 141.391 ± 0.326 | 141.338 ± 0.244 | -0.053 ± 0.340 | -0.4892 | 9 | 1 | not_detected |
| portamento-lead | 36.963 ± 0.303 | 36.957 ± 0.529 | -0.006 ± 0.515 | -0.03574 | 9 | 1 | not_detected |
| soft-bass | 43.762 ± 0.185 | 44.795 ± 3.405 | 1.034 ± 3.453 | 0.9465 | 9 | 1 | not_detected |
| hard-lead | 29.986 ± 0.219 | 30.073 ± 0.258 | 0.088 ± 0.394 | 0.7031 | 9 | 1 | not_detected |
| compressor-bass | 45.104 ± 0.289 | 45.632 ± 2.102 | 0.528 ± 2.263 | 0.7372 | 9 | 1 | not_detected |
| compressor-chords | 161.048 ± 0.396 | 161.254 ± 0.436 | 0.205 ± 0.565 | 1.148 | 9 | 1 | not_detected |
| delay-lead | 31.015 ± 0.103 | 31.101 ± 0.230 | 0.086 ± 0.245 | 1.11 | 9 | 1 | not_detected |
| ping-pong-keys | 145.421 ± 0.350 | 145.484 ± 0.728 | 0.063 ± 0.826 | 0.2408 | 9 | 1 | not_detected |
| reverb-pad | 238.546 ± 0.589 | 238.736 ± 0.710 | 0.190 ± 0.753 | 0.7988 | 9 | 1 | not_detected |
| chorus-pad | 234.830 ± 0.561 | 234.798 ± 0.214 | -0.032 ± 0.603 | -0.1664 | 9 | 1 | not_detected |
| flanger-lead | 33.991 ± 0.079 | 33.980 ± 0.204 | -0.011 ± 0.220 | -0.1592 | 9 | 1 | not_detected |
| phaser-keys | 162.477 ± 0.553 | 163.330 ± 2.060 | 0.853 ± 2.206 | 1.223 | 9 | 1 | not_detected |
| eq-keys | 156.127 ± 0.260 | 156.458 ± 0.456 | 0.331 ± 0.481 | 2.177 | 9 | 1 | not_detected |
| limiter-chords | 149.982 ± 1.651 | 150.815 ± 1.707 | 0.833 ± 1.436 | 1.835 | 9 | 1 | not_detected |
| chain-pad | 254.435 ± 0.224 | 255.812 ± 2.534 | 1.377 ± 2.506 | 1.738 | 9 | 1 | not_detected |
| chain-lead | 64.111 ± 0.761 | 64.061 ± 0.454 | -0.050 ± 0.534 | -0.2983 | 9 | 1 | not_detected |
| release-tail | 63.797 ± 0.360 | 63.651 ± 0.245 | -0.146 ± 0.402 | -1.146 | 9 | 1 | not_detected |
| idle-pad | 3.406 ± 0.133 | 3.344 ± 0.096 | -0.062 ± 0.153 | -1.284 | 9 | 1 | not_detected |
| auto-cutoff | 177.350 ± 1.032 | 162.096 ± 0.232 | -15.254 ± 1.069 | -45.14 | 9 | 2.314e-10 | faster |
| auto-resonance | 197.828 ± 0.312 | 182.229 ± 0.211 | -15.599 ± 0.271 | -181.8 | 9 | 9.626e-16 | faster |
| auto-cutoff-amount | 247.956 ± 5.694 | 230.486 ± 1.255 | -17.471 ± 4.716 | -11.72 | 9 | 3.022e-05 | faster |
| auto-drive | 219.481 ± 1.356 | 204.082 ± 1.100 | -15.399 ± 1.950 | -24.97 | 9 | 4.447e-08 | faster |
| auto-mix | 215.985 ± 5.323 | 198.163 ± 0.402 | -17.822 ± 5.236 | -10.76 | 9 | 5.997e-05 | faster |
| auto-pan | 200.894 ± 6.917 | 182.547 ± 1.090 | -18.346 ± 7.191 | -8.068 | 9 | 0.0006204 | faster |
| auto-volume | 181.445 ± 3.886 | 165.652 ± 1.270 | -15.793 ± 4.160 | -12.01 | 9 | 2.531e-05 | faster |
| auto-width | 192.453 ± 0.370 | 177.016 ± 1.124 | -15.437 ± 1.022 | -47.75 | 9 | 1.436e-10 | faster |
| auto-phase-mod | 146.920 ± 2.255 | 132.501 ± 0.247 | -14.418 ± 2.182 | -20.89 | 9 | 2.1e-07 | faster |
| auto-pitch-bend | 79.521 ± 0.496 | 79.841 ± 2.501 | 0.320 ± 2.463 | 0.4111 | 9 | 1 | not_detected |
| auto-eq-frequency | 213.379 ± 0.466 | 202.563 ± 6.066 | -10.816 ± 6.100 | -5.607 | 9 | 0.009275 | faster |
| auto-delay-feedback | 67.859 ± 0.386 | 52.506 ± 0.369 | -15.353 ± 0.639 | -76.03 | 9 | 2.326e-12 | faster |
| auto-reverb-mix | 278.963 ± 4.735 | 264.276 ± 2.770 | -14.687 ± 6.106 | -7.606 | 9 | 0.0009587 | faster |
| auto-chorus-depth | 272.173 ± 1.468 | 260.096 ± 6.882 | -12.078 ± 7.202 | -5.304 | 9 | 0.01327 | faster |
| auto-phaser-center | 200.001 ± 0.302 | 184.304 ± 0.295 | -15.697 ± 0.325 | -152.7 | 9 | 4.517e-15 | faster |
| auto-compressor-threshold | 218.135 ± 0.537 | 202.095 ± 0.674 | -16.040 ± 0.938 | -54.1 | 9 | 4.815e-11 | faster |

VST3の処理側が既に持つ変更候補maskをSynthesizerへ渡し、その候補内だけ実際の数値差を確定する。新しい状態を追加せず、共通の設定適用処理へ渡す。候補外は既存値から変わらないという内部契約とし、初期設定・ブロック先頭・Program読込みは全134項目比較を継続する。ProgramとPitchを処理する順序は同じ。

比較はD07参照API版に対する単独変更。標準ハーネスも既存automation.parameterから候補maskを組み立てる。これは製品側にもある情報であり、音色・ノート・変更時刻・サンプル数は変えない。引数情報の違いをharness差分として記録する。

Synth 22・Parameters 17・Effects 10の49テスト、および製品releaseによる既存VST3 ABI（100 instances、float32/64、Program/Pitch・通常設定の同位置/別位置変更）を通過。追加試験では全134位置と3word跨ぎの複数変更、Poly拡大、ノート、変更のない呼出しの音声を全項目比較と照合した。候補内のNaN/±0比較は全比較と一致する。

生成ASMでは既知候補の判定が呼出し側へ展開され、毎sampleの経路は全配列比較用set_parametersを通らずapply_parametersへ進む。全比較入口は初期設定に残る。

[検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d08-known-automation-mask/preflight.json)、[実装差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d08-known-automation-mask/after.patch)、[共通ハーネスのAPI適応差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d08-known-automation-mask/harness.patch)。

D07比でautomationの平均時間が約11〜18ns短縮。Cutoff −15.254ns、Amount −17.471ns、Mix −17.822ns、Reverb Mix −14.687ns、Chorus Depth −12.078ns。

恒久比較用に、同じ標準ハーネスの2呼出し位置だけをowned_parameter_apiで型適応する。製品に旧API分岐は置かず、各側のcfgと実コンパイル引数をmetadataへ記録する。同一ハーネスを旧mainと新実装へ適用した41音声照合が全一致し、既存Python検査8件も通過した。[型adapter差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d08-known-automation-mask/benchmark-adapter.patch)、[同一ハーネス検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d08-known-automation-mask/benchmark-adapter-check.json)。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d08-known-automation-mask/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d08-known-automation-mask/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
