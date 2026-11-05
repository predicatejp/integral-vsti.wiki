# EQの音響実験

[調査索引](Effects-2026-11-05) / [EQ](Effects-EQ-2026-11-05)

[EQ索引](Effects-EQ-2026-11-05) · [方式](Effects-EQ-Methods-2026-11-05) · [比較](Effects-EQ-Comparison-2026-11-05) · [参考資料](Effects-EQ-References-2026-11-05)

## EQ01: 同じ固定特性を持つ3構造

課題は、内部構造の比較を異なる周波数特性の比較と混同しないことである。44.1/48/96 kHz、Bell/Low shelf/High shelf、20/80/1000/8000/20000 Hz、−18/−6/0/+6/+18 dB、Q=0.5、1/√2、2、8の組合せ900設定で、32768サンプルのインパルス応答を比較した。DF1/TDF2/SVFのサンプル差はすべて1e−9未満だった。

独立したアナログ原型と双一次変換の複素応答に対し、48 kHz・131072サンプルの応答FFTでも照合した。矩形窓を使用し、レベル再正規化は行わない。3バンドのTone設定では複素応答の最大絶対差がDF1=2.80e−12、TDF2=3.06e−12、SVF=5.62e−15だった。これは有限長インパルスと浮動小数点演算を含む照合結果である。

Tone設定はLow shelf 120 Hz/+6 dB/Q=1/√2、Bell 1200 Hz/−8 dB/Q=1.2、High shelf 7000 Hz/+4 dB/Q=1/√2。狭帯域の対照はBell 80 Hz/−12 dB/Q=8とした。

## EQ02: FIRのタップ数・遅延・近似誤差

課題は、線形位相化のコストを明確にすることである。Toneと狭帯域Bellの目標振幅特性に対し、周波数サンプル32769点、`firwin2`内部65537点、Kaiser窓β=8.6で対称FIRを設計した。

| タップ数 | 48 kHzでの遅延 | Toneの最大振幅誤差 | 80 Hz/Q8の最大振幅誤差 |
|---:|---:|---:|---:|
| 257 | 128 samples / 2.667 ms | 2.678 dB | 11.412 dB |
| 1025 | 512 samples / 10.667 ms | 0.477 dB | 10.687 dB |
| 4097 | 2048 samples / 42.667 ms | 0.0479 dB | 7.637 dB |

誤差はFFT131072点（間隔0.3662 Hz）の20 Hz〜20 kHzにおける絶対dB差の最大値。狭い低域ノッチはこの窓付きFIRでは再現しにくい。タップ数だけでなく設計法・許容遅延・周波数ごとの重み付けも選択対象になる。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-fir-tradeoff.png|alt=FIRの特性とインパルス]]

インパルス図のみFIRの中心遅延を除いて重ねた。次の位相・群遅延図は因果的な応答のままであり、遅延補償していない。ToneでFIR中心より前にある係数の二乗和は全係数エネルギーの約2.5〜2.57%。これは聴感上のプリリンギングの大きさを直接表す尺度ではなく、前後への広がりを示す一指標である。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-phase-delay.png|alt=位相と群遅延]]

## EQ03: パラメーター変更時の応答

課題は、固定時に同じ特性の構造を操作中も同じと見なせるかを確かめることである。48 kHz、DC=0.25・1 kHz正弦波・4周波数の複合音を1秒準備した後、Bellのゲインまたは周波数を変更した。瞬時変更と10 msの値補間を別々に測った。周波数の補間は対数軸、ゲインはdB軸である。

DC入力で1 kHz/Q8/+12→0 dBを瞬時変更した場合、入力からの最大偏差はDF1=9.21e−15、TDF2=0.04257、SVF=0。TDF2の状態は係数変更後も以前の内部寄与を残すため、一時的な振動が現れる。10 msの補間はこの変動を減らすが、構造による差は残った。DCを保持した結果だけから、任意の入力や任意の時変条件での安定性を保証することはできない。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-parameter-transients.png|alt=パラメーター変更時のDC応答]]

## EQ04: f32の係数・状態・演算精度

課題は、精度を下げたときの低域・高Qの感度を比較することである。係数はf64で設計してからf32へ変換し、状態とサンプル演算をf32にした。44.1/48/96 kHz、中心20/80/1000/18000 Hz、±12 dB、Q=1/√2または8の48設定を調べた。524288サンプルのインパルスFFTとf64解析応答を比較した。

走査内の最大振幅誤差はDF1=1.644 dB、TDF2=1.539 dB、SVF=0.00310 dB。直接形の最大は96 kHz、20 Hz、+12 dB、Q8で発生した。SVFの最大は同レート・同周波数・Q8の−12 dBだった。f32へ変換したという事実だけでは、実用上の精度を一律に判断できない。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-f32-precision.png|alt=f32精度比較]]

