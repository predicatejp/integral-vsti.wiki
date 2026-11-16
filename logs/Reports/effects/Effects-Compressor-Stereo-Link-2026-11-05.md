# Compressor: Stereo linkをRMS検出の前後へ置く違い

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Compressor](Effects-Compressor-2026-11-05)

左右のRMSレベルが同じでも、瞬時powerの最大を先に選ぶ構成では、左右の位相関係が圧縮量を変える。RMSを左右別に求めてから最大を選ぶ構成は、今回の位相ドリフトによるgain変動を大きく抑えた。

## 4構成

| 名称 | 処理の順序 | 出力gain |
|---|---|---|
| max | 瞬時左右powerの最大→RMS→gain computer→AR | 左右共通 |
| after | 左右別RMS→最大→gain computer→AR | 左右共通 |
| energy | 瞬時左右powerの平均→RMS→gain computer→AR | 左右共通 |
| independent | 左右それぞれRMS→gain computer→AR | 左右別 |

48kHz、threshold−18dB、ratio4、knee6dB、attack10ms、release100ms、IIR10ms/矩形窓20msを固定した。afterでもgain smoothingは共通で、独立なのはRMS履歴である。

[[logs/assets/effects-2026-11-05/dynamics/results/flow-diagrams/compressor-stereo-link-flow.png|alt=左右検出とgainの共有範囲]]

[図の生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/draw_dynamics_flows.py)。

## 固定位相差

1kHz・同じ振幅の左右正弦波の位相差を0/45/90/135/180°へ変えた。各チャンネルのRMSは変わらない。

[[logs/assets/effects-2026-11-05/dynamics/results/stereo-link/phase-link.png|alt=位相差による出力音量]]

窓RMS・90°では、max構成だけが同相時から1.59736dB余分に減衰した。離散48サンプル/周期のpowerを直接平均した解析値と1×10⁻⁹dB未満で一致する。afterとenergyの位相差による出力RMS変動は1×10⁻⁹dB未満だった。連続時間の理想平均では、max-beforeの検出powerは `A²(1/2+1/π)`、平均後のmaxは `A²/2` となる。

## ゆっくり変わる左右相関

左1000Hz、右1000.5Hzとし、各振幅を固定した。最初の1秒を除き、gainの最大−最小を観測した。

[[logs/assets/effects-2026-11-05/dynamics/results/stereo-link/phase-drift.png|alt=位相ドリフトによるgain変動]]

| RMS | max-before | max-after | energy |
|---|---:|---:|---:|
| rmsiir | 1.22149728 dB | 0.00582150 dB | 0.01435433 dB |
| rmswindow | 1.22297340 dB | 0.00000521 dB | 0.00000355 dB |

最大値を選ぶ位置は、同じstereo linkという名称だけでは決まらない。位相や左右の相関に依存する音量変動を避けたい場合、RMS後のmaxまたはenergy平均を候補にできる。energy平均は片側だけ大きい入力を平均化するため、最も大きいチャンネルを基準にするmaxと減衰量が異なる。

## 片側だけの過渡音

[[logs/assets/effects-2026-11-05/dynamics/results/stereo-link/unilateral.png|alt=片側バーストへの応答]]

共通gainの3構成は左だけのバーストでも右側を下げる。independentは右側のgainを左右別に計算するので、左右の相対音量が変わる。この効果を共有gainによる相関依存の変動と区別する。

## 再現資料

[全56音響条件と54条件の既存経路一致](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/stereo-link/audio-metrics.json)、[離散powerの解析式との照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/stereo-link/analytic-checks.json)、[解析照合コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/check_stereo_link_analytic.py)、[入力生成・評価](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/analyze_stereo_link.py)、[事前計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/stereo-link/PLAN.md.txt)、[Rust処理器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/stereo-link/dynamics.rs)、[CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/stereo-link/main.rs)、[単体テスト結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/stereo-link-tests.log)。

全波形は [0°](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/stereo-link/phase-0.npz), [45°](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/stereo-link/phase-45.npz), [90°](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/stereo-link/phase-90.npz), [135°](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/stereo-link/phase-135.npz), [180°](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/stereo-link/phase-180.npz), [位相ドリフト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/stereo-link/phase-drift.npz)、[片側バースト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/stereo-link/unilateral.npz)へ保存した。

