# Cutoff指数換算と後段Compressorの誤差増幅

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善すべき課題

Windowsのカットオフ倍率を`exp2(x)`から`exp(x×ln(2))`へ変更するM2は、通常波形の誤差RMSが小さくても、後段の非線形処理によって誤差が増幅しないか確認する必要がある。

## 比較条件

固定main `d937f28ad00e755a1aefd7c0c01dd967464a630a` とM2 `c3c811bdc28ce348f9aa6a90c4ffcb990ee20f80` の実際のWindows MSVC出力をWine 11で生成した。saw-bass、slow-pad、auto-cutoff-amount、auto-reverb-mixの4ケースを44.1/48/96 kHzで比較。128frame、準備2秒＋対象4秒。Effects・EQ・LimiterをOff、Masterを0 dBとし、同じ時刻の左右波形を使う。速度測定とは別の数値検証である。

差のあるstereo peak（双方0.03超1未満）からThreshold正規化値を計算し、両側由来の値±4 ULPを走査した。瞬時差が1e−4を超えた異なるThresholdの上位8候補について、そのThresholdを**全4秒に固定**して再比較した。両方に同じmainのCompressorを適用し、Ratio=4、Attack/Release=0 ms、Makeup=0 dB、Mix=100%。Knee=0、約1e−200、1e−12、1e−6、0.1、6 dBを比較する。Thresholdを各sampleへ追従させる検証ではない。

## 結果

![入力差と出力の不連続、全波形RMS](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/M3-cutoff-compressor-boundary/cutoff-exp-compressor-boundary.svg)

| レート | ケース | 抽出Threshold数 | f64誤差RMS最大 | f32誤差RMS最大 |
| --- | --- | ---: | ---: | ---: |
| 44100 | saw-bass | 8 | 0.000188821838 | 0.000188821838 |
| 44100 | slow-pad | 8 | 9.27244009e-05 | 9.27244003e-05 |
| 44100 | auto-cutoff-amount | 8 | 9.19816264e-05 | 9.19816306e-05 |
| 44100 | auto-reverb-mix | 8 | 9.27244009e-05 | 9.27244003e-05 |
| 48000 | saw-bass | 8 | 0.000180916351 | 0.000180916353 |
| 48000 | slow-pad | 0 | 候補なし | 候補なし |
| 48000 | auto-cutoff-amount | 8 | 8.58164202e-05 | 8.5816421e-05 |
| 48000 | auto-reverb-mix | 0 | 候補なし | 候補なし |
| 96000 | saw-bass | 8 | 0.00012814104 | 0.000128141039 |
| 96000 | slow-pad | 8 | 6.39081832e-05 | 6.39081805e-05 |
| 96000 | auto-cutoff-amount | 8 | 6.32947284e-05 | 6.32947266e-05 |
| 96000 | auto-reverb-mix | 8 | 6.39081832e-05 | 6.39081805e-05 |

最大RMSは44100 Hz・saw-bassで `0.00018882183799965661`（-74.48 dBFS）。Threshold正規化値は `0.53275717183066085`、Thresholdは `-28.03456969016035` dB。RMSの−80 dBFS上限を超えるためM2は不採用を維持する。

図の例は48 kHz saw-bass、Threshold正規化値0.53313867767237866（−28.011679339657281 dB）、Knee≈1e−200 dB。入力は約0.0397572221983415で、差は約7.63e−17にすぎない。同じ下流Compressorを通すと一方の出力が0へ落ち、この固定Thresholdの全4秒RMSは1.28316e−4となった。

この条件では、Compressorの下端線形利得との比較とdBへの対数換算の丸めが一致せず、極小の正Kneeによる除算が差を増幅する。入力生成の微小誤差だけでは最終波形の誤差上限を保証できない。対照Kneeの数値も全件保存した。

「候補なし」は探索した瞬時差からThreshold候補が抽出されなかったことを表し、出力誤差が厳密に0であるという意味ではない。初期乱数seedは両実装で同じ固定値。時間・位相・利得の事後調整は行わず、判定は左右それぞれの絶対誤差RMSとした。raw音声ファイルは比較後に削除し、条件・全数値・入力hash・17sampleの診断traceを保存した。

## 再現資料

- [全条件・探索結果・左右別RMSとpeak・入力hash・コンパイラ情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/M3-cutoff-compressor-boundary/measurements.json)。
- [cutoff-exp-compressor-boundary.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/M3-cutoff-compressor-boundary/cutoff-exp-compressor-boundary.rs)。
- [build-cutoff-compressor-boundary-attempt3.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/M3-cutoff-compressor-boundary/build-cutoff-compressor-boundary-attempt3.py)。
- [check-cutoff-compressor-boundary.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/M3-cutoff-compressor-boundary/check-cutoff-compressor-boundary.py)。
- [48000-saw-bass-trace.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/M3-cutoff-compressor-boundary/48000-saw-bass-trace.csv)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/M3-cutoff-compressor-boundary/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。

実行用Pythonから参照する `baseline/scripts/bench-standard.py` は固定main `d937f28`のものを用いる。
