# DM03：遅延時間を動かしたときの補間誤差

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

低域ではLagrange3/5が少ない読出しで良好な近似を示した。18 kHzまでの波形近似では32点sincが有利だった。allpass1は固定時の振幅平坦性が、そのまま移動時の忠実度にはつながらなかった。

[[logs/assets/effects-2026-11-05/delay_modulation/results/interpolation-varying/time-varying-error-48k.png|alt=時間変化する小数遅延の誤差]]

## 条件と指標

7方式、44.1/48/96 kHz、220/1000/8000/18000 Hz、3軌跡の252条件。入力は左右同振幅0.5、右だけ位相を0.37 radずらしたsinusoid。6秒生成し先頭2秒を除いた4秒を測る。参照は解析式 `0.5 sin(ω[n−D(n)])` で求めた。

| 軌跡 | 遅延時間 |
|---|---|
| 通常のChorus | 20 ms＋0.37 sample、深さ2 ms、0.5 Hzのsinusoid |
| 整数部の境界 | 64.5 samples、深さ0.2 sample、0.5 Hz |
| 速い変化のstress | 10 ms＋0.37 sample、深さ4 ms、5 Hz |

以下は48 kHz、通常のChorus軌跡での`20 log10(RMS誤差 / 参照RMS)`。小さい値ほど解析的な読出し波形に近い。

| 補間 | 220 Hz | 1 kHz | 8 kHz | 18 kHz |
|---|---:|---:|---:|---:|
| nearest | −41.51 | −28.38 | −10.38 | −3.58 |
| linear | −82.35 | −56.06 | −20.14 | −6.90 |
| Lagrange3 | −158.65 | −106.06 | −34.60 | −9.69 |
| Lagrange5 | −233.61 | −155.07 | −48.17 | −12.00 |
| sinc16 | −113.46 | −87.86 | −75.69 | −36.25 |
| sinc32 | −119.07 | −95.85 | −94.10 | −72.54 |
| allpass1 | −54.29 | −41.27 | −21.54 | −6.63 |

極小の誤差には参照式と浮動小数点計算の丸めも含まれる。−200 dB以下の差を実用上の音質優劣とは扱わない。また解析式自体を出力レートで標本化しているため、この表は補間・モデル誤差の比較であり、時間変調で生じる帯域外成分すべてのalias測定ではない。

[[logs/assets/effects-2026-11-05/delay_modulation/results/interpolation-varying/half-sample-crossing.png|alt=半サンプル境界付近]]

allpass1の通常Chorus・18 kHzでは入力peak 0.5に対し出力peakが約0.810となった。固定allpassの振幅平坦性と、時間変化する状態・整数読出しの連続性を分けて評価する必要がある。[allpass構造の補足実験](Effects-Delay-Allpass-State-2026-11-05)で原因を分離する。

再現：`analysis/time_varying.py`、固定ソース` snapshots/DM01/`。[全252条件の数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/interpolation-varying/metrics.json)、[スペクトル配列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/interpolation-varying/spectra.npz)。

[補間式](Effects-Delay-Interpolation-Methods-2026-11-05) · [固定応答](Effects-Delay-Interpolation-Static-2026-11-05) · [CPU比較](Effects-Delay-Performance-2026-11-05)
