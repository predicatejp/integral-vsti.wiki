# 2次ADAA：エイリアス・負荷・誤差・遅延（2026-11-01）

**2次ADAAはx4との併用で有望。強い飽和時の代表条件では1次よりエイリアスを約21 dB低減した。一方、32 Voice・x4の静的設定では処理時間がSoftで約58%、Hardで約5%増えた。遅延整合は整数遅延だけで済むが、ADAA自身の高域減衰は残る。**

対象は `5d4e93ac9fef0513c23b2a2db9ea85764272fbaa` のDSPを使ったリポジトリ外の試作。1次比較版は[前回の1024区間LUT](Distortion-ADAA-LUT-2026-11-01)を使ったSoftと、区分的に面積を計算するHard。2次もSoftはLUT、Hardは解析的な区分計算とした。

## 方式

Bilbaoらの高階差商型の2次ADAAを対象とする。fをクリップ関数、F1'=f、F2'=F1とし、プリゲイン済みの直近3入力をx0,x1,x2とする。

```
y = 2/(x0-x2) * ((F2(x0)-F2(x1))/(x0-x1)
               -(F2(x1)-F2(x2))/(x1-x2))
```

式は3入力の置換に対して対称。入力とF2の組を昇順に並べ、外側の分母を3入力の最大幅にする。履歴はVoice・チャンネルごとに過去2入力とそのF2を保持する。Gainの変更時も過去入力は当時のGain適用済み値を使う。

SoftではF1=log(cosh(x))。F2は正側a=abs(x)について

```
F2(x) = sign(x) * (a²/2 - a*log(2)
                  + Li2(-exp(-2a))/2 + π²/24)
```

となる。Li2は二重対数関数。この式は70桁精度の参照計算に使用し、実時間の試作はLUTで置き換えた。

### SoftのLUTと安定化

0〜16を1024区間に分割。各点にF2、F1、tanhの3値をf64で保持し、容量は24,600 bytes。全Voice・左右で共有する。F1を3次Hermite補間し、その多項式を区間内で厳密積分した4次多項式としてF2を評価する。各区間のF2開始値も同じ積分を累積して生成し、F2とF1を別々に補間したことによる不整合を避けた。テーブル生成は70桁演算。

16以上ではF1を傾き1の直線、F2をそれと連続する二次式へ延長する。F2は奇対称、F1は偶対称を利用する。

- 3入力が同じ区間にある場合、F2の多項式の差商を展開して直接計算する。近いF2同士を引かない。
- 区間境界をまたぎ、全入力幅が0.001未満の場合、補間多項式の2階微分を7点・5次精度の三角形求積で平均する。小さい値による除算を避ける。
- その他は差商を使う。入力対の幅が0.001未満ならF2の割線を `F1(midpoint)+f'(midpoint)*width²/24` で評価する。
- 飽和域内だけの入力対の割線は一次式で直接計算する。

### Hardの安定化

F2はabs(x)<=1でx³/6、外側で `sign(x)*(abs(x)²/2-abs(x)/2+1/6)`。試作ではこの値同士を引かず、差商と等価な三角形重み付き積分を−1/+1で分割し、各区間の一次関数の積を厳密積分する。3入力がすべて線形域なら `(x0+x1+x2)/3`、同じ飽和側なら±1を返す。

## エイリアス特性

48 kHz、単一正弦波RMS 0.5、Mix=100%、Soft/Hard、Gain +12/+48 dB、x1/x2/x4。FFT 32768点、約80 Hz〜20 kHzの69周波数を最寄り奇数ビンに配置し、256サンプルの初期過渡を除去。1次・2次を合わせて1,656条件。

エイリアス指標は20 Hz〜20 kHz内で正規奇数次高調波ビンを除外した電力を、出力基本波電力に対するdBcで表示。正規高調波と同じビンに重なる折り返しは除外される。図は−150 dBcを下限とする。

![1次と2次の比較](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa2-2026-11-01/alias.png)

[拡大用SVG](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa2-2026-11-01/alias.svg)

約10,000.488 Hz・x4での代表値：

