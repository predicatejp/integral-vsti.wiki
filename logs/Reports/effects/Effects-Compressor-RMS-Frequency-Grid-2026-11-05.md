# Compressor: 窓RMSの零点に同期しない周波数での比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Compressor](Effects-Compressor-2026-11-05)

20msの矩形RMS窓は、特定の周期に正確に同期すると周期内power変動を打ち消す。1kHz・19kHzだけでは、この性質を一般的な低歪みとして読み違えるため、窓に同期しない21周波数を追加した。

## 条件

48kHz、MIDI36〜96を3半音ごとに選び、65536点FFTの最も近いbinへ丸めた。周波数は約65〜2093Hz。2秒の準備後に65536サンプルを観測し、FFT窓を掛けない。bin番号が512の倍数でないことを事前確認したため、正弦波の2倍周波数に現れるpower変動は20ms=960sample窓の零点へ一致しない。周波数は測定結果を使わず、固定した音階から選んだ。

入力peak−6dBFS、ratio4、knee6dB、attack10ms、release100ms。RMS IIRは10ms、窓RMSは20ms。thresholdは[1kHz基準音の減衰を6dBへ揃えた値](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-Calibrated-2026-11-05)を維持した。

## 結果

[[logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/frequency-grid.png|alt=非同期周波数での比較]]

THDのWindow−IIR差は−14.234〜＋0.110dBとなった。負はWindowの高調波が少ない。窓RMSの効果は周波数と窓長の関係で変わり、常にIIRより同じ量だけ低歪みになる性質ではない。ここでも出力RMSは方式ごとに少し異なるため、完全に同じ圧縮効果を比較した値ではない。

| MIDI | 実測周波数Hz | IIR THD dB | Window THD dB | Window−IIR dB |
|---|---:|---:|---:|---:|
| 36 | 65.185547 | -63.837 | -65.063 | -1.226 |
| 39 | 77.636719 | -66.875 | -75.348 | -8.473 |
| 42 | 92.285156 | -69.879 | -72.764 | -2.885 |
| 45 | 109.863281 | -72.909 | -72.972 | -0.063 |
| 48 | 131.103516 | -75.978 | -78.148 | -2.170 |
| 51 | 155.273438 | -78.913 | -82.028 | -3.115 |
| 54 | 185.302734 | -81.977 | -81.934 | +0.043 |
| 57 | 219.726562 | -84.927 | -90.898 | -5.971 |
| 60 | 261.474609 | -87.934 | -87.839 | +0.095 |
| 63 | 311.279297 | -90.943 | -90.834 | +0.110 |
| 66 | 369.873047 | -93.915 | -100.121 | -6.206 |
| 69 | 440.185547 | -96.907 | -98.054 | -1.148 |
| 72 | 522.949219 | -99.861 | -114.095 | -14.234 |
| 75 | 622.558594 | -102.842 | -115.555 | -12.713 |
| 78 | 739.746094 | -105.779 | -106.643 | -0.864 |
| 81 | 879.638672 | -108.716 | -112.872 | -4.156 |
| 84 | 1046.630859 | -111.647 | -121.532 | -9.884 |
| 87 | 1244.384766 | -114.546 | -119.921 | -5.375 |
| 90 | 1480.224609 | -117.428 | -120.880 | -3.452 |
| 93 | 1760.009766 | -120.272 | -120.331 | -0.060 |
| 96 | 2093.261719 | -123.081 | -126.817 | -3.736 |

## 検出器の周波数特性との関係

[[logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/detector-response.png|alt=power平滑化の理論特性]]

図は平均二乗値を作る線形平滑化器の理論応答であり、Compressor全体の音声周波数特性ではない。960点矩形窓は50Hzごとに零点を持つ。正弦音のpower成分は音声周波数の2倍にあるので、1kHz・19kHzは零点に一致する。IIRには同じ周期的な零点がない。その後のgain計算・ARと合わせて、測定された高調波の量が決まる。

最初の1kHz・19kHzの結果は、この特定の同期条件の測定として保持する。今回の21点は、その結果を幅広い周波数へ一般化するための追加観測である。

## 再現資料

[事前条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/plan.json)、[全42条件と対比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/metrics.json)、[入力生成・分析コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/analyze_rms_grid.py)、[共通Rust処理器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/compressor-followup/dynamics.rs)、[CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/compressor-followup/main.rs)。

全観測波形とgain:

- [note-36](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-36.npz)
- [note-39](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-39.npz)
- [note-42](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-42.npz)
- [note-45](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-45.npz)
- [note-48](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-48.npz)
- [note-51](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-51.npz)
- [note-54](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-54.npz)
- [note-57](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-57.npz)
- [note-60](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-60.npz)
- [note-63](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-63.npz)
- [note-66](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-66.npz)
- [note-69](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-69.npz)
- [note-72](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-72.npz)
- [note-75](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-75.npz)
- [note-78](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-78.npz)
- [note-81](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-81.npz)
- [note-84](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-84.npz)
- [note-87](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-87.npz)
- [note-90](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-90.npz)
- [note-93](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-93.npz)
- [note-96](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/rms-frequency-grid/note-96.npz)
