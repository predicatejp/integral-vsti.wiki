# 無変調Osc1のADAA2周波数特性（2026-11-03）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

対象コミット：`04c276be9c978d8d784cbfa863b9871b6b09be34`（位相変調ADAAの聴取試験版）。

## 現試作の実動作

`Voice::generate_sample`は、対応するFMノブが0の場合、発振器へ`PhaseSmoothing::None`を渡す。
そのためPM Smoothを2ndにしても、FM=0のOsc1はADAAなしと同じ波形を出力する。
44.1／48／96 kHzの計358条件で、音源全体の2ndとNoneを各4096サンプル比較し、最大サンプル差は0だった。
ADAA2を既定にするだけなら、この無変調時の振幅・位相特性は変わらない。

## 無変調でもADAA2を常時適用した場合

比較用にOscillatorを直接駆動し、`phase_modulation=0`、`smoothing=Second`を与えた。
この場合は振幅にsinc²の減衰、位相に1サンプルの遅延が現れる。
下図の黒破線が現試作のFM=0、色付き実線が常時適用の理論値、丸印が実装の測定値。

[[logs/assets/pm-adaa2-unmodulated-2026-11-03/response.png|alt=無変調Osc1の振幅・位相周波数特性]]

振幅比の理論値：

| 周波数成分 | 44.1 kHz | 48 kHz | 96 kHz |
| --- | ---: | ---: | ---: |
| 1 kHz | -0.015 dB | -0.012 dB | -0.003 dB |
| 5 kHz | -0.369 dB | -0.311 dB | -0.078 dB |
| 10 kHz | -1.495 dB | -1.258 dB | -0.311 dB |
| 15 kHz | -3.442 dB | -2.886 dB | -0.703 dB |
| 20 kHz | -6.336 dB | -5.280 dB | -1.258 dB |

遅延は44.1 kHzで22.676 µs、48 kHzで20.833 µs、96 kHzで10.417 µs。
Nyquist周波数での理論振幅比は`(2/π)²`、約−7.845 dB。

## 現在の計算式からの導出

波形を`w(p)`、周期単位の位相を`p`、2階原始関数を`F2`（`F2''=w`）、一定の位相増分を`d=f0/fs`とする。
無変調では3点が等間隔なので、実装の2階分割差分は次になる。

```text
y[n] = {F2(p[n]) − 2 F2(p[n]−d) + F2(p[n]−2d)} / d²
```

波形の第k倍音、周波数`f=k f0`に対する比は次のとおり。

```text
H(f) = exp(−j 2π f/fs) × {sin(π f/fs) / (π f/fs)}²
振幅[dB] = 40 log10 |sin(π f/fs) / (π f/fs)|
相対位相[度] = −360 f/fs
```

これは一定速度で進む位相についての導出であり、周波数成分は基本周波数だけでなく各倍音も意味する。
位相変調で3点の間隔が変化する場合は、この固定の伝達関数でチェーン全体を表せない。

## 周期波4種類の照合

48 kHz、基本周波数440.91796875 Hz、Unison=1、Detune=0で、Sine／Triangle／Square／Sawの保持倍音を比較した。
音量の再正規化を加えず、同じ波形のADAAなしを基準に各FFT係数の振幅比を求めた。
4波形とも、保持倍音は同じ周波数に対して同じ減衰曲線に乗る。

[[logs/assets/pm-adaa2-unmodulated-2026-11-03/harmonics.png|alt=周期波4種類の保持倍音に対するADAA2の減衰]]

## 測定条件と精度

- Linux x86_64、Intel Core i9-14900K、Rustの最適化ビルド、f64。
- リポジトリのOscillator／Synthesizerとコミット済みの波形・原始関数テーブルを直接使用。
- Fs=44,100／48,000／96,000 Hz。20 Hz〜0.49 Fsの対数グリッドを32768点DFTの周波数ビンへ丸め、重複を除いた358条件。
- Oscillatorは1発振器、位相Zero、変調量0。先頭32サンプルを捨て、32768サンプルを測定。コヒーレントな正弦波の複素DFT係数の比から振幅・位相を計算。
- 音源全体の比較はSineプリセット、Osc1のみ出力、FM=0、Filter=None、Clipper=None。各測定周波数をNote Onのチューニングで与え、Noneと2ndを4096サンプル比較。両経路に共通の音量処理・出力遅延を含む。
- 倍音の測定は32768点FFT、基本波ビン301、先頭32サンプルを破棄。保持倍音の20 kHz以下、ADAAなしのDFT振幅が10⁻⁶を超える成分を抽出。
- 20 Hz〜20 kHzの正弦波振幅比と理論値の最大差：1.68e-06 dB。Sineの既存線形補間と原始関数側の区分3次補間の差を含む。
- 全正弦波条件の位相差の理論値からの最大誤差：1.59e-12度。
- 4波形の倍音振幅比と理論値の最大差：1.68e-06 dB。

## 測定記録

- [358条件の測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-unmodulated-2026-11-03/response.csv)
- [倍音ごとの測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-unmodulated-2026-11-03/harmonics.csv)
- [条件と数値集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-unmodulated-2026-11-03/summary.json)
- [周波数特性図 SVG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-unmodulated-2026-11-03/response.svg)
- [倍音比較図 SVG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-unmodulated-2026-11-03/harmonics.svg)

背景資料：[Gabrielli et al., Antiderivative Antialiasing for Arbitrary Waveform Generation (2022)](https://dangelo.audio/taslp-antialias-waveform)。上記伝達関数と数値は、本実装の分割差分からの導出・測定結果。
