# RV16: IR切替と保存されたOLA尾部

目的は、同じ線形FIRでも、混合する場所と保持する履歴によって切替時の出力が異なることを確かめることである。CPU測定や聴感の順位付けは行わない。

## 固定条件

- 48 kHz、f64、monoの局所対照。左右へ独立に同じ処理を適用する場合も式は同じ。
- 均等分割P=64、FFT長128、旧・新IRとも1153 tapsへ0埋め。
- `h0`: tap `{0:1, 63:0.5, 67:-0.375, 131:0.25, 197:-0.125, 321:0.0625, 1027:0.03125, 1152:-0.015625}`。
- `h1`: tap `{0:1, 63:-0.5, 67:0.375, 131:-0.25, 197:0.125, 321:-0.0625, 1027:-0.03125, 1152:0.015625}`。
- 異なるIRの対と、`h1=h0`の対照。
- 切替要求は`n0=256+offset`、offset=0/31/63。入力は`x[n0−1]=0.25`の単発impulseのみ。
- `a[n]=clamp((n−n0)/L,0,1)`、L=64/1024 samples。6条件×2対=12条件。
- offlineで完成したブロックを対応する入出力添字へ配置した。

## 比較する出力

`yi=x*hi`は同じ全過去入力に対する直接畳込み。

1. **sample output fade**: `(1−a[n])y0[n]+a[n]y1[n]`。
2. **held output fade**: 同じ2出力を、各ブロック先頭の`A_m=a[mP]`で混合する。ブロック量子化だけを分ける参照。
3. **spectrum-only UPOLA**: 入力FFT履歴は共有し、全IR partitionの複素binを同じ`A_m`で補間してIFFTする。前ブロックで生成したoverlap尾部をそのまま加算する。
4. **cold-new output fade**: 新系の入力履歴だけをn0で空にし、`xpost[n]=x[n]` (n>=n0)、それ以前0から求めた新出力をsample fadeする。旧出力は継続する。

全binの実部・虚部を線形補間する。振幅と位相を別々に補間する方式ではない。両IRの分割、FFT長、出力遅延を揃える。

## 直接照合する式

UPOLAの混合前IFFTを`ui,m`、前ブロックの末尾を`ti,m−1`とすると、当該ブロックで

`spectrum_only − held_output = (A_{m−1}−A_m) × (t1,m−1−t0,m−1)`。

また`held_output − sample_output = (held_a−a)×(y1−y0)`、`cold_new − sample_output = a×(y1,cold−y1)`。これらを独立に計算し、FFT丸めによる最大残差を保存する。同一IRでは最初の3方式が元の出力へ一致し、新系だけ空にする方式は過去入力の新IR応答を失う。

誤差の開始・終了は絶対差が1e−12を超えるサンプルで定義し、FFTの極小残差と区別する。最大差自体には閾値を適用しない。すべて同じ入力レベルで、正規化は加えない。

## 実行

NumPy、Matplotlibが利用できるPython環境で、このディレクトリから実行する。

```sh
python analyze.py
python report.py
python package.py
python audit.py
python package.py
```

`results/waveforms.npz`は全入力・IR・重み・各出力・解析的差分を保持する。`results/metrics.json`は全12条件の最大差・開始終了・式の残差、`results/metadata.json`は環境とソースSHA256を保存する。図は2枚。再現archiveはソース・条件・小さい数値記録を含み、NPZと図はソースから再生成する。

`audit.py`はarchiveを新しいディレクトリへ展開し、全ファイルのSHA256を照合してから再生成する。現在の公開用NPZ・図と、数値・全配列のbit・画像byteを比較する。最後のpackageは照合JSONを公開manifestへ反映する。

## 根拠

Wefers, Frank (2015), *Partitioned convolution algorithms for real-time auralization*, §4.4.1–4.4.2, §5.7, §6.11. DOI: [10.18154/RWTH-2015-02185](https://doi.org/10.18154/RWTH-2015-02185)。[公式PDF](https://publications.rwth-aachen.de/record/466561/files/466561.pdf)。文献の周波数領域crossfadeはfade窓スペクトルとの循環畳込みを使うOLS方式であり、今回の単純なIRスペクトル補間とは区別する。上記のOLA差分式は線形性から独立に導いたもの。
