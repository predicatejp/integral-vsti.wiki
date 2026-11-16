# EQの音響実験

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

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

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-fir-tradeoff.png|alt=FIRの特性とインパルス]]

インパルス図のみFIRの中心遅延を除いて重ねた。次の位相・群遅延図は因果的な応答のままであり、遅延補償していない。ToneでFIR中心より前にある係数の二乗和は全係数エネルギーの約2.5〜2.57%。これは聴感上のプリリンギングの大きさを直接表す尺度ではなく、前後への広がりを示す一指標である。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-phase-delay.png|alt=位相と群遅延]]

## EQ03: パラメーター変更時の応答

課題は、固定時に同じ特性の構造を操作中も同じと見なせるかを確かめることである。48 kHz、DC=0.25・1 kHz正弦波・4周波数の複合音を1秒準備した後、Bellのゲインまたは周波数を変更した。瞬時変更と10 msの値補間を別々に測った。周波数の補間は対数軸、ゲインはdB軸である。

DC入力で1 kHz/Q8/+12→0 dBを瞬時変更した場合、入力からの最大偏差はDF1=9.21e−15、TDF2=0.04257、SVF=0。TDF2の状態は係数変更後も以前の内部寄与を残すため、一時的な振動が現れる。10 msの補間はこの変動を減らすが、構造による差は残った。DCを保持した結果だけから、任意の入力や任意の時変条件での安定性を保証することはできない。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-parameter-transients.png|alt=パラメーター変更時のDC応答]]

## EQ04: f32の係数・状態・演算精度

課題は、精度を下げたときの低域・高Qの感度を比較することである。係数はf64で設計してからf32へ変換し、状態とサンプル演算をf32にした。44.1/48/96 kHz、中心20/80/1000/18000 Hz、±12 dB、Q=1/√2または8の48設定を調べた。524288サンプルのインパルスFFTとf64解析応答を比較した。

走査内の最大振幅誤差はDF1=1.644 dB、TDF2=1.539 dB、SVF=0.00310 dB。直接形の最大は96 kHz、20 Hz、+12 dB、Q8で発生した。SVFの最大は同レート・同周波数・Q8の−12 dBだった。f32へ変換したという事実だけでは、実用上の精度を一律に判断できない。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-f32-precision.png|alt=f32精度比較]]

## 元データ

[固定特性JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-static.json) · [インパルス/係数NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-static.npz) · [操作時JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-transient.json) · [操作時波形NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-transient.npz) · [f32 JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-f32-precision.json) · [f32複素応答NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-f32-precision.npz)

## EQ05: 高域Bellの形状選択

課題は、同じ中心・ゲインを指定しても高域の裾が方式によって変わることを示すことである。48 kHz、±12 dB、中心1/8/16/20 kHzとした。目標のdB半ゲイン帯域幅はそれぞれ1/8/8/5 kHz。アナログ原型、物理帯域幅を合わせた双一次変換、Nyquistゲイン指定、単純に同じ数値のQをRBJへ渡した条件を分けた。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-nyquist-shapes.png|alt=高域Bellの形状]]

16 kHz/+12 dB/帯域幅8 kHzでは、アナログ原型のNyquistゲインは3.486 dB。Nyquist指定法はこの値を満たし、双一次変換法は0 dBへ戻る。20 Hz〜20 kHzでのアナログ原型との差の最大は、帯域幅を合わせた双一次変換=1.766 dB、Nyquist指定=0.837 dB。同じ数値のQを直接指定する比較では5.524 dBだった。近似誤差の数値だけで好ましい音色は決まらず、何を目標形状にするかの選択になる。

[高域設計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-nyquist.json) · [複素応答NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-nyquist.npz)

## EQ06: 更新間隔と音響差

課題は、性能表の64sample保持がどの程度の波形変化を伴うかを示すことである。3段Toneの中央Bellを0.5 Hzで250〜4000 Hz、±9 dBに変化させ、48 kHzで1 kHz正弦波を入力した。2秒準備後の4秒で、各形式の毎sample係数更新を参照とした。64sample保持ではRMS差が参照出力比で−57.36 dB（DF1）、−57.29 dB（TDF2）、−57.13 dB（SVF）だった。差には係数を保持する間の操作時刻のずれも含む。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-control-rate.png|alt=EQの更新間隔]]

[更新間隔JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-control-rate.json)

## EQ07: FTZ/DAZと低域の精度

