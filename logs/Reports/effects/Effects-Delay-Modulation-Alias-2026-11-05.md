# DM09：補間誤差と時間変調のaliasを分ける

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

小数補間を正確にしても、時間変調でNyquistを越える側帯波は自動的には除去されない。通常のChorusと、Nyquist直下の入力、速いvibrato、stressを分けて比較した。

[[logs/assets/effects-2026-11-05/delay_modulation/results/modulation-alias/alias-reference-error.png|alt=帯域制限参照との差]]

## 参照の定義

`y(t)=0.5 sin(2π f[t−D(t)])` を16倍レートで解析的に生成し、FFT上でhostのNyquist未満だけを残して規定レートへ戻す。全区間はtoneとLFOの整数周期に揃えた4秒で、矩形窓を使う。Nyquistちょうどのbinは除いた。8倍参照も独立に生成し、16倍との差の最大値は全4条件で2.40×10⁻¹¹以下だった。

一方、この解析式を最初からhostレートで直接標本化したものをpoint参照と呼ぶ。[DM03](Effects-Delay-Interpolation-Varying-2026-11-05)はこのpoint参照との比較だった。ここでは「実装−帯域制限参照」と「point−帯域制限参照」を分け、時間変調自体の折返しを識別する。

| 条件 | host rate | 入力 | 深さ / LFO | 最大瞬時周波数 |
|---|---:|---:|---:|---:|
| 通常Chorus | 48 kHz | 18 kHz | 2 ms / 0.5 Hz | 18.113 kHz |
| Nyquist直下 | 44.1 kHz | 21.950 kHz | 2 ms / 0.5 Hz | 22.088 kHz |
| 速いvibrato | 44.1 kHz | 20 kHz | 4 ms / 5 Hz | 22.513 kHz |
| 速いstress | 48 kHz | 18 kHz | 8 ms / 8 Hz | 25.238 kHz |

最大瞬時周波数は`f×(1+2π×LFO×depth)`による。FM型の側帯波はこの数値で厳密に打ち切られるわけではないため、alias量そのものはスペクトルを持つ参照との差から求めた。入力はpeak 0.5、feedback 0、Wetのみ。先頭2秒の準備を含めて6秒処理した。7補間×4条件＝28条件。

[[logs/assets/effects-2026-11-05/delay_modulation/results/modulation-alias/alias-spectra.png|alt=スペクトル比較]]

## 結果の読み方

| 条件 | point参照のalias差 | sinc32の全参照差 |
|---|---:|---:|
| 通常Chorus | 数値計算の丸め水準（約−206 dB） | −72.54 dB |
| Nyquist直下 | −4.92 dB | −2.24 dB |
| 速いvibrato | −6.10 dB | −6.46 dB |
| 速いstress | −6.30 dB | −6.30 dB |

単位は`20 log10(RMS差 / 帯域制限参照RMS)`。通常Chorusでは補間器自身の誤差が主だった。速いstressでsinc32がpoint参照に近づいても、帯域制限参照との差は約−6.3 dBで残る。Nyquist直下ではsinc32の補間特性も加わるため、point参照より差が大きい。

この参照は比較のための理想帯域制限である。実時間の対策としてoversamplingを選ぶ場合は、入力側の補間・出力側LPF・追加latency・CPUも一組で設計する必要がある。単に補間tap数を増やす選択と、変調後の帯域外成分を落とす選択は区別する。

再現：`analysis/modulation_alias.py`。[全数値・参照収束](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/modulation-alias/metrics.json)、[スペクトル配列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/modulation-alias/spectra.npz)。

[小数補間](Effects-Delay-Interpolation-Methods-2026-11-05) · [Chorus](Effects-Chorus-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05)