## 元データ

[固定特性JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-static.json) · [インパルス/係数NPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-static.npz) · [操作時JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-transient.json) · [操作時波形NPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-transient.npz) · [f32 JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-f32-precision.json) · [f32複素応答NPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-f32-precision.npz)

## EQ05: 高域Bellの形状選択

課題は、同じ中心・ゲインを指定しても高域の裾が方式によって変わることを示すことである。48 kHz、±12 dB、中心1/8/16/20 kHzとした。目標のdB半ゲイン帯域幅はそれぞれ1/8/8/5 kHz。アナログ原型、物理帯域幅を合わせた双一次変換、Nyquistゲイン指定、単純に同じ数値のQをRBJへ渡した条件を分けた。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-nyquist-shapes.png|alt=高域Bellの形状]]

16 kHz/+12 dB/帯域幅8 kHzでは、アナログ原型のNyquistゲインは3.486 dB。Nyquist指定法はこの値を満たし、双一次変換法は0 dBへ戻る。20 Hz〜20 kHzでのアナログ原型との差の最大は、帯域幅を合わせた双一次変換=1.766 dB、Nyquist指定=0.837 dB。同じ数値のQを直接指定する比較では5.524 dBだった。近似誤差の数値だけで好ましい音色は決まらず、何を目標形状にするかの選択になる。

[高域設計JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-nyquist.json) · [複素応答NPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-nyquist.npz)

## EQ06: 更新間隔と音響差

課題は、性能表の64sample保持がどの程度の波形変化を伴うかを示すことである。3段Toneの中央Bellを0.5 Hzで250〜4000 Hz、±9 dBに変化させ、48 kHzで1 kHz正弦波を入力した。2秒準備後の4秒で、各形式の毎sample係数更新を参照とした。64sample保持ではRMS差が参照出力比で−57.36 dB（DF1）、−57.29 dB（TDF2）、−57.13 dB（SVF）だった。差には係数を保持する間の操作時刻のずれも含む。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-control-rate.png|alt=EQの更新間隔]]

[更新間隔JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-control-rate.json)

## EQ07: FTZ/DAZと低域の精度

課題は、f32係数・状態の感度とサブノーマル処理を混同しないことである。96 kHzの20 Hz/±12 dB/Q8、1 kHz/+12 dB/Q=1/√2、18 kHz/+12 dB/Q8を、FTZ/DAZを明示的に無効・有効にして再計算した。起動時MXCSRは0x1f80、有効化後は0x9fc0。各524288サンプルのインパルス出力を比較した。

on/offの最大サンプル差は1.60e−35。20 Hz/+12 dB/Q8の最大振幅誤差はFTZ/DAZ有効でもDF1=1.644 dB、TDF2=1.539 dB、SVF=9.43e−5 dBで、低域の構造による感度は変わらなかった。一方、長い残響のごく小さい値はFTZ/DAZによって消え、通常のアンダーフローではサブノーマルが残る。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-ftz-daz.png|alt=FTZとDAZ]]

[浮動小数点環境と比較JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-ftz-daz.json) · [512sampleごとのtail最大値NPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-ftz-daz.npz)

## EQ08: 固定時は安定でも、係数切替で発散する診断条件

課題は、各時点で極が単位円内にあることを、時変フィルタの安定性と取り違えないことである。これは通常のゆっくりしたEQオートメーションとは分けた診断である。48 kHz、Bell +12 dB/Q8を固定し、周波数の2値を交互に指定した。20↔200、80↔800、200↔4000、1000↔12000 Hzと、保持時間1/8/32/128/512/1200サンプルを走査した。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-time-varying-stability.png|alt=時変状態遷移の安定性]]

80↔800 Hzを128サンプルずつ交互に使う例では、固定極半径は約0.999672と0.996731で、どちらも1未満。しかし2区間を合成した状態遷移の固有半径はDF1/TDF2で4.300704、SVFで0.630593となった。0.25のインパルスを1回だけ入力して残りを無入力にしたRustの1秒出力では、最大絶対値はDF1=4.41e114、TDF2=4.34e114、SVF=0.250245だった。固定応答の数値精度、操作時の短い過渡、無入力での時変安定性は別の評価軸になる。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-time-varying-impulse.png|alt=単発入力後の切替]]

[全行列走査・Rust結果JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-time-varying-stability.json) · [1秒の出力NPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-time-varying-stability.npz)

## EQ09: 振幅を保つ最小位相FIR

課題は、FIRのタップ数と線形位相の遅延を同一視しないことである。EQ02のTone・狭帯域Bassの4097タップを、SciPy 1.17.1の`minimum_phase(method='homomorphic', half=False, n_fft=524288)`で変換した。タップ数は維持し、同じ長さのFIRと比較する。

