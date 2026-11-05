# EQの方式と比較の前提

[調査索引](Effects-2026-11-05) / [EQ](Effects-EQ-2026-11-05)

[EQ索引](Effects-EQ-2026-11-05) · [実験](Effects-EQ-Experiments-2026-11-05) · [比較](Effects-EQ-Comparison-2026-11-05) · [参考文献](Effects-EQ-References-2026-11-05)

この調査では、同じ固定周波数特性を持つIIRの実現形式と、位相特性を変える線形位相FIRを区別する。前者は状態の意味・操作時の過渡応答・精度・計算負荷の比較であり、後者は遅延やプリリンギングを含む方式選択である。

## 二次IIRの直接形

RBJのBell、Low shelf、High shelfを使用する。`A=10^(gain_dB/40)`、`w=2πf/fs`、`α=sin(w)/(2Q)`とし、分母先頭を1に正規化する。棚型のQを使用し、棚傾斜Sとの読み替えはしない。通常の棚型ケースでは`Q=1/√2`とする。Bellの係数は次のとおり。

```text
b = [1 + αA, −2cos(w), 1 − αA] / (1 + α/A)
a = [1, (−2cos(w))/(1 + α/A), (1 − α/A)/(1 + α/A)]
```

DF1は過去の入力・出力を各2点保持する。TDF2は2つの遅延状態を保持する。固定係数では同じ伝達関数になるが、係数変更時に状態の意味は同じではない。各サンプルで係数を置き換えた場合の結果は、連続した静的伝達関数だけでは決まらない。[W3C Audio EQ Cookbook](https://www.w3.org/TR/audio-eq-cookbook/) と [Wishnick, 2014](https://www.dafx.de/paper-archive/2014/dafx14_aaron_wishnick_time_varying_filters_for_.pdf) に基づく。

## 台形積分SVFによるEQ

2つの積分器状態からband・lowを生成し、入力との線形和でBell・棚型を構成する。Bellでは`g=tan(πf/fs)`、`k=1/(QA)`を用いる。

```text
a1 = 1 / (1 + g(g+k)); a2 = g·a1; a3 = g²·a1
v3 = x − s2
band = a1·s1 + a2·v3
low  = s2 + a2·s1 + a3·v3
s1' = 2·band − s1; s2' = 2·low − s2
y = x + k(A²−1)·band
```

棚型はgと出力混合係数を変更する。3種類の固定伝達関数を独立したアナログ原型と双一次変換で照合した。SVFへの変換は固定時の等価性を与えるもので、DF1/TDF2と同じ時変波形を要求するものではない。[SimperのSVF技術資料](https://cytomic.com/files/dsp/SvfLinearTrapOptimised2.pdf)、[SVF–DF1変換](https://cytomic.com/files/dsp/Convert-TrapSVF-DF1.pdf) を参照。

## 線形位相FIR

IIRの目標振幅特性を周波数サンプリングし、Kaiser窓で257・1025・4097タップの対称FIRを設計する。係数はSciPy `firwin2`によって計算し、Rustの対称直接畳み込みで処理負荷を測る。対称性を使い、両側の入力を加算してから片側の係数を掛ける。

奇数タップ数をNとすると群遅延は`(N−1)/2`サンプルで一定になる。遅延を取り除いて表示したインパルスでは中心の前後に振動が現れる。実際の処理は因果的であり、その前側の振動はフィルタ全体の遅延の中で生じる。タップ数を短くすると、特に低周波の狭いピークやノッチの再現が難しくなる。本試験の窓付き周波数サンプリングはFIRの一設計例であり、最適化FIRやFFT分割畳み込みの上限性能を示すものではない。[SciPy firwin2](https://docs.scipy.org/doc/scipy/reference/generated/scipy.signal.firwin2.html)。

## 操作と性能の条件

音響試験はパラメーターの瞬時変更と10 msの値補間を分ける。性能試験では固定3/6バンドと、1つのBellの周波数・ゲインを連続操作する条件を分ける。音響波形・ピーク・周波数応答・処理時間は別の指標として記録する。IIRの追加アルゴリズム遅延は0サンプルでも、周波数依存の位相と群遅延は存在する。

## 高域Bellの形状

双一次変換は無限周波数をNyquistへ写すため、BellはNyquistで基準ゲインへ戻る。アナログ原型に近い高域形状を意図する場合には、Nyquistのゲインを追加条件にする設計もある。Orfanidisの式(16)〜(21)に従う独立試作を用意し、DC・中心・Nyquistと物理帯域幅の条件を照合する。[原論文](https://octovoid.com/wp-content/uploads/2017/11/orfanidis.pdf)。

これは数値誤差の修正ではなく、望む周波数特性の選択である。比較では同じ数値のQを指定する条件と、dB上の半ゲインで測る帯域幅を同じHzに合わせる条件を分ける。後者は2つの帯域端がNyquist以下にある設定を使う。係数が得られた後のサンプル処理は通常の二次IIRと同じ構成になる。
