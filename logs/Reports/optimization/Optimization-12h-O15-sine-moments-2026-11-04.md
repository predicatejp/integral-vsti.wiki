# O15: SineのADAA2を局所モーメントで求める

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と方法

近接した3位相からADAA2を求める場合、2階原始関数を3回読み、その差を除算する。Sineの局所形状が既知であることを使い、1区間の波形値・微分と7次モーメントから平均を計算する。Sine以外と3点の幅が0.15周期を超える場合は従来の差商を使う。比較元は`696e505`。

3点の重心を原点とした座標をx,y,zとし、x+y+z=0、h2=−(xy+xz+yz)、h3=xyzと置く。τ=2πとして、重心での波形値fと微分f′を次の重みで合成する。

```
even = 1 − τ² h2 / 12 + τ⁴ h2² / 360 − τ⁶ (h2³ + h3²) / 20160
odd  = −τ² h3 / 60 + τ⁴ h2 h3 / 1260 − τ⁶ h2² h3 / 60480
ADAA2 ≈ f × even + f′ × odd
```

完全対称式h_nはh2*h_(n−2)+h3*h_(n−3)で再帰的に表せる。三角形上の平均はE[u^n]=2h_n/((n+1)(n+2))となるため、上の係数を得る。式と折返し時の微分の符号は別担当が独立に検算した。理想Sineの7次打切り誤差は、幅L≤0.15に対してτ⁸×13L⁸/(32805×40320)以下、最大約6.12×10⁻⁹となる。既存テーブルの誤差と既存差商の相殺は別に測定する。

## 速度

Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。最終案は20ブロック、初期3案は10ブロックで変更前後を無作為な順序で実行し、各実行10 ms以上のburn-in、ブロック間5秒。対応のある両側t検定と同時測定ケース全体のHolm補正を使い、有意水準は0.05。±は標準偏差。外れ値の除去は行わない。

初期案はh=1の全波形へ9次・幅0.05周期で適用し、PMベルが0.47%悪化した。Sineだけへ9次・幅0.2周期で適用するとPMベル5.17%、autoPM4.56%短縮した。7次・幅0.15周期では6.50%／5.40%短縮し、さらに重心の3除算を定数の逆数との積にすると下表の結果となった。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 36.991 ± 0.181 | 36.887 ± 0.259 | -0.105 ± 0.314 | -0.28% | -1.488 (19) | 1 |
| saw-bass | 61.681 ± 0.162 | 61.825 ± 0.476 | 0.144 ± 0.492 | +0.23% | 1.305 (19) | 1 |
| triangle-pluck | 113.550 ± 0.871 | 113.682 ± 0.714 | 0.131 ± 1.129 | +0.12% | 0.520 (19) | 1 |
| square-lead | 61.143 ± 0.401 | 61.055 ± 0.121 | -0.088 ± 0.406 | -0.14% | -0.969 (19) | 1 |
| saw-chords | 363.224 ± 1.999 | 365.211 ± 2.824 | 1.986 ± 3.567 | +0.55% | 2.490 (19) | 0.2407 |
| slow-pad | 464.341 ± 1.193 | 466.586 ± 3.907 | 2.246 ± 4.022 | +0.48% | 2.497 (19) | 0.2407 |
| three-osc-keys | 304.884 ± 2.700 | 306.735 ± 5.323 | 1.851 ± 6.099 | +0.61% | 1.357 (19) | 1 |
| phase-mod-bell | 174.761 ± 0.463 | 155.041 ± 0.490 | -19.720 ± 0.713 | -11.28% | -123.660 (19) | 9.777e-28 |
| soft-bass | 86.556 ± 0.386 | 86.530 ± 0.652 | -0.026 ± 0.803 | -0.03% | -0.145 (19) | 1 |
| hard-lead | 72.420 ± 1.569 | 71.843 ± 0.442 | -0.577 ± 1.655 | -0.80% | -1.559 (19) | 1 |
| idle-pad | 139.167 ± 1.254 | 141.280 ± 2.124 | 2.114 ± 2.567 | +1.52% | 3.682 (19) | 0.0301 |
| phase-mod-triangle | 189.429 ± 0.669 | 190.638 ± 1.766 | 1.209 ± 1.827 | +0.64% | 2.958 (19) | 0.1049 |
| phase-mod-square | 189.259 ± 0.333 | 191.598 ± 1.239 | 2.339 ± 1.382 | +1.24% | 7.570 (19) | 7.534e-06 |
| phase-mod-saw | 188.468 ± 0.898 | 189.423 ± 0.931 | 0.955 ± 1.251 | +0.51% | 3.413 (19) | 0.04663 |
| auto-cutoff | 377.840 ± 2.132 | 379.259 ± 2.080 | 1.419 ± 2.730 | +0.38% | 2.325 (19) | 0.2818 |
| auto-resonance | 418.295 ± 1.399 | 421.060 ± 4.169 | 2.765 ± 4.234 | +0.66% | 2.921 (19) | 0.1053 |
| auto-drive | 605.886 ± 1.663 | 604.405 ± 1.295 | -1.481 ± 2.043 | -0.24% | -3.243 (19) | 0.06422 |
| auto-mix | 606.969 ± 4.596 | 605.105 ± 3.101 | -1.864 ± 5.918 | -0.31% | -1.408 (19) | 1 |
| auto-pan | 408.228 ± 1.338 | 410.583 ± 3.124 | 2.355 ± 2.975 | +0.58% | 3.540 (19) | 0.03861 |
| auto-volume | 389.306 ± 1.454 | 391.378 ± 2.330 | 2.072 ± 2.611 | +0.53% | 3.549 (19) | 0.03861 |
| auto-width | 402.608 ± 1.672 | 404.859 ± 3.073 | 2.251 ± 3.320 | +0.56% | 3.032 (19) | 0.09605 |
| auto-phase-mod | 207.288 ± 1.623 | 185.948 ± 1.188 | -21.341 ± 2.281 | -10.30% | -41.849 (19) | 7.463e-19 |

