# DM18：LFO計算法の音響・長時間・CPU比較

[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

## 音声出力の差

44.1/48/96 kHz、Chorus2/4・Flanger1、固定／64sampleごとのRate操作、program／18 kHz tone。4方式の144出力を10秒生成し、先頭2秒を除いた。音声補間は4点Lagrange/Farrowで共通。表はDirect基準の36条件ずつの最大値で、音質順位ではない。

| 方式 | 最大絶対差 | 最大相対RMS差 dB | 最大絶対差の条件 |
| --- | ---: | ---: | --- |
| lut | 7.72847165e-05 | -83.401 | 96000 Hz / flanger / moving / 18000 |
| rotation | 1.35467452e-08 | -154.395 | 96000 Hz / flanger / fixed / 18000 |
| full | 7.72847165e-05 | -83.401 | 96000 Hz / flanger / moving / 18000 |

Quarterと元Fullの36条件の最大絶対差は6.90281166e-14。同じ位相と同じ角度間隔を持ち、対称性による表の縮小と評価丸めだけを変える対照である。Quarter単体の1,000,001位相点走査ではsinとの差最大2.94136395e-07。これはLFO値の誤差であり、帰還・音声補間を通した出力差とは別の量である。

![エフェクト出力誤差](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/audio-error.png)
![スペクトルと差分](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/spectral-error.png)

スペクトルは48 kHzの最終262144sample、Hann窓、左chの片側振幅。差分は候補−Directであり、変調による全aliasを測る参照ではない。固定／操作間の差は別の意図した変調として扱う。

## 1時間のドリフト

48 kHz、0.1/.7/5 Hz、固定／同じRate操作、初期位相.173周期。現在値生成→更新を揃え、同じ離散増分の補償和を位相参照に使った。全波形を保持せず毎秒の21,606 checkpointを保存した。以下はチェックポイント上の最大値で、任意の動作時間の保証ではない。

| 基準Hz | Rate操作 | Rotation半径誤差 | Rotation位相誤差 cycle | Direct/LUT位相誤差 cycle |
| ---: | --- | ---: | ---: | ---: |
| 0.1 | False | 7.10698866e-09 | 1.00142117e-13 | 2.73759526e-09 |
| 0.1 | True | 9.99276217e-11 | 1.72262205e-12 | 3.91926491e-11 |
| 0.7 | False | 2.75937939e-09 | 3.1341596e-13 | 3.02468628e-09 |
| 0.7 | True | 2.23292496e-11 | 1.7696955e-13 | 2.18691731e-12 |
| 5 | False | 4.11125645e-09 | 1.42064138e-12 | 1.89597837e-09 |
| 5 | True | 1.59560587e-10 | 2.51532128e-12 | 8.43947134e-11 |

![長時間ドリフト](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/long-drift.png)

2D rotationは正確な実数演算では半径を保つが、有限精度ではsin/cos係数と反復計算の丸めを累積する。今回の版は再正規化を行わない。Directもf64位相の反復加算を行うため、数学的な理想位相に完全一致する基準ではない。長時間検証の補償和と、短時間音声比較のDirect基準を区別する。

## 再現資料

[全音響・条件・validation](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/metrics.json) · [長時間checkpoints](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/drift.jsonl) · [スペクトル](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/spectra.npz) · [波形窓](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/waveform-windows.npz) · [固定plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/plan.json) · [source/binary](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/manifest.json) · [検証済みsource archive](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/source-reproduction.tar.gz)
