# D10：設定代入と変更判定を一度で行う

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

改善すべき課題：D08はVSTで値を書き換えた後に同じ候補を再走査し、適用済み設定との比較をやり直している。

比較：`d08-known-automation-mask` → `d10-confirmed-automation-mask`。基準mainは`ba12d024181de0270be8b067b2f3d8b894181ebf`。
48,000 Hz、256 samples/block、10測定ブロック。Intel Core i9-14900K、Linux CPU 0。
各実行は準備音声2秒、演奏1周以上かつ実時間10ms以上のburn-in後に音声4秒分を生成する。ブロック内の前後×ケースを無作為化し、ブロック間5秒休止する。
時間差は同じブロック内で対応付け、両側t検定と選択ケース全体のHolm補正（5%）を用いる。図の区間はケースごとの未補正95%信頼区間。差未検出は同等を意味しない。

判定：1短縮・33差未検出・7悪化。不採用としD08を維持する。

有意短縮 1、差未検出 33、有意悪化 7。
変更後の最大ケース平均：267.730 ns／ステレオサンプル。200 ns以下は30/41ケース。

![生成時間と対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/performance.svg)

| ケース | 前 平均±SD ns | 後 平均±SD ns | 対応差 平均±SD ns | t | df | Holm p | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 18.495 ± 0.569 | 18.388 ± 0.277 | -0.106 ± 0.643 | -0.5219 | 9 | 1 | not_detected |
| saw-bass | 35.967 ± 0.272 | 35.705 ± 0.280 | -0.262 ± 0.361 | -2.298 | 9 | 1 | not_detected |
| triangle-pluck | 52.028 ± 0.374 | 51.892 ± 0.239 | -0.136 ± 0.499 | -0.862 | 9 | 1 | not_detected |
| square-lead | 27.736 ± 0.169 | 27.726 ± 0.172 | -0.010 ± 0.229 | -0.14 | 9 | 1 | not_detected |
| saw-chords | 150.094 ± 1.747 | 149.935 ± 0.467 | -0.159 ± 1.803 | -0.2788 | 9 | 1 | not_detected |
| slow-pad | 230.585 ± 3.799 | 229.635 ± 3.558 | -0.950 ± 5.757 | -0.5215 | 9 | 1 | not_detected |
| three-osc-keys | 139.502 ± 0.356 | 141.228 ± 4.488 | 1.727 ± 4.537 | 1.203 | 9 | 1 | not_detected |
| phase-mod-bell | 141.439 ± 0.510 | 141.346 ± 0.395 | -0.093 ± 0.758 | -0.3878 | 9 | 1 | not_detected |
| portamento-lead | 36.775 ± 0.185 | 36.746 ± 0.245 | -0.029 ± 0.362 | -0.2559 | 9 | 1 | not_detected |
| soft-bass | 43.752 ± 0.283 | 43.614 ± 0.154 | -0.138 ± 0.344 | -1.272 | 9 | 1 | not_detected |
| hard-lead | 29.955 ± 0.220 | 30.030 ± 0.237 | 0.075 ± 0.335 | 0.705 | 9 | 1 | not_detected |
| compressor-bass | 44.959 ± 0.224 | 44.955 ± 0.317 | -0.005 ± 0.263 | -0.05517 | 9 | 1 | not_detected |
| compressor-chords | 161.065 ± 0.378 | 161.247 ± 0.244 | 0.182 ± 0.334 | 1.727 | 9 | 1 | not_detected |
| delay-lead | 31.179 ± 0.458 | 31.024 ± 0.167 | -0.156 ± 0.411 | -1.2 | 9 | 1 | not_detected |
| ping-pong-keys | 145.447 ± 0.369 | 145.216 ± 0.418 | -0.230 ± 0.603 | -1.209 | 9 | 1 | not_detected |
| reverb-pad | 238.943 ± 1.771 | 239.988 ± 5.880 | 1.046 ± 6.460 | 0.5118 | 9 | 1 | not_detected |
| chorus-pad | 234.694 ± 0.244 | 234.440 ± 0.421 | -0.254 ± 0.511 | -1.576 | 9 | 1 | not_detected |
| flanger-lead | 34.055 ± 0.152 | 33.905 ± 0.184 | -0.150 ± 0.285 | -1.66 | 9 | 1 | not_detected |
| phaser-keys | 162.468 ± 0.257 | 164.172 ± 2.960 | 1.704 ± 2.911 | 1.851 | 9 | 1 | not_detected |
| eq-keys | 158.896 ± 5.589 | 156.727 ± 0.751 | -2.170 ± 5.718 | -1.2 | 9 | 1 | not_detected |
| limiter-chords | 151.280 ± 5.060 | 149.946 ± 0.213 | -1.335 ± 5.105 | -0.8267 | 9 | 1 | not_detected |
| chain-pad | 256.020 ± 3.307 | 254.498 ± 0.743 | -1.522 ± 3.291 | -1.463 | 9 | 1 | not_detected |
| chain-lead | 64.368 ± 1.600 | 64.040 ± 1.277 | -0.328 ± 2.132 | -0.487 | 9 | 1 | not_detected |
| release-tail | 63.637 ± 0.229 | 63.434 ± 0.282 | -0.203 ± 0.372 | -1.723 | 9 | 1 | not_detected |
| idle-pad | 3.401 ± 0.097 | 3.363 ± 0.081 | -0.038 ± 0.047 | -2.544 | 9 | 0.9453 | not_detected |
| auto-cutoff | 165.944 ± 5.783 | 163.679 ± 0.491 | -2.265 ± 5.990 | -1.196 | 9 | 1 | not_detected |
| auto-resonance | 182.212 ± 0.469 | 184.895 ± 0.395 | 2.683 ± 0.783 | 10.83 | 9 | 6.783e-05 | slower |
| auto-cutoff-amount | 230.910 ± 2.510 | 233.477 ± 4.339 | 2.567 ± 5.360 | 1.514 | 9 | 1 | not_detected |
| auto-drive | 204.116 ± 0.690 | 205.945 ± 0.554 | 1.828 ± 0.735 | 7.865 | 9 | 0.0009128 | slower |
| auto-mix | 197.895 ± 0.240 | 201.298 ± 0.880 | 3.402 ± 0.982 | 10.96 | 9 | 6.491e-05 | slower |
| auto-pan | 186.917 ± 8.745 | 184.165 ± 0.299 | -2.752 ± 8.661 | -1.005 | 9 | 1 | not_detected |
| auto-volume | 165.083 ± 0.311 | 166.911 ± 0.306 | 1.828 ± 0.529 | 10.94 | 9 | 6.491e-05 | slower |
| auto-width | 176.908 ± 0.734 | 179.535 ± 1.329 | 2.627 ± 1.709 | 4.86 | 9 | 0.03047 | slower |
| auto-phase-mod | 132.634 ± 0.412 | 131.764 ± 0.374 | -0.870 ± 0.489 | -5.62 | 9 | 0.0114 | faster |
| auto-pitch-bend | 80.754 ± 4.350 | 80.605 ± 3.334 | -0.149 ± 5.712 | -0.08262 | 9 | 1 | not_detected |
| auto-eq-frequency | 200.505 ± 0.441 | 201.161 ± 0.354 | 0.657 ± 0.521 | 3.987 | 9 | 0.1046 | not_detected |
| auto-delay-feedback | 52.503 ± 0.291 | 55.167 ± 0.273 | 2.664 ± 0.380 | 22.17 | 9 | 1.497e-07 | slower |
| auto-reverb-mix | 262.896 ± 0.903 | 267.730 ± 4.975 | 4.833 ± 5.230 | 2.922 | 9 | 0.5258 | not_detected |
| auto-chorus-depth | 259.683 ± 5.419 | 261.292 ± 0.312 | 1.608 ± 5.463 | 0.9309 | 9 | 1 | not_detected |
| auto-phaser-center | 184.661 ± 0.962 | 192.620 ± 7.699 | 7.959 ± 7.999 | 3.146 | 9 | 0.3779 | not_detected |
| auto-compressor-threshold | 202.136 ± 0.459 | 205.564 ± 0.370 | 3.429 ± 0.515 | 21.05 | 9 | 2.307e-07 | slower |

