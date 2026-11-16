# DM05：可変読出しとallpassの状態を分ける

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

1次allpassを直交した状態更新へ置き換えると、そのsectionへ入った信号と保持状態のenergyを保存できる。しかし前段で遅延線の読出し位置を動かすこと、整数部と小数部の分け方による応答の切替は別の問題である。

[[logs/assets/effects-2026-11-05/delay_modulation/results/allpass-state/energy-and-boundary.png|alt=読出し位置とallpassのenergy]]

## 比較した構造

整数readを `v[n]=x[n−m[n]]` とし、その後へ次の2構造を置いた。固定係数なら同じ伝達関数 `(a+z⁻¹)/(1+a z⁻¹)` を持つ。

- Direct：`y=a(v−y_prev)+v_prev`。
- Normalized：`b=sqrt(1−a²)`、`y=a v+b s`、`s_next=b v−a s`。

後者は各sampleで `y²+s_next²=v²+s²` を満たす。係数が変わってもこの恒等式は保たれる。[Phaserの方式と独立検証](Effects-Phaser-Methods-2026-11-05)も同じ性質を利用する。係数更新時の状態とenergyを分けて扱う根拠は[Werner (DAFx 2020)](https://www.dafx.de/paper-archive/details.php?id=p5h7W1DOSAVlrIdvigX9yQ)、時変小数遅延の一般的な問題は[Pakarinenら (ICASSP 2005)](https://doi.org/10.1109/ICASSP.2005.1415631)を参照した。

小数部分δの範囲も二つ比較した。`a=(1−δ)/(1+δ)` は共通。

| 分割 | 整数部m | 交換条件 |
|---|---|---|
| δ∈[0.5,1.5) | floor(D−0.5) | poleが単位円へ近づくのを避けるが、分割切替で高域の固定応答が変わる |
| δ∈[0,1) | floor(D) | 整数境界の固定応答はNyquist未満で連続な極限を持つが、δ→0ではpoleが−1へ近づく |

δ=0のallpassは外部伝達関数上のpole-zero cancellationを持つ。すでに残る内部状態まで自動的に消えるという意味ではない。

## 実験

48 kHz、250 msの220/1000/8000/18000 Hz sinusoidまたは固定seedのstereo noiseを与え、3秒までゼロを入力した。固定、整数部を跨がない小振幅変化、半整数跨ぎ、整数跨ぎ、通常Chorus、速いstressの6軌跡。2構造 × 2分割 × 5入力 × 6軌跡＝120条件。入力、整数read後、section出力の各energyを別々に積算した。

18 kHz、δ∈[0.5,1.5)で得た値は次のとおり。

| 軌跡 | 整数read / 元入力のenergy | Direct sectionの倍率 | Normalized sectionの倍率 |
|---|---:|---:|---:|
| Chorus：20 ms±2 ms、0.5 Hz | 1.005088 | 1.001695 | 1.000000 |
| stress：10 ms±4 ms、5 Hz | 1.012020 | 1.036017 | 1.000000 |

Normalizedの局所恒等式の最大残差は2.78×10⁻¹⁶だった。整数read側の増減は、その後のallpassを直交化しても残る。これを含めた全体のenergyが常に1になるとは主張できない。

![小数範囲を変えた対照](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/allpass-state/fraction-range-comparison.png)

δ∈[0,1)のDirectでは、18 kHzの整数跨ぎでsection energyが約9.10%増加し、入力peak 0.5に対して1.389となった。Normalizedではsection energyを保ったがpeakは0.524となる。energy保存とsample peak制限も異なる性質である。ここではpeakをクランプしない。

## 整数分割切替の固定応答

δ∈[0.5,1.5)を採る場合、D=64.5の左右極限は「m=63、δ→1.5」と「m=64、δ=0.5」である。低周波の遅延は一致しても、18 kHz・48 kHzの固定応答の位相差は−86.60°となる。この数値は**この分割範囲固有**であり、すべての1次allpassに同じジャンプがあるわけではない。δ∈[0,1)の整数境界では、Nyquist未満の固定応答極限は一致する。

したがってallpassをChorus/Flangerへ使う場合、固定利得だけでなく、分割範囲・状態更新・整数readの移動を一組として選ぶ必要がある。固定整数部の係数変化は[Phaserの実験](Effects-Phaser-Experiments-2026-11-05)と対応する。

再現：`analysis/allpass_probe.rs`と`analysis/allpass_state.py`。[全数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/allpass-state/metrics.json)、[境界の固定応答](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/allpass-state/boundary-transfer.npz)。NoiseはNumPy PCG64、seed 2026110502、左右独立の一様分布[−0.5,0.5)。

[補間の方式](Effects-Delay-Interpolation-Methods-2026-11-05) · [時間変化の波形誤差](Effects-Delay-Interpolation-Varying-2026-11-05)


## 状態の再構成という別の対策

Välimäki・Laakso・Mackenzieの[ICMC 1995論文](https://research.aalto.fi/en/publications/elimination-of-transients-in-time-varying-allpass-fractional-dela/)は、係数変更と併せて過去入力から内部状態を更新する過渡抑制を扱う。直交構造によるenergy保存とは異なる目的・計算である。また整数delayを増減する場合の状態整合は独立した問題として区別されている。この実験の境界図を評価する際も、係数変化、整数read移動、内部状態の移し替えをまとめて「allpassが不安定」と説明しない。


時間伸縮そのものも総energyを変える。単調な読出し時刻`u=t−D(t)`で`du/dt>0`なら、理想出力`y(t)=x(u)`のenergyは `∫|x(u)|²/(du/dt) du` となる。したがって入力と出力の総energyが異なることだけを、補間器の破綻とは判定できない。DM05は整数read後の入力とallpass section出力も個別に測り、局所保存則と時間伸縮の影響を分離している。この式は連続時間の変数変換であり、離散readでの同じ等式を仮定していない。
