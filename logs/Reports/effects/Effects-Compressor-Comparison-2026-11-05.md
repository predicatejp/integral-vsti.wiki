# Compressor: CPU・メモリ・遅延の比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Compressor](Effects-Compressor-2026-11-05)

48 kHz・stereo・256 framesで、準備2秒、測定4秒分の音声を処理した。各試行は実時間10ms以上かつ全区間1周以上のburn-in後に状態をリセットし、再び準備して測定する。39条件をブロックごとに無作為化し、10ブロック、ブロック間5秒、CPU0固定で実施した。seedは2026110501。入力・全出力配列を先に確保し、処理区間にI/Oや確保を入れない。

これは**同じ数値設定による異なる音響方式**の比較である。減衰量、過渡応答、歪みが違うため、速度だけで方式を置き換える判断はしない。

[[logs/assets/effects-2026-11-05/dynamics/results/performance-figures/compressor-cpu.png|alt=CPU比較]]

| 方式 | Bass | Pad | Drums |
|---|---:|---:|---:|
| peaklog | 11.298 | 15.342 | 10.177 |
| peaklinear | 14.606 | 17.629 | 16.366 |
| rmsiir | 12.826 | 17.089 | 11.567 |
| rmswindow | 13.880 | 19.019 | 12.181 |
| gainlinear | 9.687 | 14.903 | 8.404 |

単位はns/stereo frame。bypassは bass 0.453, pad 0.466, drums 0.451 ns/frameで、上の値から差し引いていない。図のerror barは各条件の平均の95%区間、方式間の判定は次のブロック内ペア差による。

## 対応のある比較

39条件全体で事前登録した42比較にHolm補正を適用した。差は候補−参照、比率は候補平均/参照平均。

| 参照 → 候補 | 平均差 ns/frame | 差の95%区間 | t (df=9) | Holm p | 比率 |
|---|---:|---|---:|---:|---:|
| comp.peaklog.max.bass → comp.peaklinear.max.bass | +3.308 | [+2.965, +3.651] | 21.793 | 2.98e-08 | 1.293 |
| comp.peaklog.max.bass → comp.rmsiir.max.bass | +1.528 | [+1.241, +1.814] | 12.065 | 1.55e-06 | 1.135 |
| comp.peaklog.max.bass → comp.rmswindow.max.bass | +2.582 | [+2.278, +2.886] | 19.189 | 6.54e-08 | 1.229 |
| comp.peaklog.max.bass → comp.gainlinear.max.bass | -1.611 | [-1.901, -1.321] | -12.575 | 1.55e-06 | 0.857 |
| comp.peaklog.max.pad → comp.peaklinear.max.pad | +2.287 | [+2.189, +2.385] | 52.892 | 2.64e-11 | 1.149 |
| comp.peaklog.max.pad → comp.rmsiir.max.pad | +1.747 | [+1.639, +1.855] | 36.612 | 6.26e-10 | 1.114 |
| comp.peaklog.max.pad → comp.rmswindow.max.pad | +3.676 | [+3.555, +3.797] | 68.688 | 2.97e-12 | 1.240 |
| comp.peaklog.max.pad → comp.gainlinear.max.pad | -0.439 | [-0.525, -0.353] | -11.538 | 1.55e-06 | 0.971 |
| comp.peaklog.max.drums → comp.peaklinear.max.drums | +6.190 | [+6.040, +6.339] | 93.677 | 2.1e-13 | 1.608 |
| comp.peaklog.max.drums → comp.rmsiir.max.drums | +1.390 | [+1.328, +1.453] | 50.476 | 3.78e-11 | 1.137 |
| comp.peaklog.max.drums → comp.rmswindow.max.drums | +2.005 | [+1.939, +2.070] | 69.148 | 2.94e-12 | 1.197 |
| comp.peaklog.max.drums → comp.gainlinear.max.drums | -1.773 | [-1.883, -1.663] | -36.460 | 6.26e-10 | 0.826 |

10ブロックは分布の形を詳しく断定するには少なく、ペア差の正規性・lag-1相関も全JSONへ記録した。cooldownは負荷状態を離す操作であり独立性の証明ではない。有意差がない比較を同等とは扱わない。

## 選択時の読み方

この3信号ではC5が軽い一方、80 Hzの歪みとゲイン変動はC1より大きかった。RMS2方式は低音のゲイン変動を抑える代わりに検出遅れを追加し、矩形窓は履歴メモリを増やす。一定設定のCPU差と、意図した時間応答を分けて選ぶ。

## 保存と再現

[全試行・実行順・環境・対応t検定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX01-performance.json)、[固定plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/performance-methods-plan.json)、[共通測定規約](Effects-Protocol-2026-11-05)、[共通runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/run_blocks.py)、[Rust CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/snapshots/initial/main.rs)、[処理器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/snapshots/initial/dynamics.rs)、[図・表生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/summarize_performance.py)。バイナリSHA-256は `a3811f93e6cedbfb14e98ce28e68672f709fb637146af6903c4a6e53e73d12f0`。

## 追加比較

[1kHzで定常減衰を揃えた6方式とC6](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-Calibrated-2026-11-05)、[RMS前後のstereo link](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-Stereo-Link-2026-11-05)、[窓の零点に同期しない21周波数](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-RMS-Frequency-Grid-2026-11-05)、[数値型と出力バッファ](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Precision-Buffer-2026-11-05)をそれぞれ独立した条件で比較した。f32の短時間誤差とCPU費用を、長時間の状態蓄積とは分けて判断する。

[独立展開での再現確認と資料一覧](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Reproduction-2026-11-05)。

[平均減衰量を揃えた聴取8例](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Listening-2026-11-05)、[無入力120秒と丸めの確認](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Silence-2026-11-05)。

[設定変更54条件](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-Automation-2026-11-05)で、音声検出のattack/releaseとパラメータ補間の責務を分けて比較した。

[3秒burn-inによる別の確認測定](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Confirmation-2026-11-05)では、初回の固定方式・条件・実行ファイルを用い、各族の効果量と検定を独立に保存する。