| 設定 | 1次 | 2次 | 低減量 |
| --- | ---: | ---: | ---: |
| Soft +12 dB | -92.74 dBc | -95.18 dBc | 2.44 dB |
| Soft +48 dB | -47.02 dBc | -68.49 dBc | 21.47 dB |
| Hard +12 dB | -65.13 dBc | -86.05 dBc | 20.92 dB |
| Hard +48 dB | -46.98 dBc | -68.47 dBc | 21.48 dB |

同条件で基本波の変化は約−0.04〜−0.06 dB。低減は単なる全体音量の減衰によるものではない。Soft +12 dB・x4のようにFIRの残留成分などが支配的な条件では、2次化の差は小さい。x1の高域では基本波の落ち込みが強く、dBc指標が悪化する周波数もある。

## 遅延とDry/Wet

線形域での2次ADAAは `H(z)=(1+z^-1+z^-2)/3` に相当する。内部レートで1サンプル遅延し、振幅応答は `abs(1+2*cos(ω))/3`。純粋な遅延ではなく3点平均の周波数特性を持つ。

| 倍率R | ADAA単独の遅延（ホストサンプル） | 追加する内部整数遅延 | 合計追加遅延（ホストサンプル） |
| --- | ---: | ---: | ---: |
| x1 | 1 | 0 | 1 |
| x2 | 1/2 | 1 | 1 |
| x4 | 1/4 | 3 | 1 |

2次ADAAの後へR−1個の内部サンプル遅延を置けば、既存の68サンプルと合わせて69ホストサンプルに統一できる。1次で検討した追加の2点平均は不要。Dryを独立したホストレート経路に通し、純粋な69サンプル遅延だけを掛けて最終段でMixすれば、Dry自身の振幅特性は変えずに済む。

Hardの非クリップ域（入力ピーク1e−4）で遅延と応答を測定した。69サンプルを除いた残留位相はx2/x4の測定帯域内で最大約3.8e−12 rad。x1は16 kHz（48 kHz/3）に零点があり、その上では位相が反転する。整数遅延を揃えてもこの反転は除けず、Dryとの混合時に打ち消しが生じる。

![線形域の応答と遅延整合](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa2-2026-11-01/linear.png)

約20 kHzでの振幅応答（既存の補間／間引きFIRを含み、1次に追加の平均フィルタは適用しない）：

| 倍率 | 1次 | 2次 |
| --- | ---: | ---: |
| x1 | -11.74 dB | -12.25 dB |
| x2 | -2.02 dB | -5.93 dB |
| x4 | -0.48 dB | -1.29 dB |

## 数値誤差

参照はmpmath 1.4.1による70桁演算。重複点は微分による極限値を使用した。通常入力、完全一致、近接値、−1/+1、LUT境界、±16、±1e6など601組を確認した。

| 方式 | 非有限値 | 最大絶対誤差 |
| --- | ---: | ---: |
| Soft・安定化あり | 0 | 3.87e−8 |
| Hard・区間積分 | 0 | 2.22e−16 |
| Soft・LUT値の単純な差商 | 175 | 有限値の最大差でも約1.42e10 |

さらに中心−16〜16、微小変化1e−12〜1e−2のランダム20万組を、tanhの三角形求積と比較。差が最大となった10組は70桁の原始関数式でも照合し、最大絶対差は6.11e−8、非有限値は0だった。これは測定した入力集合における値であり、全実数域の誤差上限ではない。

独立した左右信号512サンプルへGain 0〜48 dBのランプ／段差とMix 0〜100%の変化を加えた。定数入力・微小入力・無音区間も含め、過去に適用したGainを保持する参照と比較した。Softの最大絶対差2.17e−9、Hardは2.22e−16、非有限値は0。Mix用Dryはこの試験では内部1サンプル遅延とした。

## 計算負荷

Linux x86_64、Core i9-14900K、CPU 0固定、rustc 1.99.1、edition 2024、opt-level=3。48 kHz、Saw、Unison 7、Detune 25 cent、Width 100%、LP2、Cutoff +1200 cent、Q=1、Phase Zero、Gain +12 dB、Mix 100%。ノートはMIDI 48からVoice数分。

