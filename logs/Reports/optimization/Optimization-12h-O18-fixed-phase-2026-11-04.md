# O18: 64bit固定小数点位相と整数LUT索引

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と設計

f64の位相加算と周期境界補正を、1周期=2⁶⁴のu64加算へ置き換える。第一案は読出し直前にf64へ戻し、第二案はSineの象限・テーブル位置・補間率を整数の上位bitから直接取得する。ADAAの初期履歴には従来のf64位相増分を使い、保持位相がwrapした量はADAA履歴にも適用する。基点は`696e505`。

## 速度

Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。10ブロックで変更前後を無作為な順序で実行し、各実行10 ms以上のburn-in、ブロック間5秒。対応のある両側t検定と同時測定ケース全体のHolm補正を使い、有意水準は0.05。±は標準偏差。外れ値の除去は行わない。

### f64へ戻して従来のLUTを読む

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 37.159 ± 0.280 | 40.147 ± 0.294 | 2.988 ± 0.266 | +8.04% | 35.480 (9) | 2.22e-10 |
| saw-chords | 365.227 ± 2.214 | 389.496 ± 10.451 | 24.269 ± 10.620 | +6.64% | 7.226 (9) | 4.941e-05 |
| slow-pad | 468.160 ± 1.999 | 490.104 ± 2.036 | 21.945 ± 2.591 | +4.69% | 26.783 (9) | 2.047e-09 |
| phase-mod-bell | 175.714 ± 0.765 | 197.851 ± 1.060 | 22.137 ± 1.340 | +12.60% | 52.239 (9) | 8.67e-12 |
| auto-phase-mod | 208.100 ± 5.547 | 232.306 ± 2.182 | 24.206 ± 6.456 | +11.63% | 11.856 (9) | 1.707e-06 |

[[logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase.png|alt=固定小数点だけ]]

### SineのLUT索引も整数化

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 37.269 ± 0.946 | 36.636 ± 0.343 | -0.633 ± 1.121 | -1.70% | -1.785 (9) | 0.108 |
| saw-chords | 367.039 ± 1.588 | 379.090 ± 1.761 | 12.051 ± 1.743 | +3.28% | 21.864 (9) | 1.653e-08 |
| phase-mod-bell | 175.007 ± 0.921 | 190.710 ± 2.081 | 15.703 ± 1.251 | +8.97% | 39.682 (9) | 1.427e-10 |
| sine-unison-2 | 301.900 ± 1.596 | 293.640 ± 1.135 | -8.260 ± 1.637 | -2.74% | -15.958 (9) | 1.316e-07 |
| sine-unison-3 | 310.659 ± 1.393 | 297.544 ± 1.597 | -13.115 ± 1.615 | -4.22% | -25.685 (9) | 4.95e-09 |
| sine-unison-5 | 331.856 ± 1.707 | 307.434 ± 3.383 | -24.421 ± 4.149 | -7.36% | -18.614 (9) | 5.127e-08 |
| sine-unison-7 | 351.273 ± 2.598 | 316.906 ± 3.241 | -34.367 ± 3.519 | -9.78% | -30.883 (9) | 1.15e-09 |

[[logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase-sine.png|alt=整数Sine索引]]

Sineユニゾンは2.74〜9.78%短縮したが、Saw和音は3.28%、PMベルは8.97%有意に悪化した。追加ユニゾンケースは標準和音設定からSine・Unison=2/3/5/7・Detune=15cent・Width=70%へ変更したもの。

## 6秒の最終音声比較

stress 4ケース×3レートの最大差は7.057×10⁻⁴（−63.0 dBFS）だった。96 kHzの高負荷設定で最大となり、0.001までの余裕が小さい。

[[logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase-stress/absolute-error.png|alt=stress比較]]

最悪点の直前では、Triangleモジュレータの位相差約10⁻¹²周期が、F2差商の相殺で5.88×10⁻⁸の生波形差へ増幅した。該当3点の全幅は3.94459×10⁻⁴周期、最小間隔は2.63504×10⁻⁷周期。この差が次のTriangle位相変調へ伝わり約1.03×10⁻⁷となり、SVFと高ゲインでさらに増幅した。

## 30分の持続音

MIDI音高0/12/24/36/48/60/69/84/96/108/120/127と44.1/48/96 kHzを組み合わせ、既存のf64反復加算とu64反復加算を30分間比較した。1秒ごとの保持位相差の最大値は3.945×10⁻⁹周期だった。

[[logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase-long.png|alt=長時間の位相差]]

さらに最終1秒の全サンプルを既存の帯域テーブルで読み、波形の最大差を確認した。MIDI 0／96 kHzではSquareが4.735×10⁻⁵、Sawが4.692×10⁻⁵となった。32声を同位相で加算し、Osc1とMasterがそれぞれ+12 dB、AHDSR=1、Filter/Clipper=Noneという設定では、最終差はSquare=0.0120、Saw=0.0206となり、0.001を超える。

[[logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase-wave-long.png|alt=長音の波形差]]

長時間の絶対波形差が目標を超え、通常のSaw/PM処理も遅くなるため、この方式は採用しない。

[第一案の全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase.json)・[第二案の全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase-sine.json)・[第一案の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase.patch)・[第二案の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase-sine.patch)・[ユニゾン測定ケース追加](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/sine-unison-suite.patch)・[stress全比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase-stress/audio.json)・[ADAA差分トレース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase-trace/largest.json)・[長音の位相差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase-long.csv)・[長音の波形差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O18-fixed-phase/fixed-phase-wave-long.csv)
