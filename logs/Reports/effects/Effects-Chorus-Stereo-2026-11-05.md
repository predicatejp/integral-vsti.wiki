# DM07：Chorusのtap数・左右相関・音量則

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05)

tapを増やすだけでは左右の広がりが増すとは限らない。今回の各ch内の平均では4-tapのWet音量が下がり、同じMix 50%でもDryが相対的に大きくなる。左右配置と音量則を組み合わせて選ぶ必要がある。

[[logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/stereo-and-mono.png|alt=tap数とmono fold]]

## 条件

48 kHz、20 ms±2 ms、基準rate 0.7 Hz、feedback 0。1/2/4-tapの周期LFOと2/4-tapのsmooth randomを比較した。補間はlinear/Lagrange3/sinc32/allpass1。mono white noise、mono chord、stereo chordを10秒入力し、先頭2秒を除外した。Mix 50/100%の計120条件。2/4 tapsは偶数tapを左、奇数tapを右へ出す。入力の左右は混ぜない。

以下はmono noise、Lagrange3、各ch内のtap平均の結果。mono foldは `(L+R)/2` のenergyをstereo 1 ch当たりの平均energyと比べる。

| tap / LFO | Mix 50% L/R相関 | mono fold | Wetのみ L/R相関 | mono fold |
|---|---:|---:|---:|---:|
| 1 / sine | 1.000 | 0.00 dB | 1.000 | 0.00 dB |
| 2 / sine | 0.565 | −1.06 dB | 0.009 | −2.97 dB |
| 4 / sine | 0.723 | −0.65 dB | 0.024 | −2.91 dB |
| 2 / random | 0.580 | −1.02 dB | 0.037 | −2.85 dB |
| 4 / random | 0.722 | −0.65 dB | 0.026 | −2.90 dB |

無相関かつ左右同powerならmono foldは−3.01 dBとなる。低い相関を常に良い音とする評価ではなく、mono再生時の変化と併記した。今回の数値は記載した入力とseedに対する結果である。

## 平均とpower補正を分ける

各chへN個のtapを足すとき、平均は`Σtap/N`、無相関を仮定したpower補正は`Σtap/√N`。4-tap構成は各ch 2 tapsなので、後者は前者の√2倍になる。同じWetへ両音量則を適用し、追加52件の集計でDry/Wet比の交絡を分けた。

[[logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/gain-rule-comparison.png|alt=音量則と相関の条件]]

4-tap sine、Mix 100%、Lagrange3のWet RMS / input RMSは次のとおり。

| 入力 | 平均 | 1/√N |
|---|---:|---:|
| mono noise | −4.04 dB | −1.03 dB |
| mono chord | −2.42 dB | ＋0.59 dB |
| 80 Hz tone | −0.97 dB | ＋2.04 dB |
| depth=0の同期tap・mono noise | 約0.00 dB | ＋3.01 dB |

noiseでも残る約−1 dBには小数補間の高域減衰が含まれる。1/√Nは無相関の和に対する補正であり、低域や同期したtapの音量を一定には保たない。同期条件ではpeakも0.25から約0.354へ増えた。peakの再正規化やクリッピングは行っていない。

## LFOの「rate」を揃えても揺れは同じにならない

[[logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/lfo-and-pitch.png|alt=LFOと瞬時ピッチ]]

sineは往復周期、randomは新targetへ移る区間の頻度である。今回のrandomは`3u²−2u³`で接続するため、位置と1階微分が境界で連続する。二つのtarget差が最大2の場合、遅延速度の上限は`3×rate×depth`。sineの上限`2π×rate×depth`より小さく、同じ数値で同じdetune量にはならない。

## 聴取用

48 kHz・16-bit stereo、同じ0.8倍の書出しgain、4秒。補間はLagrange3、Mix 50%、mono chord入力。

- [Dry](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/dry-mono-chord.wav)
- [1-tap sine](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/chorus-1-sine.wav)、[2-tap sine](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/chorus-2-sine.wav)、[4-tap sine平均](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/chorus-4-sine.wav)
- [2-tap random](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/chorus-2-random.wav)、[4-tap random平均](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/chorus-4-random.wav)
- [4-tap sine・1/√N](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/chorus-4-sine-power.wav)、[4-tap random・1/√N](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/chorus-4-random-power.wav)

再現：`analysis/modulation_probe.rs`、`analysis/chorus_stereo.py`。[全数値・seed](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/metrics.json)、[LFO軌跡](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/chorus-stereo/trajectories.npz)。

[方式](Effects-Chorus-Methods-2026-11-05) · [CPU](Effects-Delay-Performance-2026-11-05) · [Chorusの一覧](Effects-Chorus-2026-11-05)