## CPU費用（初回10ms以上のburn-in）

同じ実行ファイル・条件による[3秒burn-inの独立確認](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Confirmation-2026-11-05)を別記録として保存する。以下は初回探索の値である。

RMS2方式×4link×3入力とbypass3を同じbinaryで比較した。10ブロック、5秒cooldown、各ブロック内27条件を無作為化、seed2026110504。全18比較をHolm補正した。

[[logs/assets/effects-2026-11-05/dynamics/results/stereo-link/cpu.png|alt=左右連動位置の費用]]

RMS IIRのmax-afterはmax-beforeに対し、Bassで+0.115ns/frame（Holm p=0.0253）、PadとDrumsでは有意差を検出しなかった。窓RMSでは+0.945〜1.171ns/frameとなり、3入力とも有意だった。左右別の検出状態を維持する費用と、gain computerを共有する効果を分けて読める。independentではgain computerとARも左右別になる。

| 比較 | 対応差平均 (ns/frame) | 対応差95%CI | Holm p |
|---|---:|---|---:|
| comp.rmsiir.max.bass → comp.rmsiir.after.bass | +0.1150 | [+0.0375, +0.1924] | 0.0253 |
| comp.rmsiir.max.bass → comp.rmsiir.energy.bass | -0.5156 | [-0.6126, -0.4186] | 5.31e-06 |
| comp.rmsiir.max.bass → comp.rmsiir.independent.bass | +8.8609 | [+8.7165, +9.0054] | 3.8e-15 |
| comp.rmswindow.max.bass → comp.rmswindow.after.bass | +1.1710 | [+1.0598, +1.2822] | 2.32e-08 |
| comp.rmswindow.max.bass → comp.rmswindow.energy.bass | -0.3267 | [-0.3949, -0.2585] | 1.1e-05 |
| comp.rmswindow.max.bass → comp.rmswindow.independent.bass | +10.0581 | [+9.9983, +10.1180] | 5.49e-19 |
| comp.rmsiir.max.pad → comp.rmsiir.after.pad | -0.0343 | [-0.1896, +0.1211] | 0.63 |
| comp.rmsiir.max.pad → comp.rmsiir.energy.pad | -0.6602 | [-0.8854, -0.4350] | 0.000383 |
| comp.rmsiir.max.pad → comp.rmsiir.independent.pad | +11.6327 | [+11.4797, +11.7856] | 6.55e-16 |
| comp.rmswindow.max.pad → comp.rmswindow.after.pad | +0.9454 | [+0.7945, +1.0964] | 1.48e-06 |
| comp.rmswindow.max.pad → comp.rmswindow.energy.pad | -0.7770 | [-0.8835, -0.6706] | 4.89e-07 |
| comp.rmswindow.max.pad → comp.rmswindow.independent.pad | +12.6955 | [+12.4897, +12.9013] | 3.8e-15 |
| comp.rmsiir.max.drums → comp.rmsiir.after.drums | +0.0852 | [+0.0080, +0.1624] | 0.0682 |
| comp.rmsiir.max.drums → comp.rmsiir.energy.drums | -0.4056 | [-0.4646, -0.3465] | 7.53e-07 |
| comp.rmsiir.max.drums → comp.rmsiir.independent.drums | +8.0274 | [+7.9160, +8.1389] | 1e-15 |
| comp.rmswindow.max.drums → comp.rmswindow.after.drums | +0.9962 | [+0.8687, +1.1236] | 2.95e-07 |
| comp.rmswindow.max.drums → comp.rmswindow.energy.drums | -0.3618 | [-0.4452, -0.2785] | 2.08e-05 |
| comp.rmswindow.max.drums → comp.rmswindow.independent.drums | +8.8045 | [+8.6520, +8.9571] | 6e-15 |

差はcandidate−reference、正は処理時間の増加。共有bypassは差し引かない。[全試行・統計・環境](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX04-performance.json)、[固定plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/performance-stereo-link-plan.json)、[図表生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/summarize_followup_performance.py)。