値の代入と!=比較をVSTの既存ループにまとめ、確定した変更maskをSynthへ渡す。D08の候補再走査を削除し、4ファイルの総行数は8行減る。新しいStateは追加しない。

比較元の値は区間先頭でSynthの適用済み設定から取得し、各サンプルでも設定適用後の同じ配列を持ち回る。Program読込みは全項目比較へ戻すため、プリセットで置換した値を誤って比較元にしない。Pitchは従来どおり設定適用前に処理し、Program/Pitchのbitを除いた134項目だけが確定maskへ入る。COUNTより上のbitはdebug_assertで検査する。!=はNaNを変更、±0を同値とする。

標準ハーネスも同じ代入箇所で比較する。音色・ノート・変更値・変更時刻・生成数は同じ。比較はD08に対する単独変更、標準41ケース・10ブロック・seed614110とする。

Synth22・Parameters17・Effects10の49テストと、製品releaseの既存VST ABI100インスタンス・float32/64を通過。Program/Pitch/通常設定の同位置・別位置、ノート境界、0sampleフラッシュを検査する。

[検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/preflight.json)、[実装差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/after.patch)、[ハーネスの呼出し差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/harness.patch)。

Resonance +2.683ns、Drive +1.828ns、Mix +3.402ns、Volume +1.828ns、Width +2.627ns、Delay Feedback +2.664ns、Compressor +3.429nsが有意悪化。Modだけ−0.870ns。全41ケースの音声は一致した。

ASMでは設定適用本体は両版とも1595命令・stack552B・192 stack参照で同じ。一方、callerは879→830命令、条件分岐107→100と減ったが、stackは760→776Bへ増えた。D10には作成済み24B maskを別の引数領域へコピーするload/storeが残る。D08は比較結果3wordをレジスタから引数領域へ直接storeしており、追加コピーとその依存関係が悪化要因の候補である。静的な命令数の減少だけでは速度改善を予測できなかった。[ASM集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/assembly.json)、[呼出し直前の抜粋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/assembly-excerpts.txt)。

[全統計量・構成・ハッシュ・計測時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/statistics.json)、[全測定順序・実行値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/d10-confirmed-automation-mask/measurements.csv)。
音声fingerprint一致は数値比較の補助情報とし、数式変更の精度は波形のRMS誤差で別に検査する。

[調査の索引](AVX2-FMA-2026-11-14)
