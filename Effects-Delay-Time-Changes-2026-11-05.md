# DM04：Time操作の即時切替・read-head移動・crossfade

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

read-headのrampは連続した時刻を読むが、変更量が大きいと極端なピッチ変化や逆方向の読出しを生む。2-head crossfadeはピッチを保って二つの音を混ぜる代わりに、相関による音量変化を生む。この性質はどちらも「20 msで滑らかにする」という時間だけでは表せない。

[[assets/effects-2026-11-05/delay_modulation/results/delay-time-change/time-change.png|alt=Time変更時の音量と波形]]

## 条件

48 kHz、997 Hz・peak 0.5のstereo sinusoidを5秒入力し、3秒時点で375→525 msへ変更した。linear/Lagrange3/sinc32/allpass1、feedback 0/0.35、即時切替・20/50 ms ramp・20/50 ms crossfadeの40条件。図はsinc32、feedback 0、Wetのみ。

上図の音量は16 msの中心窓で997 Hzのsin/cosへ最小二乗fitした振幅。ramp中にこの値が0へ近づくのは消音ではなく、997 Hzから別の周波数へ移ったためである。中心窓なので変化点の前後を含む推定は操作時刻より前から変化して見える。

[[assets/effects-2026-11-05/delay_modulation/results/delay-time-change/time-change-spectrogram.png|alt=Time変更時のスペクトル]]

`f_out=f_in(1−dD/dt)` より、150 ms増加を20 msで行うrampの読出し速度は−6.5倍、997 Hzは逆方向の6480.5 Hzへ移る。50 ms rampは−2倍、1994 Hzとなる。時間変化を音程効果として使うならこの動作自体に意味があるが、元のピッチを保ったTime変更とは異なる。

線形crossfadeの中央では二つの997 Hzが干渉する。今回の150 ms差では理論最小振幅が `0.5×|cos(π×997×0.15)|≈0.0782` となり、位相を飛ばさずに切り替えても音量一定にはならない。即時切替は操作地点で読出し波形を直接替えるため、下図のような段差を生む。

## 聴取用

すべて同じ0.75倍の書出しgain、48 kHz・16-bit stereo、操作点の前後0.5秒。個別のpeak正規化は行わない。

- [即時切替](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/delay-time-change/step0.0208333-sinc32-feedback0.wav)
- [20 ms ramp](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/delay-time-change/ramp20-sinc32-feedback0.wav)、[50 ms ramp](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/delay-time-change/ramp50-sinc32-feedback0.wav)
- [20 ms crossfade](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/delay-time-change/fade20-sinc32-feedback0.wav)、[50 ms crossfade](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/delay-time-change/fade50-sinc32-feedback0.wav)

再現：`analysis/transition_probe.rs`、`analysis/time_changes.py`。[全条件の数値](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/delay-time-change/metrics.json)、[波形配列](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/delay_modulation/results/delay-time-change/windows.npz)。

[方式と再指定時の方針](Effects-Delay-Methods-2026-11-05) · [CPU](Effects-Delay-Performance-2026-11-05) · [Delay](Effects-Delay-2026-11-05)