課題は、f32係数・状態の感度とサブノーマル処理を混同しないことである。96 kHzの20 Hz/±12 dB/Q8、1 kHz/+12 dB/Q=1/√2、18 kHz/+12 dB/Q8を、FTZ/DAZを明示的に無効・有効にして再計算した。起動時MXCSRは0x1f80、有効化後は0x9fc0。各524288サンプルのインパルス出力を比較した。

on/offの最大サンプル差は1.60e−35。20 Hz/+12 dB/Q8の最大振幅誤差はFTZ/DAZ有効でもDF1=1.644 dB、TDF2=1.539 dB、SVF=9.43e−5 dBで、低域の構造による感度は変わらなかった。一方、長い残響のごく小さい値はFTZ/DAZによって消え、通常のアンダーフローではサブノーマルが残る。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-ftz-daz.png|alt=FTZとDAZ]]

[浮動小数点環境と比較JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-ftz-daz.json) · [512sampleごとのtail最大値NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-ftz-daz.npz)

## EQ08: 固定時は安定でも、係数切替で発散する診断条件

課題は、各時点で極が単位円内にあることを、時変フィルタの安定性と取り違えないことである。これは通常のゆっくりしたEQオートメーションとは分けた診断である。48 kHz、Bell +12 dB/Q8を固定し、周波数の2値を交互に指定した。20↔200、80↔800、200↔4000、1000↔12000 Hzと、保持時間1/8/32/128/512/1200サンプルを走査した。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-time-varying-stability.png|alt=時変状態遷移の安定性]]

80↔800 Hzを128サンプルずつ交互に使う例では、固定極半径は約0.999672と0.996731で、どちらも1未満。しかし2区間を合成した状態遷移の固有半径はDF1/TDF2で4.300704、SVFで0.630593となった。0.25のインパルスを1回だけ入力して残りを無入力にしたRustの1秒出力では、最大絶対値はDF1=4.41e114、TDF2=4.34e114、SVF=0.250245だった。固定応答の数値精度、操作時の短い過渡、無入力での時変安定性は別の評価軸になる。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-time-varying-impulse.png|alt=単発入力後の切替]]

[全行列走査・Rust結果JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-time-varying-stability.json) · [1秒の出力NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-time-varying-stability.npz)

## EQ09: 振幅を保つ最小位相FIR

課題は、FIRのタップ数と線形位相の遅延を同一視しないことである。EQ02のTone・狭帯域Bassの4097タップを、SciPy 1.17.1の`minimum_phase(method='homomorphic', half=False, n_fft=524288)`で変換した。タップ数は維持し、同じ長さのFIRと比較する。

20 Hz〜20 kHzの振幅差は元の線形位相FIRに対して最大8.69e−7 dB。設計FFTを1048576点へ倍増した対照との差は最大1.93e−14 dB、係数差は5.56e−17未満だった。これは今回の2つのIRでの確認であり、任意のFIRに対する誤差上界ではない。比較FFTは262144点、48 kHzで周波数間隔0.1831 Hzとした。元の狭帯域FIRが持っていた約7.65 dBのIIR目標との差は、位相変換では改善しない。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-minimum-phase.png|alt=最小位相と線形位相]]

Toneの線形位相FIRは群遅延42.667 msで一定、エネルギー重心2048サンプル。最小位相版では重心0.4403サンプルとなり、群遅延は周波数によって−0.322〜0.951 msへ変わる。局所的な負の群遅延は、入力より先に出力が存在することを意味しない。両方とも因果的なFIRである。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-minimum-phase-impulse.png|alt=インパルスの前後分布]]

後図は主ピークの時刻を表示上だけ揃え、縦軸を±0.03へ拡大して側波形を見せた。主ピークの値は各図中に明記した。最小位相化は振幅を保ちつつ時間方向の分布を変えるため、線形位相が必要か、前側のリンギングや遅延を減らしたいかによって選択が変わる。

[設計条件・誤差・遅延JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-minimum-phase.json) · [両位相の係数NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-minimum-phase.npz)

## EQ10: 係数の線形補間と保持

課題は、係数生成の頻度を下げる際の音響差を、単純な値保持と分けて調べることである。EQ06と同じTone3段の中央Bellを、250〜4000 Hz・±9 dB・Q1.2で動かす。既知のLFOは0.5/3 Hz、48 kHz、入力1 kHz正弦波の振幅0.25。2秒の準備後、4秒について各実現形式の毎sample係数設計を参照とした。