[[logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-final.png|alt=最終案の22ケース]]

PMベルは11.28%、Mod連続変更は10.30%短縮した。一方、PM Squareが1.24%、PM Sawが0.51%、idleが1.52%、Pan/Volume連続変更が約0.55%有意に悪化した。この版をそのまま採用せず、Sine専用入口を分離した候補で非Sine側への条件追加とコード生成の影響を調べる。

## 波形差

標準19ケースとTriangle/Square/SawのPMを加えた22ケース×3レート×6秒では、f64の最大差6.661×10⁻⁸、float32へ変換後の最大差7.451×10⁻⁸だった。急速変更・Noise・32声高ゲイン等のstress 12条件ではf64最大1.650×10⁻⁵、float32最大6.104×10⁻⁵となった。32同位相・各Osc/Master+12dB・Mod最大等の10秒持続音18条件ではf64最大1.274×10⁻⁴だった。

[[logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-final-standard/absolute-error.png|alt=標準66条件の絶対差]]

位相幅10⁻⁹〜10周期、各幅1024位置と9種類の3点配置を走査した。4波形合計8,847,360点でSineの最大差は5.842×10⁻⁸、他3波形は完全一致。0.15周期の境界について257位置×5配置の直前・直後を比較し、差が10⁻⁸未満であるテストも成功した。

[[logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-short-grid/error-by-span.png|alt=位相幅ごとの最大差]]

## 強い共振とfloat32丸めの限界

32同位相、3発振器とMasterそれぞれ+12dB、Q=10、2段LP/HP/BP、MIDI60/96/112/127+800cent、微小Mod=0.000001%/0.1%、Cutoff固定または29サンプルごと−600/0/+600cent、44.1/96kHz・3秒の96条件を追加した。f64では全条件が0.001未満で、最大7.964×10⁻⁶だった。

float32では26条件、40,348,800チャンネルサンプル中5,262サンプルが0.001を超え、最大差0.0078125となった。該当例の基準ピークは105,461.8であり、この差はfloat32の1ULPに相当する。相対差は小さいが、指定された絶対0.001という基準には達していない。

[[logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-coherent/absolute-error-f32.png|alt=強い共振のfloat32差]]

Sine専用入口へ分離した同じ演算式について、MIDI0/12/24・補助Tune−500/0/500cent・Mod=0.000001/0.1/10%・Cutoffを基音の3倍/5倍・Q10/LP2・32同位相高ゲイン・44.1/96kHz・3秒の低音108条件も確認した。f64最大差1.125×10⁻⁸、float32最大差0.00048828125で、全条件が0.001未満だった。

101テストとClippyが成功した。共振条件を含めた全出力形式で目標を達成したとは扱わず、性能と精度の条件を分けて記録する。

