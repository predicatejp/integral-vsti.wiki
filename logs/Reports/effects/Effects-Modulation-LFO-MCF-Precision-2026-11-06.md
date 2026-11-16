# MCFのf32／f64長時間精度（DM20-LONG）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [LFO方式](Effects-Modulation-LFO-2026-11-06) / [直接回転の精度](Effects-Modulation-LFO-Precision-2026-11-06)

Modified coupled form（MCF）の係数・状態をf32またはf64で保存し、同じ18条件を1時間進めた。直接2D rotationのDM19と、毎秒の物理半径・位相・出力差を比較する。速度比較と長期精度を別々に読む。

[数式・座標変換・登録条件](Effects-Modulation-LFO-MCF-Precision-Methods-2026-11-06)

![MCFの半径誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-mcf-precision/radius-errors.png)
![直接回転との全条件比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-mcf-precision/comparison.png)

| rate Hz | 基準Hz | 操作 | 精度 | 最終物理半径 | 最大半径誤差 | 最大位相差 cycle | 最大出力差 |
| ---: | ---: | --- | --- | ---: | ---: | ---: | ---: |
| 44100 | 0.1 | fixed | f32 | 0.999999663 | 3.36534669e-06 | 0.000466351395 | 0.00288716972 |
| 44100 | 0.1 | fixed | f64 | 1 | 3.63487018e-13 | 7.01660952e-14 | 4.46420678e-13 |
| 44100 | 0.1 | moving | f32 | 1.00016833 | 0.00196472543 | 0.000116575059 | 0.00196953798 |
| 44100 | 0.1 | moving | f64 | 1 | 4.19664303e-13 | 8.41549053e-14 | 6.23390228e-13 |
| 44100 | 0.7 | fixed | f32 | 1.00000073 | 2.30195498e-05 | 1.21864786e-06 | 2.22748376e-05 |
| 44100 | 0.7 | fixed | f64 | 1 | 2.82884827e-13 | 3.08753023e-13 | 7.55728813e-13 |
| 44100 | 0.7 | moving | f32 | 1.00194146 | 0.00194145697 | 0.000183665097 | 0.00225511658 |
| 44100 | 0.7 | moving | f64 | 1 | 3.64264174e-13 | 3.8191672e-13 | 2.33646436e-12 |
| 44100 | 5 | fixed | f32 | 1.00003 | 0.000105931669 | 8.15172004e-06 | 7.52258195e-05 |
| 44100 | 5 | fixed | f64 | 1 | 3.39506201e-13 | 2.36766162e-12 | 6.6869843e-12 |
| 44100 | 5 | moving | f32 | 0.999794646 | 0.000232882994 | 2.19594187e-05 | 0.00022699806 |
| 44100 | 5 | moving | f64 | 1 | 4.98490138e-13 | 2.70578004e-12 | 1.58001945e-11 |
| 48000 | 0.1 | fixed | f32 | 0.999999371 | 2.6521799e-06 | 0.00025604199 | 0.00158519566 |
| 48000 | 0.1 | fixed | f64 | 1 | 1.20636834e-12 | 9.5812247e-14 | 1.20181642e-12 |
| 48000 | 0.1 | moving | f32 | 1.03405203 | 0.0340520322 | 0.00154793493 | 0.0341138887 |
| 48000 | 0.1 | moving | f64 | 1 | 8.68993766e-12 | 6.15507645e-13 | 8.88655816e-12 |
| 48000 | 0.7 | fixed | f32 | 0.999997154 | 5.11625281e-06 | 2.19847233e-06 | 1.3689397e-05 |
| 48000 | 0.7 | fixed | f64 | 1 | 4.17099688e-12 | 5.17808019e-13 | 4.20030677e-12 |
| 48000 | 0.7 | moving | f32 | 1.00041277 | 0.000752643818 | 0.000319658546 | 0.00196709154 |
| 48000 | 0.7 | moving | f64 | 1 | 2.74003042e-12 | 2.99871239e-13 | 3.12405657e-12 |
| 48000 | 5 | fixed | f32 | 1.00009854 | 0.000102033912 | 2.06024907e-05 | 0.000109310161 |
| 48000 | 5 | fixed | f64 | 1 | 5.23248112e-13 | 2.53019827e-12 | 7.84872167e-12 |
| 48000 | 5 | moving | f32 | 1.00016611 | 0.000188619747 | 1.71008247e-05 | 0.000210111133 |
| 48000 | 5 | moving | f64 | 1 | 9.94315741e-13 | 1.99240624e-12 | 5.57598412e-12 |
| 96000 | 0.1 | fixed | f32 | 0.99999983 | 1.06460799e-05 | 0.00190912666 | 0.0118278664 |
| 96000 | 0.1 | fixed | f64 | 1 | 3.10007575e-12 | 3.91908728e-13 | 3.22020188e-12 |
| 96000 | 0.1 | moving | f32 | 1.04145777 | 0.0450678871 | 0.00228673199 | 0.0453353572 |
| 96000 | 0.1 | moving | f64 | 1 | 1.250966e-11 | 1.07236442e-12 | 1.38233869e-11 |
| 96000 | 0.7 | fixed | f32 | 0.999999064 | 1.46541391e-06 | 0.00058340266 | 0.00361119688 |
| 96000 | 0.7 | fixed | f64 | 1 | 1.49014134e-12 | 2.93542968e-13 | 2.03070893e-12 |
| 96000 | 0.7 | moving | f32 | 0.99679085 | 0.00661399511 | 0.00116171006 | 0.00946556593 |
| 96000 | 0.7 | moving | f64 | 1 | 2.72704082e-12 | 1.11594067e-12 | 6.97863989e-12 |
| 96000 | 5 | fixed | f32 | 0.99998138 | 7.63938676e-05 | 1.61514668e-05 | 5.19108957e-05 |
| 96000 | 5 | fixed | f64 | 1 | 2.6423308e-14 | 2.50327536e-12 | 7.31315009e-12 |
| 96000 | 5 | moving | f32 | 0.999998158 | 2.47767604e-05 | 4.58959584e-06 | 2.99167745e-05 |
| 96000 | 5 | moving | f64 | 1 | 1.11666232e-12 | 1.41964218e-12 | 8.84864404e-12 |

すべての値はチェックポイント上の観測である。MCFのraw stateは直交sin/cos座標ではないため、物理cosへ戻して半径・位相を計算した。Rate変更では同じ座標変換を行い、単にepsilonだけを置換する実装と区別する。

18条件・両精度のframe 0〜4097（4097更新・4098状態）を、NumPyによる独立な状態更新とbit照合した。Rate変更の座標変換も照合する。f32は固定中の積・和・状態がf32、係数設計とRate変更時の座標計算はf64で行い、保存時にf32へ丸める。

[全checkpoint gzip](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-mcf-precision/checkpoints.jsonl.gz) · [集計と全比較参照](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-mcf-precision/metrics.json) · [source/binary指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-mcf-precision/manifest.json) · [再現archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-mcf-precision/reproduction.tar.gz) · [独立再現監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-mcf-precision/archive-audit.json)
