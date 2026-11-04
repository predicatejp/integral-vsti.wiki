# Distortion: 小振幅ADAA2を直接多項式で計算する

Softの小振幅区間では、tanhを奇数5次式で近似し、ADAA2の値を3入力の対称多項式から直接求めた。固定比較元`861639c`に対して、原始関数を必要時だけ計算する版は標準のSoft条件で5.70〜12.15%短縮した。履歴を増やさないC1接続版は4.21〜6.28%短縮だった。

87条件の音声比較では両版とも最大絶対差0.001未満だった。一方、非常に大きいDry信号に小さいWet信号を加える追加試験では、C1版のf32出力が63条件中21条件で目標を超えた。f64の差と最終f32の差は分けて評価する。

[[assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/performance.png|alt=性能]]

## 改善する処理

既存Softは毎サンプルF2を補間し、3点をソートして第2差商を計算する。小振幅の3点が狭い区間に収まる場合、これらを直接式に置き換える。ADAA2そのものの平均化と1サンプル遅延は保つ。

小振幅への適用率を、乱数の初期化を固定した一時検証コードで数えた。計測用カウンタを追加したコードの速度は比較しない。

[[assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/applicability.png|alt=適用率]]

3点すべてが±0.4以内となる割合は、soft-bassが44.2%、auto-driveが68.6%、auto-mixが68.4%、通常のステレオ音色が47.3%だった。Noise・Gain 0dBでは92.6%、Noise・Gain 9dBでは7.9%。後者は68.1%の組で区間内外の点が混在するため、一般式へ戻る費用も評価する必要がある。

## 近似式とADAA2

4096個のGauss–Chebyshev節点でtanhの奇数5次近似を求め、±0.4区間に対して次の係数を用いた。

`p(x) = c1*x + c3*x^3 + c5*x^5`

- `c1 = 0.9999785955104751`
- `c3 = -0.3322483648460848`
- `c5 = 0.1193944644031754`

3入力を`a,b,c`とし、`e1=a+b+c`、`e2=ab+ac+bc`、`e3=abc`、`q=e1²`、`dn=2cn/((n+1)(n+2))`とすると、ADAA2は次式になる。

`y = e1*[d1+d3*(q−2e2)+d5*(q−e2)*(q−3e2)] + e3*[d3+d5*(3q−2e2)]`

この式は重複入力でもそのまま成立する。入力ソート、表の添字変換、原始関数の差引き、除算を使わない。独立した式をx86_64で確認すると、乗算13・加算9・減算4命令だった。

[[assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/polynomial-error.png|alt=近似の誤差]]

100万点の走査でtanhとの最大差は1.21563e−6。元のHermite補間の誤差上界を加え、32Voice・Master +12dBまで単純加算した保守的な上界は約0.000179となる。これはf64演算を想定した量で、最終f32丸めの上界ではない。ADAA2の三角形カーネルは非負で積分が1のため、波形関数の一様誤差上界をADAA2の値にも使える。

## 比較した履歴の扱い

**必要時にF2を復元する版。** 3点すべてが小振幅ならF2の生成を省き、左右別の`integral_valid`をfalseにする。一般経路へ戻る時だけ、保持している2入力からF2を復元する。DistortionStateは64バイトから72バイトへ増える。左右の入力と履歴が一致する場合の共有計算でもvalid状態を揃える。

**C1接続版。** ±0.4内部では多項式を2回積分した7次F2を使用する。外側の既存F2へ定数項と一次項を加え、±0.4でF1・F2を接続する。補正を静的係数へ折り込むため、外側の多項式の次数は変えない。毎回F2を保存し、Stateの追加はない。

境界の直前・直後の浮動小数点値でF1・F2の差は1e−15未満。C1版の8テスト、履歴復元版の7テストが成功した。左右独立の処理と、2個のモノラル処理の一致も確認した。

## 速度

CPU0、48kHz、256sample、4秒分生成、10ブロック。ケースと比較前後を各ブロックで無作為化し、各実行に10ms以上burn-in、ブロック間5秒cooldownを設けた。対応のある両側t検定を使い、各比較の4条件にHolm補正を適用した。

| ケース | 必要時F2版の時間差 | C1版の時間差 | C1対必要時F2版 |
|---|---:|---:|---:|
| soft-bass | −5.70% | −4.21% | +2.42% |
| hard-lead | −0.25% | −1.12% | −0.58% |
| auto-drive | −12.15% | −6.28% | +7.15% |
| auto-mix | −12.10% | −5.94% | +7.22% |

Softの3条件は全ての比較で有意差が出た。Hardの差は有意ではなかった。C1接続で状態管理は簡略化できるが、小振幅のF2を毎回計算する費用が残った。

## 音声差

44.1/48/96kHzで各6秒を生成した。

| 条件群 | 比較数 | 両版のf64最大差 | 両版のf32最大差 |
|---|---:|---:|---:|
| 標準 | 57 | 1.81805e−6 | 1.81794e−6 |
| 急速な変更・最大Voice等 | 12 | 4.00114e−5 | 4.00543e−5 |
| 同位相32Voice・Master +12dB | 18 | 0.000161216 | 0.000162125 |

200万組の単体入力、各3サンプルの更新では最大差1.26559e−6だった。

## 高いDry出力とf32丸め

32Voice・3Sine各+12dB・Master +12dB、LP2/Q10、attack 10000ms、Soft Gain 0dBを組み合わせた。音高5通り・Mix 1%/50%・全Voice同ベロシティまたは1Voiceだけベロシティ1e−5、Mix 0%対照の計21条件を、3レート・各12秒で比較した。

[[assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/high-output.png|alt=高振幅条件]]

C1版はf64では63条件全てが0.001未満で、最大差8.06142e−5だった。しかしf32では21条件が目標を超え、最大差は0.0078125。基準信号の最大振幅は約10万で、f32の隣接値の間隔自体が0.001より大きい。小さいWet差が大きいDry信号の丸め境界をまたぐと、1段分の差として現れた。

超過した21条件はいずれも、31個の大きいVoiceと1個の小さいVoiceを混在させた条件だった。同じベロシティの32Voiceを使う30条件とMix 0%の3対照条件は目標内だった。絶対差の判定を相対差へ置き換えず、この条件群は目標未達として記録する。

## 再現資料

- [多項式の係数・誤差](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/polynomial-fit.json)、[生成コード](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/fit-soft-polynomial.py)
- [適用率の測定コード](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/profile-amplitude.py)、[標準](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/amplitude-standard.json)、[ステレオ・Noise](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/amplitude-stereo.json)
- 性能: [必要時F2版](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/moments-channel-standard-paired.json)、[C1版](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/moments-c1-standard-paired.json)、[直接比較](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/moments-c1-vs-bool-paired.json)。同じファイル名の`-before.patch`と`-after.patch`は`27ecc45`からの比較ソース差分。
- 音声: [標準](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/c1-standard-audio.json)、[stress](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/c1-stress-audio.json)、[同位相](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/c1-coherent-audio.json)、[高振幅](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/c1-high-output-audio.json)
- [高振幅試験](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/high-output-main.rs)、[同位相試験](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/coherent-main.rs)、[単体数値検証](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/moments-c1-accuracy.rs)