| 64sample線形補間 | 0.5 HzのRMS差/参照RMS | 3 HzのRMS差/参照RMS | 3 Hzの最大絶対差 |
|---|---:|---:|---:|
| DF1 | −112.47 dB | −81.40 dB | 8.24e−5 |
| TDF2 | −112.70 dB | −81.62 dB | 8.29e−5 |
| SVF | −119.32 dB | −88.06 dB | 4.12e−5 |

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-interpolation.png|alt=EQ係数の補間]]

図は16/64/256sampleの区間を比較し、右側には64sample線形補間の差スペクトルを示す。4秒の周期Hann窓、入力振幅0.25基準である。これは指定した既知LFOの近似精度であり、任意の速さの操作に対する誤差上界ではない。

DC=0.25の対照も調べた。SVFは期待するLow shelf後のDC値から7.78e−16以内、毎sample設計との差は数値として0。DF1は期待値から2.41e−12以内だった。一方TDF2は、係数補間と毎sample設計との差が1.51e−6以内でも、期待するDC値から最大0.0003394の変動を持つ。補間が参照波形を近似する精度と、参照となる実現形式自身の過渡は区別する。

1sample区間の補間器は直接係数設計と一致することを3レート・3EQ種類・3形式で検証した。端点を次の区間へ引き継ぐ処理も同じ経路で確認している。

[全54条件の誤差JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-interpolation.json) · [差スペクトルNPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-interpolation.npz)

## EQ11: 通常設定での混合精度

課題は、f32の低域・高Q診断だけで通常設定の差まで推測しないことである。Tone3bandのTDF2とSVFについて、係数設計をf64に保ち、入出力・係数・状態・サンプル演算をf32にした。44.1/48/96 kHz、左右の周波数が異なる正弦波、±0.25一様雑音、単発インパルスの9条件を各方式で測った。非インパルスは2秒準備後の4秒、インパルスは全6秒を評価し、FTZ/DAZを有効にした。

f64入力を基準とし、f32側では処理前の入力量子化も差に含める。内部演算だけを切り離した比較とは区別する。

通常Toneでの最大絶対差はTDF2=7.90e−5、SVF=2.61e−7。96 kHzの雑音入力では、差のRMS/参照RMSはTDF2=−81.18 dB、SVF=−135.85 dBだった。これらは今回のTone設定の結果であり、EQ04の20 Hz/Q8で確認した直接形の大きい誤差を打ち消すものではない。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/mixed-precision-error.png|alt=混合精度の音響差]]

[45条件とf64実装照合JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/mixed-precision.json) · [48kHzインパルス複素応答NPZ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/mixed-precision.npz)

## EQ12: 入力周波数・帯域雑音・クリックによる補間差

課題は、1 kHz正弦波の補間差を他の入力へ一般化できるか確かめることである。EQ10の3段設定と既知LFOを維持し、80/1000/8000/18000 Hzの正弦波（ピーク0.25）、20〜20000 Hz帯域のGaussian雑音（RMS0.1）、2.125/3.125/4.125/5.125秒の単位クリックを比較した。48/96 kHz、LFO0.5/3 Hz、係数保持と線形補間はいずれも64sample。毎sample設計の同じ形式を参照とし、2秒準備後の4秒を評価する。未来の補間端点を保つため64sampleのガードを追加し、評価区間から除いた。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/control-input-dependence.png|alt=入力周波数に対する補間差]]

| 48 kHz・LFO3 Hz・線形補間 | 1 kHz正弦波 | 帯域雑音 | クリック | 6入力での最大絶対差 |
|---|---:|---:|---:|---:|
| DF1 | −81.40 dB | −86.41 dB | −92.69 dB | 8.24e−5 |
| TDF2 | −81.62 dB | −86.49 dB | −91.96 dB | 8.29e−5 |
| SVF | −88.06 dB | −87.13 dB | −101.96 dB | 7.66e−5 |

各dB値は差のRMS/参照出力RMS。今回の4周波数では1 kHz付近の差が大きかったが、SVFの帯域雑音は1 kHz正弦波よりRMS差が大きく、単一正弦波だけでは全入力の上限を表せない。96 kHzでは64sampleが0.667 msとなり、48 kHzの1.333 msより細かい時間分割になる。多くの条件で差は約12 dB小さくなった。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/control-input-transients.png|alt=雑音と短いクリック]]

[全192条件のJSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/control-input-dependence.json) · [固定条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/control-input-plan.json) · [雑音の1024sample窓](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/control-input-windows.npz) · [再現コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/code/analyze_control_inputs.py)

## EQ13: 打撃音の聴取例