[最終20ブロック統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-final.json)・[最終差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-final.patch)・[PM追加ケース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/pm-wave-suite.patch)・[標準音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-final-standard/audio.json)・[stress音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-final-stress/audio.json)・[持続音](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-final-sustain/audio.json)・[位相走査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-short-grid/grid.json)・[共振96条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-coherent/audio.json)

初期3案: [h=1・幅0.05](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments.json)／[差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-fundamental.patch)、[Sine・幅0.2](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-wide.json)／[差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-wide.patch)、[7次・幅0.15・除算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-short.json)／[差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-short.patch)。

[低音・共振108条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-low-coherent/audio.json)

低いSquare/Saw/Triangleの急峻な変化へ変調源の微小差が伝わる条件も調べた。MIDI0/12/24、Osc1のMod=200%、SineのOsc2 Tune−500/0cent、Osc3 Tune+2400cent・Mod10/200%、32同位相・各Osc/Master+12dB・44.1/96kHz・3秒の72条件では、f64最大差0.00039345、float32最大差0.00036621で、全条件が0.001未満だった。

[急峻な低音キャリア72条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-steep-carrier/audio.json)

上記の最悪Square設定へLP2/HP2/BP2・Q10とCutoff0/1200/3600/7200centを加えた24条件では、f64最大差0.000394836、float32最大差0.0009765625で全条件が0.001未満だった。

[フィルタ追加24条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-filtered-steep/audio.json)

## Unisonを含む追加条件での目標超過

同じSquare設定にUnison=7、Detune=10⁻⁸/1centを加えた48条件では、f64最大差0.000440466、float32最大差0.001953125となった。さらに正のDetune=10⁻²⁰centでは、7ボイスの周波数倍率がf64上で全て1となる。これをNone/HP2、Cutoff0/3600centで調べた8条件では、f64最大差0.001044637、float32最大差0.001037598となった。後者は両精度で絶対0.001を超える。

全段のSineへ近似を適用する版は、この条件で目標を満たさない。変調源へは従来式を使い、最終キャリアOsc1へ限定する案を検討する。

[[logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-coincident-unison/absolute-error.png|alt=同一周波数へ丸まる正Detuneの比較]]

[Unison48条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-unison-steep/audio.json)・[同一周波数になる8条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-coincident-unison/audio.json)


## Sineのconst分離による非Sine経路への影響削減

Sine用の生成入口で固定テーブルを選び、局所近似の条件を非Sineのループから除いた。近似式と数値結果は前節と同じで、両版の12ストレス条件はf64/f32とも数値として全サンプル一致した。

