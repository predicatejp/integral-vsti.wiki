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

誤差は20 Hz〜20 kHzの絶対dB差の最大値。狭い低域ノッチはこの窓付きFIRでは再現しにくい。タップ数だけでなく設計法・許容遅延・周波数ごとの重み付けも選択対象になる。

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
