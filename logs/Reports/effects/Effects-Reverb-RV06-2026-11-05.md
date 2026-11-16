# RV06: FFT畳み込みのコールバック時間分布

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV06

このページのCPU表・図は初回探索（実時間burn-in 10 ms以上）の記録。[同じ全条件を3秒burn-inで確認した結果](Effects-Reverb-Confirmation-2026-11-05#rv06)を別に保存している。

## 問い

平均負荷を下げる大きいFFT分割は、短いホストバッファで1回の処理時間をどの程度増やすか。平均と処理の集中を別々に測る。

## 計測

RV03のhalf-spectrum版、96000点IR、48kHz/f64/stereo。32/128/256frame、準備2秒＋4秒分、10無作為化ブロック、5秒間隔。各呼び出しの前後をInstantで計時し、時間配列への保存はその区間の外へ置く。平均ns/frameは全呼び出し時間の和をframe数で割った。ループ全体の壁時計時間とbypassも残した。

分位点は各実行内のコールバック分布へlinear interpolationで計算。表のp99は10実行のp99の中央値、maxは全実行の観測最大。分位点は記述統計として扱う。平均時間の15比較は事前登録し、対応t検定とHolm補正を全JSONへ保存した。

処理は事前確保した音声を連続して呼び出して測る。時間にはOSの割込み・スケジューリングと観測時計の費用も含む。ここでの最大値は観測値であり、実時間実行の上限保証にはならない。

[[logs/assets/effects-2026-11-05/reverb/rv06/callback-load-distribution.png|alt=Convolution mean and p99 callback load]]

[[logs/assets/effects-2026-11-05/reverb/rv06/callback-periodicity.png|alt=Periodic FFT workload at partition boundaries]]

## 32frameの比較

32frameの音声時間は666.667µs。単位ns/frameは左右1組、p99/maxはµs。

| 構成 | 平均ns/frame | p99中央値µs | 観測maxµs | 追加遅延ms |
| --- | ---: | ---: | ---: | ---: |
| bypass_0 | 0.527 | 0.032 | 13.171 | 0.000 |
| fft_64 | 2458.293 | 167.404 | 203.379 | 1.333 |
| fft_256 | 621.040 | 162.057 | 193.894 | 5.333 |
| fft_1024 | 188.895 | 189.763 | 227.556 | 21.333 |
| hybrid_64 | 2487.334 | 168.335 | 211.692 | 0.000 |
| hybrid_256 | 713.048 | 163.073 | 212.745 | 0.000 |
| hybrid2_64 | 405.468 | 169.969 | 200.455 | 0.000 |

`burn_in_ns`にはburn-inループに加え、測定直前のresetと2秒分の準備処理までを含む。ループ自体は10ms以上を満たす。

## 判断材料

- uniform P=64→1024で平均費用は大きく減ったが、p99の1回の処理は短縮しなかった。大きい分割は少ない回数へ仕事をまとめる。
- この2秒IRでは、小さいPの頻繁な積和と大きいPのFFTが異なる費用を持ち、短い32frameでは観測p99がいずれも約160〜190µsになった。
- 2段hybridは追加遅延0で平均負荷を下げたが、後半の大きいFFTの集中は残る。平均CPU・遅延・短いコールバックの時間分布を一緒に選ぶ必要がある。
- 32/128/256frameの全21条件を保存した。bypassを機械的に差し引いていない。

## 照合・再現資料

1/31/32/127/128/256/511frameの49条件でRV03と音声checksum/peak/RMS/latency/状態量が一致し、時間配列の和と測定値も一致した。

- [全コールバック時間・平均時間検定・順序](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv06/performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv06/performance-plan.json)
- [全分位点・最大値・超過件数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv06/callback-statistics.json)、[図の時系列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv06/callback-traces.npz)
- [分割照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv06/validation.json)、[実験ソースと手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv06/reproduction.tar.gz)
