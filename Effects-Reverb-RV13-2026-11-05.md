# RV13: FDNのf64/f32精度、メモリ、無音末尾

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV13

## 比較するもの

[RV05](Effects-Reverb-RV05-2026-11-05)のFDNから、入力AP2段・DCT入力・4/8/16本・Householder/Hadamardを固定し、音声型と保存係数をf64からf32へ変えた。同じ式・処理順序を使う。入力は両版とも一度f32へ量子化した共通値なので、ここでの差は入力精度の差を含まない。

係数設計はf64、f32版では保存時に一度丸める。音声サンプル、遅延線、EMA状態、AP状態、保存係数、音声の積和はf32とする。DCTは入力だけに使い、出力は固定符号の射影と1/√N。設計・入力生成・型変換は計時外。FTZ/DAZは主条件で有効とし、無音末尾だけon/offを別々に評価する。

## 通常の音響比較

44.1/48/96 kHz、6構造、低域RT60設定2/8秒、damping 6 kHz。4秒の合成programまたは左chの単位インパルスの後、設定RT60の4倍の無音を処理した。全72設定で左右出力の最大絶対差とRMS差を求める。レベル正規化は加えていない。

[[assets/effects-2026-11-05/reverb/rv13/audio-error.png|alt=FDN f32 versus f64 absolute and relative errors]]

最大絶対差は **2.71683e-07**。最大相対RMS差は **4.83646e-07（-126.31 dB）** で、ともに44.1 kHz・8本Hadamard・RT60設定8秒・programで生じた。RMS差の分母は同じ全区間のf64出力RMS。これは試した固定設定の精度を示す。

[[assets/effects-2026-11-05/reverb/rv13/band-decay.png|alt=FDN octave-band decay and relative f32 error]]

帯域別T20から外挿したRT60の最大相対差は **6.04637e-07（6.04637e-05%）**。125〜8000 Hzのoctave帯域を、低域原型4次・帯域通過後8次（4 SOS）のButterworthで左出力から抽出し、Schroeder積分の−5〜−25 dBを直線回帰した。図は48 kHz・8本を示し、全条件はJSONへ保存した。設定RT60と、dampingを含めた周波数別の実測RT60は区別する。

## 無音が続いたとき

48 kHz・8本・両帰還行列で、4秒programの後にRT60=2秒では40秒、RT60=8秒では160秒の0入力を処理した。1秒ごとの出力peak/RMS、非0・subnormal数、全音声状態を記録した。観測時だけFTZ/DAZを解除し、RMSの二乗underflowを避けるpeak正規化を使った。

[[assets/effects-2026-11-05/reverb/rv13/long-tail.png|alt=FDN long zero-input tails with FTZ and DAZ on and off]]

| f32条件 | 最初に全出力0だった1秒区間 | 末尾の状態peak | 非0状態数 | 1サンプル後の全状態 |
| --- | ---: | ---: | ---: | --- |
| f32_8_house, RT2s, FTZ/DAZ on | 26秒目 | 1.22743e-38 | 1 | bit一致 |
| f32_8_house, RT8s, FTZ/DAZ on | 98秒目 | 1.52548e-38 | 3918 | bit一致 |
| f32_8_hadamard, RT2s, FTZ/DAZ on | 26秒目 | 1.36775e-38 | 1 | bit一致 |
| f32_8_hadamard, RT8s, FTZ/DAZ on | 97秒目 | 1.22949e-38 | 1 | bit一致 |

f32＋FTZ/DAZ onでは、出力が厳密0になった後も最小normal値付近の内部値が残った。末尾の全音声状態は、追加の0入力1サンプルの前後でbit一致し、この固定設定では非0状態を持つ固定点になっている。全状態が0という条件だけでは、この無音を検出できない。音声が0であることと、将来の設定変更にも影響しない状態であることは別の条件である。

f32＋FTZ/DAZ offでは、末尾の出力peakは4.20e−45〜2.24e−44（約−888〜−873 dBFS）だった。1サンプル後にも1秒間隔にも全状態は一致しなかったため、一定状態への停止や周期残留とは断定しない。観測したのは変化を続ける極小残留である。f64出力はこの期間でも減衰を続け、内部にはoff時のsubnormalも観測された。

以上は丸めとFP環境の作用を区別する診断であり、処理停止の閾値を決定するものではない。出力への影響量、状態の同一性、将来入力やパラメーター変更への対応を分けて設計する。

## 処理時間とメモリ

性能の事前条件は48 kHz・stereo・256 frame・4秒分生成、準備2秒、実時間burn-in3秒以上。12条件・6組のf64/f32比較を10無作為化ブロック・5秒cooldownで測る。音声型とともに全区間の入力・出力配列のデータ量も変わるため、その費用を含む。追加バッファ遅延は両版0サンプル。

メモリは所有構造体・係数・遅延線を合計し、観測用入力・出力配列を除く。音声型の幅だけから速度を推測せず、同じ試作・同じ入力の対応比較で判断する。

## 照合と再現

f64版は凍結RV05との36設定・各1.5秒の全左右サンプルでbit一致した。両精度72設定では1/3/32/127/256/511frameに分割して全出力と全音声状態がbit一致した。全音声状態は各遅延線を次回readから並べ、LPFとAPも含む。subnormal最小値の観測とFTZ/DAZ復帰は両精度で直接照合した。

- [固定性能plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv13/performance-plan.json)、[音響plan](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv13/audio-plan.json)、[全72音響指標](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv13/audio.json)、[減衰曲線](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv13/decay-curves.npz)
- [長tail指標](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv13/tail-summary.json)、[固定点判定と各CSV名](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv13/tail.json)、[照合結果](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv13/validation.log)、[ソース・binary SHA](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv13/metadata.json)
- [再現用ソースと手順](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv13/reproduction.tar.gz)、[独立展開・再ビルド監査](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/reverb/rv13/portable-reproduction-audit.json)
