# リバーブの方式と比較する問い

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / 方式

## 比較の軸

残響時間が同じでも、初期の反射密度、固有の響き、周波数ごとの減衰、左右の相関は一致しない。CPUだけで一つの方式を決めず、短い打音、持続音、音色の濃いシンセ音で、その交換条件を測る。

| 方式 | 構造 | 特に調べる点 |
| --- | --- | --- |
| 並列comb + allpass | 複数の帰還遅延を加算し、直列allpassで拡散 | comb数・遅延長・拡散器と反射密度、周期感 |
| FDN | 複数の遅延線を行列で結合 | 行列・次数・減衰フィルタ・入出力係数と音色、計算量 |
| プレート型 | 入力の拡散器と、交差帰還する拡散器/遅延のタンク | 少ない構成要素での拡散、時間変調、音色の特徴 |
| 畳み込み | 決めたインパルス応答との畳み込み | 同じ音響応答に対する直接計算/FFT分割の負荷、遅延、IR交換 |

Schroederの論文はallpassによる拡散の基礎、Dattorroの論文はプレート系の具体的な構造を与える。FDNでは行列と遅延群を分けて設計でき、畳み込みでは同じIRを使って計算方式そのものを比較できる。[Schroeder (1962)](https://aes.org/publications/elibrary/elibrary-page/?id=849)、[Dattorro (1997)](https://www.convexoptimization.com/TOOLS/EffectDesignPart1.pdf)、[Schlecht, FDNTB (2020)](https://dafx.de/paper-archive/2020/proceedings/papers/DAFx2020_paper_53.pdf)、[Gardner (1994)](https://aes.org/publications/elibrary-page/?id=6335)。

## RV01: 並列combとFDN

課題: 小さなdelay networkで、残響の密度とステレオ像を得るために必要な負荷を比較する。

独立したRust試作はf64で計算する。遅延長は48 kHzにおける `[1493,1601,1747,1867,1999,2137,2287,2437,2591,2753,2927,3109,3301,3499,3701,3917]` サンプルから、各次数が全範囲を覆うように選ぶ。別レートでは時間を維持するように換算し、直上の素数へ丸める。この数列は本実験の設計値である。

### 並列comb

左右それぞれに4または8本のcombを置く。1本の計算は、遅延線の出力を `s[n]`、低域通過後の帰還を `l[n]` として、

- `l[n] = l[n−1] + a × (s[n] − l[n−1])`
- `delay_input[n] = x[n] + g × l[n]`
- `g = 10^(−3 L / (fs × T60))`

とする。`a = 1 − exp(−2π fc/fs)` は本実験で使う単純な1極の係数であり、`fc`で厳密に−3 dBとなるbilinear設計を意味しない。comb出力を本数で割り、4個のallpassへ通す。左右の遅延長を少しずらし、入力は同じ側75%、反対側25%を与える。

allpassは `v = x + g × delayed; y = delayed − g × v` として遅延へ `v` を書く。固定係数での振幅応答は1になる。係数0.7、遅延長は `[241,359,499,719]` を基にした設計値である。

### FDN

遅延線から読んだベクトルを `s`、1極減衰と遅延長別の利得を通したベクトルを `v` として、遅延入力を `A v + B x` とする。出力は `C s`。4/8/16本を比較する。`B`と`C`は符号列を`1/√N`倍した固定ベクトルであり、入力/出力の射影も音色と左右相関を決める。

- Householder: `A = I − 2/N × 11ᵀ`。総和を一度求め、全要素から引くのでO(N)。
- Hadamard: 正規化Walsh–HadamardのbutterflyでO(N log₂N)。

両方とも直交行列であり、減衰のないネットワークの設計基盤になる。直交性は望ましい音色や反射密度を保証しない。HouseholderではNが増えると対角成分が1に近づくため、次数を増やすだけで各段の混ざり方が同じ強さになるわけではない。[Schlecht & Habets (2017)](https://arxiv.org/abs/1606.07729)。

FDNの原式、遅延長に比例した帰還利得、行列の比較はFDNTBの整理に対応する。試作の符号列、遅延長、1極減衰は本実験の具体的な選択であり、FDN全般の性能を代表する固定仕様ではない。[FDNTB](https://dafx.de/paper-archive/2020/proceedings/papers/DAFx2020_paper_53.pdf)。

## 音響評価

- インパルス応答の逆積分によるenergy decay curve。
- オクターブ帯域ごとのT20（−5〜−25 dBの回帰を60 dBへ外挿）と回帰R²。
- 20 ms窓のnormalized echo density。窓内RMSを超えるサンプル割合を、Gaussianの期待値`erfc(1/√2)`で割る。
- 80〜1000 ms区間、左右の時間差±1 msにおける最大絶対相関。
- 1/6 oct平均の振幅二乗応答、初期の反射と過渡音。

normalized echo densityは反射の時間的な密度を調べる指標として用いる。単独の数値を音質の点数へ置き換えない。[Abel & Huang (2006)](https://aes.org/publications/elibrary/elibrary-page/?id=13819)。

## 新しい設計候補

2026年の研究には、2次元回転/反射を再帰的に組み合わせ、O(N log₂N)で直交行列のパラメータを動かす方法がある。固定Hadamardより制御自由度を増やす方向として、時間変化とCPUの交換条件を調べる候補になる。[Coppola (2026)](https://www.dafx.de/paper-archive/details/VlbuhJ67KqnHK13fcL2Bhw)。
