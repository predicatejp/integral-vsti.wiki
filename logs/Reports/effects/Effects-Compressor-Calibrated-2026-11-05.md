# Compressor: 定常減衰を合わせた比較とdecoupled AR

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Compressor](Effects-Compressor-2026-11-05)

1kHzの基準正弦波で各方式を6dB減衰へ合わせても、低音の歪み、時間応答、振幅変調の抑制は異なった。追加したsmooth-decoupled ARは、今回の条件で低音の歪みを減らした。同一controlsのDC段差では、C1に対するゲイン減衰dBの63.2%回復が約10.5ms遅れた。

## 校正条件

48kHz、ピーク−6dBFS・1kHzの正弦波を2秒入力し、最後の0.5秒のRMSが入力より6dB低くなるようthresholdだけを二分探索した。ratio4、knee6dB、attack10ms、release100ms、RMS IIR10ms/窓20ms、makeup0、左右Maxを固定した。校正の最大残差は7.4×10⁻⁹dB。独立した最終factory経路でも3秒入力して再確認した。

| 方式 | 校正threshold |
|---|---:|
| peaklog | -15.328613 dB |
| peaklinear | -15.160025 dB |
| rmsiir | -16.988765 dB |
| rmswindow | -17.010300 dB |
| gainlinear | -15.630354 dB |
| decoupled | -14.009403 dB |

この一致は基準の1kHz音に対するもので、他の周波数・ステレオ相関・過渡音の減衰量を揃えるものではない。

## 追加したAR構造

C1は、ゲイン減衰dBのtargetと現在値を比較してattack/release係数を切り替える。C6は次の2段構造を使う。

```
h[n] = max(target[n], aR*h[n-1] + (1-aR)*target[n])
r[n] = aA*r[n-1] + (1-aA)*h[n]
gain[n] = 10^(-r[n]/20)
```

