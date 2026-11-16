# DM18：LFO計算法の音響・長時間・CPU比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05) / [Flanger](Effects-Flanger-2026-11-05)

## 音声出力の差

44.1/48/96 kHz、Chorus2/4・Flanger1、固定／64sampleごとのRate操作、program／18 kHz tone。4方式の144出力を10秒生成し、先頭2秒を除いた。音声補間は4点Lagrange/Farrowで共通。表はDirect基準の36条件ずつの最大値で、音質順位ではない。

| 方式 | 最大絶対差 | 最大相対RMS差 dB | 最大絶対差の条件 |
| --- | ---: | ---: | --- |
| lut | 7.72847165e-05 | -83.401 | 96000 Hz / flanger / moving / 18000 |
| rotation | 1.35467452e-08 | -154.395 | 96000 Hz / flanger / fixed / 18000 |
| full | 7.72847165e-05 | -83.401 | 96000 Hz / flanger / moving / 18000 |

Quarterと元Fullの36条件の最大絶対差は6.90281166e-14。同じ位相と同じ角度間隔を持ち、対称性による表の縮小と評価丸めだけを変える対照である。Quarter単体の1,000,001位相点走査ではsinとの差最大2.94136395e-07。これはLFO値の誤差であり、帰還・音声補間を通した出力差とは別の量である。

![エフェクト出力誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/audio-error.png)
![スペクトルと差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/spectral-error.png)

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

![長時間ドリフト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/long-drift.png)

2D rotationは正確な実数演算では半径を保つが、有限精度ではsin/cos係数と反復計算の丸めを累積する。今回の版は再正規化を行わない。Directもf64位相の反復加算を行うため、数学的な理想位相に完全一致する基準ではない。長時間検証の補償和と、短時間音声比較のDirect基準を区別する。

## 再実行の記録

サーバ再起動で最初のDM18は8ブロック・192実行で中断した。途中の数値を採否判断へ使わず、同じ24条件・18比較を新seed20261106180で10ブロック実行し直した（DM18-R1）。中断した試行は新実行へ混ぜていない。[新登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/recovery-plan.json)と[中断記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/performance-interrupted-20261106.json)を保持した。

## エフェクト全体のCPU

同じ新binaryの24条件を各ブロック内shuffle。3秒wall burn-in、2秒準備、4秒分の音声、5秒cooldown、10ブロック。固定Rateの初期化は計時外、Rate操作のsin/cos係数再計算は計時内。Direct基準とFull→Quarterの18比較を1族としてHolm補正した。差未検出は同等性の証明ではない。
![CPU対応差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/performance.png)

| 条件 | 参照→候補 | 平均ns/frame 参照 / 候補 | 差% | 対応差95%CI ns/frame | t(9) | Holm p |
| --- | --- | ---: | ---: | --- | ---: | ---: |
| chorus2_fixed | direct→lut | 28.105727 / 27.397400 | -2.520 | [-0.778422, -0.638232] | -22.86 | 1.6713e-08 |
| chorus2_fixed | direct→rotation | 28.105727 / 15.046985 | -46.463 | [-13.107393, -13.010092] | -607.21 | 8.167e-21 |
| chorus2_fixed | full→lut | 20.080999 / 27.397400 | +36.434 | [+7.225598, +7.407203] | 182.27 | 2.5194e-16 |
| chorus2_moving | direct→lut | 28.236068 / 27.577717 | -2.332 | [-0.765103, -0.551600] | -13.951 | 1.0569e-06 |
| chorus2_moving | direct→rotation | 28.236068 / 15.358383 | -45.607 | [-12.984437, -12.770933] | -272.89 | 9.0965e-18 |
| chorus2_moving | full→lut | 20.528819 / 27.577717 | +34.337 | [+6.897291, +7.200505] | 105.18 | 2.5774e-14 |
| chorus4_fixed | direct→lut | 53.240998 / 52.500884 | -1.390 | [-0.878940, -0.601288] | -12.06 | 2.9516e-06 |
| chorus4_fixed | direct→rotation | 53.240998 / 27.430055 | -48.479 | [-26.043503, -25.578382] | -251.07 | 1.7973e-17 |
| chorus4_fixed | full→lut | 38.326033 / 52.500884 | +36.985 | [+14.027127, +14.322575] | 217.07 | 6.1825e-17 |
| chorus4_moving | direct→lut | 53.246492 / 52.635240 | -1.148 | [-0.776216, -0.446288] | -8.3821 | 3.0436e-05 |
| chorus4_moving | direct→rotation | 53.246492 / 27.973966 | -47.463 | [-25.378569, -25.166482] | -539.12 | 2.2494e-20 |
| chorus4_moving | full→lut | 38.789144 / 52.635240 | +35.696 | [+13.651661, +14.040530] | 161.09 | 6.9593e-16 |
| flanger_fixed | direct→lut | 14.036193 / 13.854783 | -1.292 | [-0.270371, -0.092449] | -4.613 | 0.0012669 |
| flanger_fixed | direct→rotation | 14.036193 / 7.148952 | -49.068 | [-6.970017, -6.804465] | -188.22 | 2.0589e-16 |
| flanger_fixed | full→lut | 10.551963 / 13.854783 | +31.301 | [+3.193096, +3.412544] | 68.093 | 1.1235e-12 |
| flanger_moving | direct→lut | 14.471824 / 14.164669 | -2.122 | [-0.376017, -0.238294] | -10.09 | 9.96e-06 |
| flanger_moving | direct→rotation | 14.471824 / 7.516877 | -48.059 | [-7.003634, -6.906261] | -323.15 | 2.1192e-18 |
| flanger_moving | full→lut | 10.889741 / 14.164669 | +30.074 | [+3.223075, +3.326781] | 142.87 | 1.844e-15 |

## 保存量と実行条件

| 方式 | Effect所有B（48k） | 4 LFO slotのB | LUT所有B | MXCSR制御 |
| --- | ---: | ---: | ---: | --- |
| direct | 65872 | 64 | 0 | 0x1f80 |
| lut | 74072 | 64 | 8200 | 0x1f80 |
| rotation | 65936 | 128 | 0 | 0x1f80 |
| full | 98648 | 64 | 32776 | 0x1f80 |

各方式で4 slotを確保し、1/2/4 tap分だけ処理する。遅延線と係数を含むEffect所有量であり、全入力・観測用出力配列は含まない。追加Dry latencyは0。元DM01とはこのハーネスの構成が異なるため、旧CPU値との直接差分を取らない。

## 再現資料

[全音響・条件・validation](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/metrics.json) · [長時間checkpoints](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/drift.jsonl) · [スペクトル](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/spectra.npz) · [波形窓](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/waveform-windows.npz) · [固定plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/plan.json) · [source/binary](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/manifest.json) · [全性能記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/performance.json) · [再現archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/reproduction.tar.gz)

[全18比較の平均・SD・中央値・範囲・対応差・検定統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/statistics.md.txt) · [独立展開・再生成監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/lfo-methods/full-archive-audit.json)。