各条件2,000サンプルの準備後24,000サンプルを生成し、5回の中央値を取得。1次・2次の実行順を入れ替えて3ラウンド計測し、その中央値を採用。Softの比較は両方LUTであり、超越関数を直接計算する1次との比較ではない。自動変化は20 ms周期の三角波でDetune/Q/Gain/Mixを各サンプル更新する。

音源全体の1ステレオ出力サンプルあたりの時間：

| Voice数 | Clipper | 自動変化 | 倍率 | 1次 | 2次 | 増加率 |
| ---: | --- | --- | --- | ---: | ---: | ---: |
| 1 | Soft | なし | x1 | 0.066 µs | 0.083 µs | 24.6% |
| 1 | Soft | なし | x2 | 0.127 µs | 0.161 µs | 27.4% |
| 1 | Soft | なし | x4 | 0.152 µs | 0.224 µs | 48.0% |
| 1 | Soft | あり | x1 | 0.192 µs | 0.202 µs | 5.5% |
| 1 | Soft | あり | x2 | 0.260 µs | 0.290 µs | 11.7% |
| 1 | Soft | あり | x4 | 0.297 µs | 0.355 µs | 19.6% |
| 1 | Hard | なし | x1 | 0.057 µs | 0.058 µs | 1.0% |
| 1 | Hard | なし | x2 | 0.110 µs | 0.114 µs | 3.5% |
| 1 | Hard | なし | x4 | 0.125 µs | 0.130 µs | 3.6% |
| 1 | Hard | あり | x1 | 0.184 µs | 0.182 µs | -1.4% |
| 1 | Hard | あり | x2 | 0.250 µs | 0.254 µs | 1.6% |
| 1 | Hard | あり | x4 | 0.278 µs | 0.284 µs | 2.1% |
| 32 | Soft | なし | x1 | 2.055 µs | 2.661 µs | 29.5% |
| 32 | Soft | なし | x2 | 3.277 µs | 4.415 µs | 34.7% |
| 32 | Soft | なし | x4 | 3.995 µs | 6.308 µs | 57.9% |
| 32 | Soft | あり | x1 | 2.677 µs | 3.197 µs | 19.4% |
| 32 | Soft | あり | x2 | 3.905 µs | 4.842 µs | 24.0% |
| 32 | Soft | あり | x4 | 4.559 µs | 6.301 µs | 38.2% |
| 32 | Hard | なし | x1 | 1.923 µs | 2.002 µs | 4.1% |
| 32 | Hard | なし | x2 | 3.007 µs | 3.092 µs | 2.8% |
| 32 | Hard | なし | x4 | 3.355 µs | 3.533 µs | 5.3% |
| 32 | Hard | あり | x1 | 2.599 µs | 2.725 µs | 4.9% |
| 32 | Hard | あり | x2 | 3.679 µs | 3.812 µs | 3.6% |
| 32 | Hard | あり | x4 | 4.050 µs | 4.263 µs | 5.2% |

Hardは区分的な式で安定化でき、今回の構成では2次化の追加負荷が小さい。SoftはLUTを使っても差商・区間判定・近接処理の追加があり、負荷増加が大きい。採用候補はHardの2次＋x4が特に有望で、Softは必要な抑圧量と負荷の交換条件として選ぶのが妥当。x1は可聴帯域の零点、x2は高域減衰を考慮する必要がある。

## 資料とデータ

- [Bilbao et al., Antiderivative antialiasing for memoryless nonlinearities（2017）](https://www.research.ed.ac.uk/en/publications/antiderivative-antialiasing-for-memoryless-nonlinearities/): 高階原始関数を使う方式。
- [Werner, An Equivalent Circuit Interpretation of Antiderivative Antialiasing（2021）](https://dafx2020.mdw.ac.at/proceedings/papers/DAFx20in21_paper_42.pdf): 線形域での1次／2次ADAAのFIR応答。

- [alias.csv](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa2-2026-11-01/alias.csv)
- [linear.csv](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa2-2026-11-01/linear.csv)
- [performance.csv](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa2-2026-11-01/performance.csv)
- [validation.json](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa2-2026-11-01/validation.json)
- [stress.json](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/adaa2-2026-11-01/stress.json)