20 Hz〜20 kHzの振幅差は元の線形位相FIRに対して最大8.69e−7 dB。設計FFTを1048576点へ倍増した対照との差は最大1.93e−14 dB、係数差は5.56e−17未満だった。これは今回の2つのIRでの確認であり、任意のFIRに対する誤差上界ではない。比較FFTは262144点、48 kHzで周波数間隔0.1831 Hzとした。元の狭帯域FIRが持っていた約7.65 dBのIIR目標との差は、位相変換では改善しない。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-minimum-phase.png|alt=最小位相と線形位相]]

Toneの線形位相FIRは群遅延42.667 msで一定、エネルギー重心2048サンプル。最小位相版では重心0.4403サンプルとなり、群遅延は周波数によって−0.322〜0.951 msへ変わる。局所的な負の群遅延は、入力より先に出力が存在することを意味しない。両方とも因果的なFIRである。

[[assets/effects-2026-11-05/eq_phaser/figures/eq-minimum-phase-impulse.png|alt=インパルスの前後分布]]

後図は主ピークの時刻を表示上だけ揃え、縦軸を±0.03へ拡大して側波形を見せた。主ピークの値は各図中に明記した。最小位相化は振幅を保ちつつ時間方向の分布を変えるため、線形位相が必要か、前側のリンギングや遅延を減らしたいかによって選択が変わる。

[設計条件・誤差・遅延JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-minimum-phase.json) · [両位相の係数NPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-minimum-phase.npz)

## EQ10: 係数の線形補間と保持

課題は、係数生成の頻度を下げる際の音響差を、単純な値保持と分けて調べることである。EQ06と同じTone3段の中央Bellを、250〜4000 Hz・±9 dB・Q1.2で動かす。既知のLFOは0.5/3 Hz、48 kHz、入力1 kHz正弦波の振幅0.25。2秒の準備後、4秒について各実現形式の毎sample係数設計を参照とした。

| 64sample線形補間 | 0.5 HzのRMS差/参照RMS | 3 HzのRMS差/参照RMS | 3 Hzの最大絶対差 |
|---|---:|---:|---:|
| DF1 | −112.47 dB | −81.40 dB | 8.24e−5 |
| TDF2 | −112.70 dB | −81.62 dB | 8.29e−5 |
| SVF | −119.32 dB | −88.06 dB | 4.12e−5 |

[[assets/effects-2026-11-05/eq_phaser/figures/eq-interpolation.png|alt=EQ係数の補間]]

図は16/64/256sampleの区間を比較し、右側には64sample線形補間の差スペクトルを示す。4秒の周期Hann窓、入力振幅0.25基準である。これは指定した既知LFOの近似精度であり、任意の速さの操作に対する誤差上界ではない。

DC=0.25の対照も調べた。SVFは期待するLow shelf後のDC値から7.78e−16以内、毎sample設計との差は数値として0。DF1は期待値から2.41e−12以内だった。一方TDF2は、係数補間と毎sample設計との差が1.51e−6以内でも、期待するDC値から最大0.0003394の変動を持つ。補間が参照波形を近似する精度と、参照となる実現形式自身の過渡は区別する。

1sample区間の補間器は直接係数設計と一致することを3レート・3EQ種類・3形式で検証した。端点を次の区間へ引き継ぐ処理も同じ経路で確認している。

[全54条件の誤差JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-interpolation.json) · [差スペクトルNPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/eq-interpolation.npz)

## EQ11: 通常設定での混合精度

課題は、f32の低域・高Q診断だけで通常設定の差まで推測しないことである。Tone3bandのTDF2とSVFについて、係数設計をf64に保ち、入出力・係数・状態・サンプル演算をf32にした。44.1/48/96 kHz、左右の周波数が異なる正弦波、±0.25一様雑音、単発インパルスの9条件を各方式で測った。非インパルスは2秒準備後の4秒、インパルスは全6秒を評価し、FTZ/DAZを有効にした。

通常Toneでの最大絶対差はTDF2=7.90e−5、SVF=2.61e−7。96 kHzの雑音入力では、差のRMS/参照RMSはTDF2=−81.18 dB、SVF=−135.85 dBだった。これらは今回のTone設定の結果であり、EQ04の20 Hz/Q8で確認した直接形の大きい誤差を打ち消すものではない。

[[assets/effects-2026-11-05/eq_phaser/figures/mixed-precision-error.png|alt=混合精度の音響差]]

[45条件とf64実装照合JSON](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/mixed-precision.json) · [48kHzインパルス複素応答NPZ](https://github.com/predicatejp/sample-vsti/wiki/assets/effects-2026-11-05/eq_phaser/data/mixed-precision.npz)