Intel Core i9-14900K、CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256 samples、4秒分生成。10ブロック内で変更前後を無作為順に実行し、各実行10 ms以上burn-in、ブロック間5秒。対応のある両側t検定、全ケースのHolm補正、有意水準0.05。±は標準偏差。外れ値を除去しない。比較元は`696e505`。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 36.909 ± 0.065 | 37.035 ± 0.268 | 0.126 ± 0.268 | +0.34% | 1.481 (9) | 1 |
| saw-bass | 61.671 ± 0.252 | 61.756 ± 0.393 | 0.085 ± 0.288 | +0.14% | 0.937 (9) | 1 |
| triangle-pluck | 113.519 ± 0.648 | 113.250 ± 0.374 | -0.269 ± 0.704 | -0.24% | -1.206 (9) | 1 |
| square-lead | 61.086 ± 0.325 | 61.098 ± 0.465 | 0.012 ± 0.170 | +0.02% | 0.222 (9) | 1 |
| saw-chords | 363.722 ± 4.525 | 363.991 ± 1.157 | 0.269 ± 4.134 | +0.07% | 0.206 (9) | 1 |
| slow-pad | 464.976 ± 1.910 | 464.360 ± 0.681 | -0.616 ± 1.501 | -0.13% | -1.299 (9) | 1 |
| three-osc-keys | 304.720 ± 2.211 | 304.794 ± 2.101 | 0.074 ± 3.335 | +0.02% | 0.070 (9) | 1 |
| phase-mod-bell | 175.163 ± 1.580 | 154.897 ± 0.421 | -20.266 ± 1.668 | -11.57% | -38.417 (9) | 5.995e-10 |
| soft-bass | 86.407 ± 0.091 | 86.637 ± 0.496 | 0.230 ± 0.468 | +0.27% | 1.551 (9) | 1 |
| hard-lead | 71.981 ± 0.074 | 71.956 ± 0.121 | -0.026 ± 0.160 | -0.04% | -0.503 (9) | 1 |
| idle-pad | 138.499 ± 1.380 | 138.905 ± 1.303 | 0.406 ± 1.832 | +0.29% | 0.700 (9) | 1 |
| phase-mod-triangle | 189.984 ± 1.830 | 189.191 ± 0.558 | -0.793 ± 2.034 | -0.42% | -1.232 (9) | 1 |
| phase-mod-square | 189.660 ± 1.091 | 189.350 ± 1.138 | -0.311 ± 1.542 | -0.16% | -0.637 (9) | 1 |
| phase-mod-saw | 188.621 ± 1.024 | 188.162 ± 1.355 | -0.458 ± 1.591 | -0.24% | -0.911 (9) | 1 |
| auto-cutoff | 376.850 ± 0.845 | 379.070 ± 2.537 | 2.220 ± 3.094 | +0.59% | 2.269 (9) | 0.9896 |
| auto-resonance | 418.147 ± 2.364 | 420.824 ± 5.278 | 2.677 ± 5.463 | +0.64% | 1.550 (9) | 1 |
| auto-drive | 605.694 ± 1.574 | 604.441 ± 0.900 | -1.253 ± 2.123 | -0.21% | -1.866 (9) | 1 |
| auto-mix | 606.418 ± 1.090 | 605.682 ± 2.423 | -0.736 ± 2.630 | -0.12% | -0.885 (9) | 1 |
| auto-pan | 408.023 ± 1.080 | 410.415 ± 5.010 | 2.393 ± 4.732 | +0.59% | 1.599 (9) | 1 |
| auto-volume | 389.553 ± 1.483 | 390.717 ± 1.740 | 1.164 ± 2.493 | +0.30% | 1.476 (9) | 1 |
| auto-width | 402.492 ± 1.725 | 403.102 ± 1.720 | 0.610 ± 1.006 | +0.15% | 1.917 (9) | 1 |
| auto-phase-mod | 206.560 ± 1.375 | 187.820 ± 1.940 | -18.740 ± 1.662 | -9.07% | -35.646 (9) | 1.118e-09 |

[[logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-selected.png|alt=Sine経路の分離]]

PMベルは11.57%、Modオートメーションは9.07%短縮し、他20ケースは有意差を検出しなかった。全段への近似は前述の最大絶対誤差超過があるため、この速度結果だけで採用しない。

[全ブロックと統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-selected.json) / [測定ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-selected.patch) / [分離前後の音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-moments-selected-stress/audio.json)


## 最終キャリアOsc1だけを近似する案の精度

変調源のOsc2/3を従来の原始関数差商へ戻し、Osc1のSineだけへ局所モーメント式を適用した。既存const経路へMOMENTSの選択を伝播し、定常入力やStateのメンバーは増やさない。単体Oscillatorの公開入口は近似ありとし、Voiceの内部で変調源用の入口を選ぶ。

標準57条件の最大誤差はf64 6.66×10⁻⁸、f32 7.45×10⁻⁸。12ストレス条件はf64 6.89×10⁻⁶、f32 3.05×10⁻⁵。全段近似で0.001を超過した非Sineキャリア・極小Detune・7ユニゾンの8条件は、両形式とも全サンプルの数値が一致した。

高共振Sine96条件ではf64最大3.98×10⁻⁶に収まるが、f32は26条件・2604サンプルで0.001を超える。出力ピーク約105462の条件で1 ULPが0.0078125になり、f64の微小差が隣のfloat32値へ丸められる。従って、キャリア限定でも全ての許容設定・両形式に対する目標達成とは扱わない。

[[logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-carrier-coherent/absolute-error-f32.png|alt=キャリア限定の高共振f32誤差]]

[標準57条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-carrier-standard/audio.json) / [12ストレス条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-carrier-stress/audio.json) / [非Sine反例8条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-carrier-coincident/audio.json) / [高共振96条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-carrier-coherent/audio.json) / [候補差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-carrier.patch)


## キャリア限定版の速度と結論

