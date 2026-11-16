# Compressor: 静的特性と時間応答の実験

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Compressor](Effects-Compressor-2026-11-05)

5方式は同じ静的な圧縮曲線を持つが、同じattack/release値でも過渡応答と低音の歪みが異なった。48 kHz・f64、threshold −18 dB、ratio 4、knee 6 dB、attack 10 ms、release 100 msを基本条件とした。

## 静的曲線

DCを−48〜＋12 dB、0.5 dB刻みで入力し、各点0.3秒後を観測した。この試験だけattack/releaseを0 msとし、RMS検出器は既定の時間幅を維持した。5方式とも理論曲線との差は最大7.54×10⁻¹³ dBだった。

[[logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-static.png|alt=静的な入出力曲線]]

## 段差入力

DCを−30 dBから−6 dBへ上げ、1秒後に戻した。最終ゲイン減衰は9 dB。表の到達時刻は、**ゲイン減衰dB**が全変化量の63.2%に達した最初のサンプルであり、設定時定数を適用する内部量とは異なる方式がある。最初のサンプルで更新するため、連続時間式に対して1サンプル以内の境界差が生じる。

| 方式 | 上昇時の63.2%到達 | 下降時の63.2%回復 |
|---|---:|---:|
| C1 Peak→dB AR | 9.979 ms | 100.000 ms |
| C2 線形Peak AR | 8.542 ms | 97.188 ms |
| C3 IIR RMS | 16.312 ms | 114.667 ms |
| C4 窓RMS | 18.083 ms | 113.417 ms |
| C5 線形Gain AR | 13.646 ms | 71.062 ms |

[[logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-step.png|alt=段差への応答]]

C1は指定したdB減衰の時定数と直接対応する。C2は入力検出のthreshold通過を含むため、回復後半の形が異なる。RMS方式は検出窓の応答も加わる。C5は線形ゲイン上の指数変化をdBで観測した結果となる。

## 低音の歪み

振幅−6 dBFSの定常正弦波を3秒生成し、最後の1秒を窓なしのcoherent FFTで測った。THDは基本波を除くNyquist未満の整数倍高調波の二乗和平方根と基本波振幅の比。80 Hzの結果は次の通り。

| 方式 | THD | ゲインの周期内変動 |
|---|---:|---:|
| C1 Peak→dB AR | -45.41 dB | 0.1639 dB p-p |
| C2 線形Peak AR | -47.53 dB | 0.1234 dB p-p |
| C3 IIR RMS | -67.40 dB | 0.0139 dB p-p |
| C4 窓RMS | -70.93 dB | 0.0082 dB p-p |
| C5 線形Gain AR | -43.31 dB | 0.2206 dB p-p |

[[logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-tone-distortion.png|alt=低音の歪みとゲイン変動]]

この条件ではRMS方式の周期内ゲイン変動と高調波が小さい。平均音量・減衰量そのものも方式間で異なるため、この表だけから同一音量における優劣を決めない。

20msの矩形RMS窓は50Hz刻みのpower変動を打ち消すため、1kHz・19kHz正弦波では2倍周波数のpower成分が窓の零点に一致する。そこで得られた非常に小さい残差はこの同期条件の結果であり、[非同期21周波数の補助試験](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-RMS-Frequency-Grid-2026-11-05)と合わせて評価する。

## ステレオ

左右共通の220 Hz音へ左だけ短い1 kHzバーストを加えた。MaxとEnergy averageは左右のゲイン差が0 dB。Independentでは最大8.780 dBのゲイン差となった。Maxで右側も最大11.162 dB、Energy averageでは9.162 dB減衰し、共通ゲインを用いる際の片側過渡音の影響が表れた。

[[logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-stereo.png|alt=左右連動]]

## 再現資料

[全80条件の測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/metrics.json)、[図・入力生成と評価コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/analyze_initial.py)、[Rust処理器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/snapshots/initial/dynamics.rs)、[CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/snapshots/initial/main.rs)、[処理中のメモリ確保試験](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/snapshots/initial/allocation_check.rs)、[確保試験結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/allocations.json)、[テスト結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/prototype-tests.log)。各図の全サンプルは [静的曲線](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-static.npz)、[段差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-step.npz)、[ステレオ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-stereo.npz)、[40 Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-tone-40.npz)、[80 Hz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-tone-80.npz)、[1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-tone-1000.npz)、[19 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/compressor-tone-19000.npz)に保存した。

## 高音の非基本波残差

19 kHzの2倍以上の高調波は48 kHzのNyquistより上なので、Nyquist未満の倍音だけを足すTHDでは評価できない。別指標として、基本波bin以外の全FFT成分のRMSを基本波RMSで割った値を示す。折り返された非線形成分に加え、過渡の残りと数値誤差も含むため、純粋なエイリアス量とは呼び分ける。

[[logs/assets/effects-2026-11-05/dynamics/results/initial-audio/high-tone-residual.png|alt=19kHzの全帯域残差]]

[全数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/initial-audio/high-tone-residual.json)、[図の再生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/refresh_initial_figures.py)。THD図・残差図は−130dB以下を下向きマーカーで示し、下限より小さい数値もJSONへ保持した。
