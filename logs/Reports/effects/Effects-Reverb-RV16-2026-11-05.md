# RV16: IR切替と保存された畳み込み尾部

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV16

## 比較の目的と条件

IRを切り替えるとき、同じ過去入力から作った二つの出力を混ぜる方式と、IRスペクトルだけを混ぜる方式は、保存されたoverlapの扱いによって異なる。新しい処理器を空の履歴から始めることも別の応答になる。この差を短い既知信号で分離した。

48 kHz・f64・mono、均等分割P=64・FFT長128。旧IRは0/63/67/131/197/321/1027/1152番tapに1/.5/−.375/.25/−.125/.0625/.03125/−.015625を持つ。新IRは0番だけを同じにし、残りを反転した。すべて1153 tapsへ0埋めし、同じIR同士の対照も置く。

切替はn0=256+offset、offset=0/31/63、fadeは64/1024 samples。入力は切替の1sample前にpeak0.25のimpulseを一度だけ与え、以降0とする。全12条件・全方式で同じレベル。offlineで完成したブロックを対応する入出力添字へ配置した。

## 混合する位置と履歴

全過去入力に対する二つの出力を`yi[n]=Σhi[k]x[n−k]`とし、`a[n]=clamp((n−n0)/L,0,1)`とする。

| 方式 | 出力と履歴 |
| --- | --- |
| sample output fade | `(1−a[n])y0[n]+a[n]y1[n]`。両側とも同じ過去入力を使う。 |
| held output fade | 上と同じ二つの出力を、各block先頭の`A_m=a[mP]`で混合。重みを保持する差だけを分離する対照。 |
| spectrum-only UPOLA | 同じ入力FFT履歴に対し各IR partitionの複素binを`(1−A_m)H0+A_m H1`とし、IFFT後に前blockから残る尾部を加える。 |
| cold-new output fade | 新側だけ切替時に履歴を空にし、切替後の入力から新出力を作る。旧側は継続し、sample単位でfadeする。 |

新旧IRの分割・FFT長・遅延を揃え、複素binの実部と虚部を同じ重みで混ぜる。振幅と位相を個別に補間する方式ではない。

### 重みの量子化と保存尾部を分ける

IFFTの線形性は、ブロック重み`A_m=a[mP]`について成立する。ところがUPOLAの出力blockは現在のIFFTの先頭と、前blockのIFFT末尾の和になる。混合前の旧・新IFFT末尾を`t0,m−1`、`t1,m−1`とすれば、

`spectrum_only − held_output = (A_{m−1}−A_m) × (t1,m−1−t0,m−1)`

となる。現在のIRスペクトルだけを変えても、保存済みの尾部に使った重みは変わらない。また、

`held_output − sample_output = (held_a−a) × (y1−y0)`

がブロック保持だけの差である。この二つを分けて比較する。正しいsample output fadeなら出力時刻nで全IRを同じa[n]により補間した応答に等しい。一方、cold-newは過去入力に対する新IRの応答を持たず、差は`a×(y1,cold−y1)`になる。

12条件の各式を独立に評価した最大残差は **1.38778e-17**。FFTの丸めを含め1e−12以内で一致した。

[[logs/assets/effects-2026-11-05/reverb/rv16/impulse-transition.png|alt=切替直前impulseの応答]]

代表図はoffset31、fade64。上段は重み、中段は各方式の出力、下段は保存OLA尾部だけの差と解析式を示す。図は切替前後340sampleまで拡大し、1027/1152番の遅いtapを含む全出力は原データへ保存した。

## 全条件の結果

誤差の開始・終了は切替時刻n0からの相対sampleで、絶対差が1e−12を超える点を数える。最大差にはこの閾値を適用しない。比較基準は、保持誤差とcold-newではsample fade、OLA尾部誤差ではheld output fadeである。

| IR対 | offset | fade | 保持の最大差 | OLA尾部の最大差 | OLA尾部の差の範囲 | cold-newの最大差 | cold-newの差の範囲 |
| --- | ---: | ---: | ---: | ---: | --- | ---: | --- |
| different | 0 | 64 | 0.242188 | 0.1875 | 66…66 | 0.121094 | 62…1151 |
| different | 31 | 64 | 0.113281 | 0.128906 | 62…62 | 0.121094 | 62…1151 |
| different | 63 | 64 | 0.238281 | 0.18457 | 62…66 | 0.121094 | 62…1151 |
| different | 0 | 1024 | 0.0151367 | 0.0117188 | 66…1026 | 0.00793457 | 62…1151 |
| different | 31 | 1024 | 0.00708008 | 0.00805664 | 62…62 | 0.00793457 | 62…1151 |
| different | 63 | 1024 | 0.0148926 | 0.0117188 | 62…1026 | 0.00793457 | 62…1151 |
| identical | 0 | 64 | 0 | 1.38778e-17 | — | 0.121094 | 62…1151 |
| identical | 31 | 64 | 0 | 1.38778e-17 | — | 0.121094 | 62…1151 |
| identical | 63 | 64 | 0 | 1.38778e-17 | — | 0.121094 | 62…1151 |
| identical | 0 | 1024 | 0 | 1.38778e-17 | — | 0.00793457 | 62…1151 |
| identical | 31 | 1024 | 0 | 1.38778e-17 | — | 0.00793457 | 62…1151 |
| identical | 63 | 1024 | 0 | 1.38778e-17 | — | 0.00793457 | 62…1151 |

[[logs/assets/effects-2026-11-05/reverb/rv16/transition-error-summary.png|alt=差の要因ごとの全条件]]

同一IR対照では、全履歴を共有したsample fade・held fade・UPOLAは元の応答へ丸め誤差内で一致した。一方、新系だけ空にすると、IRが同じでも過去のimpulseに対する新側の出力が欠けた。この入力は切替後が無音なので、履歴の違いを直接観察できる。

これは切替時の計算契約の比較であり、異なるIRの一般的な音質順位ではない。非負で和1のfadeでも、旧・新IRの位相や相関による打消しがあるため一定RMSは保証しない。旧残響を自然に残し、新入力だけを新IRへ送る仕様なら、`h0*((1−a)x)+h1*(a x)`という入力側fadeになる。出力側fadeではa[n]、入力側fadeではa[n−k]が掛かるので同じ処理ではない。

ハード切替はaをstepにした出力側切替と定義できるが、保存尾部の維持・破棄・全入力履歴の破棄では応答が異なる。複数サイズを持つ非均等分割では、計算済みの出力区間と各段の更新時刻も揃える必要がある。

## 一次資料と再現

Wefers, Frank (2015), *Partitioned convolution algorithms for real-time auralization*, §4.4.1–4.4.2、§5.7、§6.11。[公式PDF](https://publications.rwth-aachen.de/record/466561/files/466561.pdf)。文献の周波数領域crossfadeは、fade窓スペクトルとの循環畳込みを使うOLS方式で、単純なIRスペクトル補間とは区別する。今回のOLA差分式は線形性から独立に導出した。

[実行条件と手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv16/README.md.txt) · [数値検証・図生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv16/analyze.py) · [全指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv16/metrics.json) · [全波形・IR・解析式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv16/waveforms.npz) · [環境・ソースSHA](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv16/metadata.json) · [再現archive](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv16/reproduction.tar.gz) · [archiveと収録内容のSHA](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv16/reproduction-manifest.json) · [独立展開と再生成の照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv16/reproduction-audit.json)