`696e505`を基点に22ケース・20ブロックで測定した。測定条件は前節と同じ。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 37.040 ± 0.254 | 41.483 ± 0.338 | 4.444 ± 0.302 | +12.00% | 65.767 (19) | 1.542e-22 |
| saw-bass | 61.814 ± 0.407 | 64.835 ± 0.523 | 3.021 ± 0.324 | +4.89% | 41.713 (19) | 7.177e-19 |
| triangle-pluck | 113.879 ± 0.961 | 117.266 ± 1.697 | 3.387 ± 1.943 | +2.97% | 7.795 (19) | 7.376e-07 |
| square-lead | 61.208 ± 0.534 | 64.094 ± 0.461 | 2.886 ± 0.350 | +4.72% | 36.858 (19) | 6.557e-18 |
| saw-chords | 363.651 ± 3.582 | 373.956 ± 2.233 | 10.305 ± 2.371 | +2.83% | 19.436 (19) | 6.959e-13 |
| slow-pad | 465.351 ± 3.135 | 477.627 ± 2.888 | 12.276 ± 2.475 | +2.64% | 22.181 (19) | 7.218e-14 |
| three-osc-keys | 304.911 ± 1.995 | 309.010 ± 2.108 | 4.099 ± 1.811 | +1.34% | 10.121 (19) | 2.6e-08 |
| phase-mod-bell | 174.894 ± 1.072 | 169.255 ± 1.301 | -5.639 ± 0.682 | -3.22% | -37.005 (19) | 6.446e-18 |
| soft-bass | 86.684 ± 0.618 | 89.800 ± 0.663 | 3.116 ± 0.245 | +3.59% | 56.876 (19) | 2.294e-21 |
| hard-lead | 72.240 ± 0.514 | 75.531 ± 0.550 | 3.291 ± 0.341 | +4.56% | 43.157 (19) | 3.984e-19 |
| idle-pad | 139.159 ± 1.595 | 139.295 ± 1.102 | 0.136 ± 1.386 | +0.10% | 0.438 (19) | 0.6662 |
| phase-mod-triangle | 189.840 ± 1.121 | 193.502 ± 1.512 | 3.662 ± 1.324 | +1.93% | 12.372 (19) | 1.236e-09 |
| phase-mod-square | 190.078 ± 1.479 | 193.593 ± 1.276 | 3.515 ± 0.972 | +1.85% | 16.165 (19) | 1.759e-11 |
| phase-mod-saw | 189.596 ± 4.621 | 193.329 ± 3.643 | 3.733 ± 5.894 | +1.97% | 2.833 (19) | 0.02127 |
| auto-cutoff | 377.941 ± 3.988 | 388.137 ± 2.375 | 10.196 ± 2.965 | +2.70% | 15.378 (19) | 3.906e-11 |
| auto-resonance | 418.876 ± 2.361 | 430.557 ± 2.440 | 11.682 ± 2.389 | +2.79% | 21.870 (19) | 8.727e-14 |
| auto-drive | 606.267 ± 3.488 | 618.291 ± 3.535 | 12.024 ± 1.896 | +1.98% | 28.361 (19) | 8.233e-16 |
| auto-mix | 606.775 ± 3.683 | 618.983 ± 6.535 | 12.207 ± 6.531 | +2.01% | 8.360 (19) | 3.468e-07 |
| auto-pan | 409.687 ± 4.779 | 421.904 ± 4.138 | 12.217 ± 4.228 | +2.98% | 12.923 (19) | 6.602e-10 |
| auto-volume | 391.304 ± 3.934 | 400.125 ± 1.525 | 8.822 ± 4.103 | +2.25% | 9.616 (19) | 4.928e-08 |
| auto-width | 404.094 ± 4.444 | 414.258 ± 2.782 | 10.164 ± 3.262 | +2.52% | 13.936 (19) | 1.992e-10 |
| auto-phase-mod | 206.616 ± 1.143 | 202.220 ± 1.875 | -4.396 ± 1.886 | -2.13% | -10.423 (19) | 1.884e-08 |

[[logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-carrier.png|alt=キャリア限定近似の速度]]

PMベルは3.22%、Modオートメーションは2.13%短縮したが、通常Sineは12.0%、残る18ケースは1.34〜4.89%有意に遅くなった。Osc1と変調源で入口を分ける変更が通常経路のコード生成にも影響している。f32高共振条件での絶対誤差超過も残るため、この方式は採用しない。

[全ブロックと統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-carrier.json) / [測定ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O15-sine-moments/sine-carrier.patch)