70 Hzの減衰音と短い帯域雑音から合成した打撃を、0.75/2.75/4.75秒に配置した。48 kHz stereo・24-bit PCM・各6秒で、入力や方式を変えるごとの音量正規化は行わない。Phaser例を含む全25ファイルへ共通+1.69337 dBを掛け、丸め前の全体最大ピークを−1 dBFSにした。24-bit化の最大絶対差は5.97e−8未満。

EQ01のTone3（120 Hz Low shelf +6 dB/Q0.7071、1200 Hz Bell −8 dB/Q1.2、7000 Hz High shelf +4 dB/Q0.7071）を共通の振幅目標とする。IIRはTPT SVF、線形FIRは4097tap、最小位相FIRは同じ線形FIRのhomomorphic変換である。20〜20000 Hzの振幅差は線形FIR対IIRで最大0.04786 dB、最小位相対線形で8.69e−7 dB。

| 聴取ファイル | 時刻の扱い |
|---|---|
| [Dry](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/eq-percussion-dry.wav) | 合成した元の打撃 |
| [IIR](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/eq-percussion-iir.wav) | 元の出力時刻 |
| [最小位相FIR](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/eq-percussion-minimum.wav) | 元の因果的な出力時刻 |
| [線形位相FIR・整合版](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/eq-percussion-linear-aligned.wav) | 2048sample=42.667 msをオフラインで前へ移動し、主な打撃時刻を整合 |
| [線形位相FIR・因果版](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/audio/eq-percussion-linear-causal.wav) | 2048sampleの群遅延を保った出力 |

整合版も前リンギングを残しており、実時間処理で遅延を消せるという意味ではない。最初の打撃まで十分な無音を置き、移動によって聴取対象の前リンギングを切らない構成とした。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/listening-examples.png|alt=聴取例の波形と共通レベル]]

[全ファイルの設定・RMS・peak・SHA256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/listening-examples.json) · [合成・処理・WAV生成コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/code/create_listening_examples.py)

## EQ14: 高域Bellの0 dB近傍と帯域端の数値条件

課題は、EQ05の固定±12 dBで得られた形状を、連続値のGain入力まで使う場合の数値条件を明らかにすることである。既存のOrfanidis式の評価器をそのまま使い、44.1/48/96 kHz、中心20/80/1000/8000/16000/20000 Hzと0.49fs、Q0.5/1/4/10から有効な帯域幅を選んだ。さらに上側の半ゲイン帯域端がNyquistへ近づく条件として、有効帯域幅上限の99%を加えた。

1577設定について係数の有限性、極半径、DC・中心・Nyquistゲインを照合した。帯域幅上限は、アナログ半ゲイン端の関係から`BW < fN − f0²/fN`（fN=fs/2）である。数式の実装や許容入力の処理は変更していない。

| Gainの絶対値 | 設定数 | 有限な係数を返した数 | 直接式のassertで拒否した数 |
|---|---:|---:|---:|
| ちょうど0 dB | 83 | 83 | 0 |
| 1e−12〜12 dBの7水準・両符号 | 1162 | 1162 | 0 |
| 1e−14 dB・両符号 | 166 | 129 | 37 |
| 1e−16 dB・両符号 | 166 | 0 | 166 |

今回の有効な周波数・帯域設定では、±0.1 dBを含むGain絶対値1e−12／1e−9／1e−6／0.001／0.1／1／12 dBの7水準・両符号（1162設定）が全て有限な係数を生成した。

有限な係数の極半径は全て1未満。中心Gainの最大誤差は4.10e−11 dB、DCは1.59e−8 dB、Nyquist目標との差は9.72e−13 dB未満だった。±1e−14 dBの拒否は帯域幅上限99%の条件に集中した。±1e−16 dBでは倍率計算が1へ丸められ、式中の利得差が消える。ちょうど0は既存のidentity分岐で扱えるため、極小の非ゼロ値だけが別の経路になる。

[[logs/assets/effects-2026-11-05/eq_phaser/figures/eq-nyquist-numerical-domain.png|alt=0dB近傍の数値条件]]

これは聴感上の大きいGain誤差ではなく、ほぼunityの要求値を連続パラメーターとして受けた際の係数評価の問題である。この方式を実装へ選ぶ場合は、unity近傍を安定な式または精度に応じたidentity領域で扱う方針を合わせて決める必要がある。

[固定した数値範囲](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-nyquist-domain-plan.json) · [全設定の係数・極・制約誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/eq-nyquist-domain.json) · [監査コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/code/audit_nyquist_domain.py)

[WAVヘッダー・全hash・24-bit復号後のレベル検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/eq_phaser/data/listening-validation.json)
