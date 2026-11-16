# DM19：2D rotationの状態精度と1時間のLFOドリフト

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [LFOの方式比較](Effects-Modulation-LFO-2026-11-06)

DM18で調べた直接2D rotationについて、状態と保存係数のf32／f64を比較する。44.1／48／96 kHz × 基準0.1／0.7／5 Hz × 固定／Rate操作の18条件をすべて1時間進め、毎秒の状態を保存する。速度の反復測定ではなく、同じ漸化式の長期精度を扱う。

## 数式と精度の範囲

`s[n+1] = s[n] cΔ + c[n] sΔ`、`c[n+1] = c[n] cΔ − s[n] sΔ`。両式は更新前の状態を使い、`sΔ=sin(2πΔ)`、`cΔ=cos(2πΔ)`。初期位相は0.173周期で、現在値を生成してから状態を更新する。再正規化や状態の再生成を加えない。

設計値とsin/cosはf64で計算し、初期状態と保存係数を対象の精度へ丸める。f32版は乗算・加減算・状態がf32、f64版はすべてf64である。両版の周波数指示は同じf64値とし、角度を求める前の入力の量子化を混ぜない。

1直下のbinary32の間隔は2^-24なので、round-to-nearestで`1−cos(2πΔ) < 2^-25`ならcos係数が1へ丸められる。低周波でこの条件に入る場合、丸めた係数を正確な実数として扱った回転の半径倍率は`√(1+sΔ²)`で1を超える。状態の各演算にも丸めがあるため、実際の半径変化とこの係数だけの予測を別々に記録する。

係数だけの半径予測は初期半径に`exp(Σ log(hypot(sΔ,cΔ)))`を掛ける。`log(hypot)`は1付近の相殺を避け、`0.5*log1p((cΔ−1)(cΔ+1)+sΔ²)`から評価する。この予測は各sampleの状態演算を無限精度とした比較対象である。

## Rate操作と観測

操作はDM18と同じ4秒周期の三角形で基準Rateの0.5〜2倍とし、絶対sample番号の64sample境界で係数を更新する。状態を保持し、新係数はそのsampleの状態更新から使う。固定Rateでは初期係数を保持する。

基準位相は同じ離散f64増分のsampleごとの補償和である。毎秒、半径誤差、基準に対する位相差（−0.5〜0.5周期へ折返し）、sine出力差、半径を1へ正規化したsine差、係数だけの半径・位相予測を保存する。係数による位相差は`atan2(sΔ,cΔ)/(2π)−Δ`の積算で、初期状態の角度丸めは含まない。最大値は保存したチェックポイント上の値である。x86_64の浮動小数点制御は0x1f80（最近傍丸め、FTZ/DAZ off）に固定する。

毎秒のcheckpointはn回の更新後、すなわちsample nの生成前の状態であり、同じ行の保存係数は直前区間で使ったものを記録する。短いtraceはsample nのRate変更を適用してから係数を記録する。このためRate変更とcheckpointが重なる時刻では、状態は同じ時点でも記録係数の区間が異なり得る。

別の短い照合では各条件のframe 0〜4097（4097更新・4098状態）をRustから出し、記録した係数を使うNumPyの独立したf32／f64漸化式と照合する。各積と和を対象の精度へ丸め、更新前の状態から2出力を求める。

## 再現

```sh
sh delay_modulation/lfo_precision/build.sh
python3 delay_modulation/lfo_precision/analyze.py
python3 delay_modulation/lfo_precision/report_publication.py
```

一次資料はJulius O. Smith, *Physical Audio Signal Processing*, [Digital Sinusoid Generators](https://dsprelated.com/freebooks/pasp/Digital_Sinusoid_Generators.html)。同資料の2D rotationの式を独立に記述した。本文のbinary32の係数丸め境界と係数ノルムの解析は、その式へ対象の浮動小数点表現を適用した導出である。modified coupled formなど他の再帰式とは区別する。

Rustと解析コードはAGPL-3.0-only、著作権者Yusuke Oda。