[Giannoulisほか2012のEq.17](https://joshreiss.github.io/documents/2012/GiannoulisMassbergReiss-dynamicrangecompression-JAES2012.pdf)を参照した独立実装である。release段にもattack用の平滑化が掛かるため、係数切替方式と同じ時定数を指定しても応答は同じにならない。既存Stateのdetector欄を中間値hに使用する。

[[logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/decoupled-step.png|alt=AR構造による応答]]

同一controls・DC段差では、ゲイン減衰63.2%へのattackは両方9.979ms、releaseの63.2%回復はC1が100.000ms、C6が110.521msだった。

## 校正後の低音

3秒間の正弦波の最後の1秒をcoherent FFTで測定した。80Hzの結果:

| 方式 | THD | 出力RMS | gainの周期内変動 |
|---|---:|---:|---:|
| peaklog | -46.40 dB | 0.177556 | 0.14334 dB p-p |
| peaklinear | -47.53 dB | 0.177539 | 0.12340 dB p-p |
| rmsiir | -67.40 dB | 0.174135 | 0.01386 dB p-p |
| rmswindow | -70.93 dB | 0.175291 | 0.00822 dB p-p |
| gainlinear | -44.56 dB | 0.177677 | 0.18509 dB p-p |
| decoupled | -64.93 dB | 0.179167 | 0.01877 dB p-p |

[[logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-tone.png|alt=校正した方式の低音特性]]

C6はC1よりこの条件のTHDが約18.5dB小さい。一方、出力RMSは80Hzでは完全には揃っていない。RMS検出の追加平滑化と、C6のrelease応答の違いも合わせて読む。

20msの矩形RMS窓は50Hz刻みのpower変動を打ち消すため、1kHz・19kHz正弦波では2倍周波数のpower成分が窓の零点に一致する。そこで得られた非常に小さい残差はこの同期条件の結果であり、[非同期21周波数の補助試験](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-RMS-Frequency-Grid-2026-11-05)と合わせて評価する。

## 振幅変調の抑制

1kHz carrierへ深さ25%の正弦AMを掛け、変調周波数1/2/4/8/16/32Hzを比較した。入力・出力それぞれで、最初の上下sideband振幅の和をcarrier振幅で割って変調深度を求め、その比 `入力深度/出力深度` を測った。これは動的な変調抑制の指標であり、静的なdB圧縮比と区別する。

[[logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-am.png|alt=AMの抑制]]

| 方式 | 1Hz | 8Hz | 32Hz |
|---|---:|---:|---:|
| peaklog | 3.0072 | 1.1860 | 1.0126 |
| peaklinear | 3.3390 | 1.1528 | 1.0102 |
| rmsiir | 2.2379 | 0.9804 | 0.9728 |
| rmswindow | 2.2390 | 0.9668 | 0.9696 |
| gainlinear | 2.8108 | 1.2356 | 1.0165 |
| decoupled | 3.8246 | 1.3227 | 0.9670 |

低い変調周波数ではC6が静的ratio4に近い抑制となった。速い変調では概ね1へ近づき、一部では1未満となる。ゲインを下げた状態でも、carrierに対するsidebandの比が増える条件がある。低THD、指定時間への忠実さ、変動抑制は同じ評価軸ではない。

## Knee

[[logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/knee-curves.png|alt=Knee幅による静的曲線]]

kneeは時間平滑化へ入る前の静的な遷移を変える。図は共通式から求めた理論曲線で、AR構造の測定結果とは分けて表示した。

## 再現資料

[全70条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/audio-metrics.json)、[校正の全32反復](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/calibration.json)、[校正コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/calibrate_compressor.py)、[音響評価コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/analyze_compressor_followup.py)、[事前計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/compressor-followup/PLAN.md.txt)、[処理器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/compressor-followup/dynamics.rs)、[CLIと校正済み定数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/compressor-followup/main.rs)。校正時点の原始sourceは[main](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/compressor-followup/calibration-source/main.rs)・[dynamics](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/compressor-followup/calibration-source/dynamics.rs)へ保存した。

[既存core117条件のbit一致](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/validation.json)、[比較コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/validate_compressor_followup.py)、[単体テスト結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup-tests.log)。全波形は[40Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-tone-40.npz)、[80Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-tone-80.npz)、[1kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-tone-1000.npz)、[19kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-tone-19000.npz)、[段差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/decoupled-step.npz)、[knee](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/knee-curves.npz)に保存した。

AMの全波形: [1Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-am-1.npz), [2Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-am-2.npz), [4Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-am-4.npz), [8Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-am-8.npz), [16Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-am-16.npz), [32Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/matched-am-32.npz).

## CPU費用（初回10ms以上のburn-in）

同じ実行ファイル・条件による[3秒burn-inの独立確認](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Confirmation-2026-11-05)を別記録として保存する。以下は初回探索の値である。

基準音の減衰を揃えた6方式と、C1/C6の同じcontrolsでの比較を含む27条件を10ブロックで無作為順に実行した。seed2026110503、5秒cooldown。24比較を1族としてHolm補正した。C6のC1に対する追加費用は、校正済み条件で0.552〜0.700ns/frame、同一controlsで0.777〜0.906ns/frameで、6比較とも有意だった。図は校正済み6方式、表は事前登録した全24比較を示す。共有bypassは差し引かない。[固定plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/performance-compressor-followup-plan.json)。

[[logs/assets/effects-2026-11-05/dynamics/results/compressor-followup/cpu.png|alt=処理時間]]

| 比較 | 対応差平均 (ns/frame) | 対応差95%CI | Holm p |
|---|---:|---|---:|
| comp.peaklog.max.matched.bass → comp.peaklinear.max.matched.bass | +2.9274 | [+2.8705, +2.9842] | 2.84e-14 |
| comp.peaklog.max.matched.bass → comp.rmsiir.max.matched.bass | +1.9023 | [+1.8484, +1.9561] | 7.62e-13 |
| comp.peaklog.max.matched.bass → comp.rmswindow.max.matched.bass | +2.9880 | [+2.9381, +3.0379] | 7.99e-15 |
| comp.peaklog.max.matched.bass → comp.gainlinear.max.matched.bass | -1.4926 | [-1.5773, -1.4079] | 3.51e-10 |
| comp.peaklog.max.matched.bass → comp.decoupled.max.matched.bass | +0.6845 | [+0.6343, +0.7347] | 2.91e-09 |
| comp.peaklog.max.bass → comp.decoupled.max.bass | +0.8829 | [+0.8411, +0.9246] | 7.21e-11 |
| comp.peaklog.max.bass → comp.peaklog.max.matched.bass | -0.4548 | [-0.5057, -0.4040] | 6.52e-08 |
| comp.decoupled.max.bass → comp.decoupled.max.matched.bass | -0.6531 | [-0.7058, -0.6005] | 5.84e-09 |
| comp.peaklog.max.matched.pad → comp.peaklinear.max.matched.pad | +2.7746 | [+2.7253, +2.8238] | 1.31e-14 |
| comp.peaklog.max.matched.pad → comp.rmsiir.max.matched.pad | +2.1055 | [+1.7375, +2.4735] | 1.61e-06 |
| comp.peaklog.max.matched.pad → comp.rmswindow.max.matched.pad | +4.0887 | [+3.7250, +4.4523] | 1.3e-08 |
| comp.peaklog.max.matched.pad → comp.gainlinear.max.matched.pad | -0.5055 | [-0.5573, -0.4537] | 3.42e-08 |
| comp.peaklog.max.matched.pad → comp.decoupled.max.matched.pad | +0.5520 | [+0.4650, +0.6390] | 9.94e-07 |
| comp.peaklog.max.pad → comp.decoupled.max.pad | +0.7769 | [+0.7004, +0.8535] | 2.94e-08 |
| comp.peaklog.max.pad → comp.peaklog.max.matched.pad | -0.4600 | [-0.5193, -0.4007] | 2.01e-07 |
| comp.decoupled.max.pad → comp.decoupled.max.matched.pad | -0.6849 | [-0.7998, -0.5701] | 1.41e-06 |
| comp.peaklog.max.matched.drums → comp.peaklinear.max.matched.drums | +5.6234 | [+5.4801, +5.7667] | 3.1e-13 |
| comp.peaklog.max.matched.drums → comp.rmsiir.max.matched.drums | +1.4658 | [+1.3185, +1.6131] | 3.19e-08 |
| comp.peaklog.max.matched.drums → comp.rmswindow.max.matched.drums | +2.1728 | [+2.0025, +2.3431] | 4.91e-09 |
| comp.peaklog.max.matched.drums → comp.gainlinear.max.matched.drums | -1.8694 | [-1.9819, -1.7569] | 5.63e-10 |
| comp.peaklog.max.matched.drums → comp.decoupled.max.matched.drums | +0.7000 | [+0.5543, +0.8456] | 3.56e-06 |
| comp.peaklog.max.drums → comp.decoupled.max.drums | +0.9057 | [+0.8430, +0.9683] | 1.84e-09 |
| comp.peaklog.max.drums → comp.peaklog.max.matched.drums | -0.1544 | [-0.2954, -0.0135] | 0.0351 |
| comp.decoupled.max.drums → comp.decoupled.max.matched.drums | -0.3601 | [-0.4265, -0.2937] | 1.92e-06 |

差はcandidate−reference、正は処理時間の増加。全測定値・各sideの統計・t値・自由度・順序は[元JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX03-performance.json)へ保存した。[図表生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/summarize_followup_performance.py)。
