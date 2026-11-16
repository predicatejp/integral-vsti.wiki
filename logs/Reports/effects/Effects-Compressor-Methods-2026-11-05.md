# Compressor: 検出と時間応答の方式

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Compressor](Effects-Compressor-2026-11-05)

コンプレッサーは、検出器・圧縮曲線・時間応答・ステレオ連動を別々に選ぶ。今回の試作はフィードフォワード構成で、入力の振幅またはパワーからゲインを計算する。信号経路に先読み遅延を入れない。

## 共通の圧縮曲線

検出レベルをdBに換算した値を `L`、thresholdを `T`、ratioを `R`、knee幅を `W` とし、正のゲイン減衰量 `r` を次式とする。`d=L−T`、`s=1−1/R`。

- `d≤−W/2`: `r=0`
- `−W/2<d<W/2`: `r=s(d+W/2)²/(2W)`
- `d≥W/2`: `r=sd`

`W=0`では硬い折点となる。線形倍率は `g=10^(−r/20)`。makeupは別倍率として適用する。この二次kneeを含む一般的な設計整理には[Giannoulisほかの論文](https://joshreiss.github.io/documents/2012/GiannoulisMassbergReiss-dynamicrangecompression-JAES2012.pdf)を用いた。

## 比較する6方式

| ID | 検出・平滑化の順序 | 主な違い |
|---|---|---|
| C1 Peak→dB AR | 絶対値→圧縮曲線→dB減衰量をattack/release平滑化 | ゲイン減衰dBの時間応答を直接指定する |
| C2 線形Peak AR | 絶対値→線形振幅をattack/release平滑化→圧縮曲線 | 検出器の履歴がthreshold通過時刻も変える |
| C3 IIR RMS | 二乗→一次IIR平均→圧縮曲線→dB AR | 周期内のパワーを平滑化し、追加の検出遅れを持つ |
| C4 窓RMS | 二乗→有限窓平均→圧縮曲線→dB AR | 有限の履歴長と追加のバッファを持つ |
| C5 Peak→線形Gain AR | 絶対値→圧縮曲線→線形ゲインをattack/release平滑化 | dBで観測したattack/releaseがC1と異なる |
| C6 Peak→decoupled | 絶対値→圧縮曲線→即時上昇/release平滑化→attack平滑化 | 上昇と下降を独立した2段で扱う |

RMSは平均パワーへ `10 log10` を適用するため、平方根を計算する必要がない。IIRの検出時定数は10ms、矩形窓は20msとした。平均する過去の時刻が概ね対応する設定であり、検出結果が等価になるという意味ではない。

## 時間の定義

一次平滑化は `z[n]=a z[n−1]+(1−a) target[n]`、`a=exp(−1/(τ fs))`。`τ` は変化量の63.2%へ到達する時定数であり、10–90%時間は `τ ln(9)` となる。attack=10msと指定しても、観測対象を振幅、パワー、ゲインdBのどれにするかで応答が異なる。比較では入力条件と観測する量を併記する。

C6は目標減衰量を`r`、release係数を`aR`、attack係数を`aA`として、`h[n]=max(r[n], aR*h[n−1]+(1−aR)*r[n])`、`z[n]=aA*z[n−1]+(1−aA)*h[n]`とする。release後にもattack段を通るため、全体の回復時間はreleaseのノブ値だけでは決まらない。[定常減衰を揃えた6方式の比較](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-Calibrated-2026-11-05)で時間応答とCPU費用を確認した。

## 左右の連動

初回試作のMaxは、**時間平滑化の前**に左右の瞬時絶対値（RMS方式では二乗値）の最大を選び、1個の検出器と共通ゲインへ渡す。Energy averageは左右パワーの平均、Independentは左右に別の履歴とゲインを持つ。共有ゲインは元の瞬間的な左右比を保ち、一方の過渡音が両側の音量を下げる。独立方式では片側の減衰が左右定位を変える。

RMSで「瞬時powerのmax→平均」と「左右別に平均→max」を入れ替えると結果は変わる。例えば同振幅・90°位相差の正弦波では、連続時間の平均powerは前者が `A²(1/2+1/π)`、後者が `A²/2` となる。この差を、左右へ同じゲインを掛けるという意味のlinkと区別する。

方式の選択は[実験](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-Experiments-2026-11-05)と[比較表](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-Comparison-2026-11-05)を参照する。

[Threshold・Ratio・Makeupの段差と連続変更](https://github.com/predicatejp/integral-vsti/wiki/Effects-Compressor-Automation-2026-11-05)では、平滑化の位置が設定変更へ与える影響を54条件で確認した。
