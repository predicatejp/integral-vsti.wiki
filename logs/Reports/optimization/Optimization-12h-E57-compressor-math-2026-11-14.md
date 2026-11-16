# E57: エフェクトで使う指数・対数の実行時間

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

Compressorの音量検出とゲイン復元、DistortionのGain換算について、同じ実入力範囲で標準数学関数を比較した。数式を変換しても関数の実行時間はOSで大きく異なり、単一の置換式を両OSへ適用する根拠にはならない。

![数学関数の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/effects-e57-compressor-math.svg)

10ブロックで全方式と両OSの実行順を毎回無作為化し、各実行に100msのburn-in、ブロック間に5秒の間隔を設けた。各測定は256入力×32768反復。入力は音量検出が2⁻¹⁰〜2¹⁰、圧縮量が0〜80dB、Distortion Gainが0〜48dB。CPU 0、seed 2026111357。Linux GNUとWindows MSVCの同じCPU上のWine 11実行を比較する。

図は1演算あたりの平均±標準偏差で、ループを含む時間。各OS内で同じブロックの値を対応付けた両側t検定を行い、12比較へHolm補正を適用した。全測定値・順序・時刻・自由度9のt値と信頼区間はJSONへ保存した。

|OS|変更前→変更後|変更前 ns/op|変更後 ns/op|対応差 ns/op|Holm p|
|---|---|---:|---:|---:|---:|
|linux|detect-log10 → detect-log2|4.134|2.336|-1.799|6.8e-21|
|linux|detect-log10 → detect-ln|4.134|2.490|-1.644|1.06e-19|
|linux|gain-exp2 → gain-exp|1.784|2.661|+0.877|1.06e-19|
|linux|gain-exp2 → gain-pow10|1.784|6.472|+4.688|6.08e-25|
|linux|drive-pow10 → drive-exp2|6.469|1.784|-4.685|8.7e-25|
|linux|drive-pow10 → drive-exp|6.469|2.613|-3.856|7.82e-18|
|windows|detect-log10 → detect-log2|2.743|4.143|+1.400|1.59e-20|
|windows|detect-log10 → detect-ln|2.743|2.693|-0.050|6.39e-10|
|windows|gain-exp2 → gain-exp|27.401|2.929|-24.472|1.02e-31|
|windows|gain-exp2 → gain-pow10|27.401|10.385|-17.016|2.34e-28|
|windows|drive-pow10 → drive-exp2|10.386|27.338|+16.952|7.05e-29|
|windows|drive-pow10 → drive-exp|10.386|2.927|-7.459|1.49e-25|

Windowsの圧縮ゲインはexp2からexpへ変えると24.47ns短縮した。Linuxでは同じ置換が0.88ns遅くなるため、Windows側の式だけを変更するE60で実DSPを比較する。音量検出のlog2への置換はLinuxで1.80ns短縮し、Windowsでは1.40ns遅くなった。Linux側だけを変更するE61で比較する。

Distortion GainはWindowsでexpが速く、Linuxではexp2が速い。ただしADAAの差商と後段の高Gain EQを通すとf32の単発誤差が1e-4を超える条件があり、E58の数値比較を併せて判断する。

実験資料: [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/measurements.json)、[計測ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/compressor-math-probe.rs)、[実行手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/run-compressor-math-probe.py)、[ビルド手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/build-compressor-math-probe.py)、[図の生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/plot-compressor-math.py)。

## 再現資料

- [全ブロック・順序・統計量・コンパイラ情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/measurements.json)。
- [compressor-math-probe.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/compressor-math-probe.rs)。
- [run-compressor-math-probe.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/run-compressor-math-probe.py)。
- [build-compressor-math-probe.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/build-compressor-math-probe.py)。
- [plot-compressor-math.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/plot-compressor-math.py)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/E57-compressor-math/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。

実行用Pythonから参照する `baseline/scripts/bench-standard.py` は固定main `d937f28`のものを用いる。
