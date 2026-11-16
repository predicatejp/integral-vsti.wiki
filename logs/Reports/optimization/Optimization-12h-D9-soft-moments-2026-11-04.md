# Distortion: 小振幅ADAA2を直接多項式で計算する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

Softの小振幅区間では、tanhを奇数5次式で近似し、ADAA2の値を3入力の対称多項式から直接求めた。固定比較元`861639c`に対して、原始関数を必要時だけ計算する版は標準のSoft条件で5.70〜12.15%短縮した。履歴を増やさないC1接続版は4.21〜6.28%短縮だった。

87条件の音声比較では両版とも最大絶対差0.001未満だった。一方、非常に大きいDry信号に小さいWet信号を加える追加試験では、両版のf32出力がそれぞれ63条件中21条件で目標を超えた。f64の差と最終f32の差は分けて評価する。

追加の8条件では、必要時F2版のNoise 0dBが25.70%短縮した一方、高Gainでは1.18〜1.72%悪化した。必要時F2版は統合を保留し、より広い悪化が出たC1版は不採用とする。

[[logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/performance.png|alt=性能]]

## 改善する処理

既存Softは毎サンプルF2を補間し、3点をソートして第2差商を計算する。小振幅の3点が狭い区間に収まる場合、これらを直接式に置き換える。ADAA2そのものの平均化と1サンプル遅延は保つ。

小振幅への適用率を、乱数の初期化を固定した一時検証コードで数えた。計測用カウンタを追加したコードの速度は比較しない。

[[logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/applicability.png|alt=適用率]]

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

[[logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/polynomial-error.png|alt=近似の誤差]]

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

## Noise・定位・高Gainの速度

乱数の初期化を各Playback作成時に固定し、Noise、Width/Pan変更、高Gainを含む8ケースを別に比較した。前項と同じ10ブロック・各実行10ms以上burn-in・5秒cooldownとし、Holm補正は各版の8ケースへ適用した。

[[logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/holdout.png|alt=追加性能条件]]

| ケース | 必要時F2版 | Holm p | C1版 | Holm p |
|---|---:|---:|---:|---:|
| soft-noise0 | -25.70% | 3.61e-13 | -21.78% | 1.33e-16 |
| soft-noise9 | -0.74% | 4.92e-06 | +3.99% | 2.43e-10 |
| soft-stereo-normal | -4.68% | 5.55e-08 | -1.75% | 8.15e-09 |
| soft-stereo-drive | +1.72% | 2.14e-05 | +4.12% | 5.96e-12 |
| soft-drive-8voices | +1.19% | 1.54e-08 | +3.81% | 3.82e-12 |
| soft-drive-32voices | +1.24% | 1.02e-06 | +3.58% | 1.58e-09 |
| soft-width | -1.15% | 0.0194 | +1.09% | 0.000127 |
| soft-pan | -2.19% | 1.94e-09 | +0.24% | 0.461 |

必要時F2版はNoise 0dBで25.70%短縮し、Noise 9dB・通常ステレオ・Width/Pan変更でも短縮した。一方、Gain 36dBの3条件は1.18〜1.72%悪化した。C1版はNoise 9dB、高Gain、Width変更に有意な悪化が出た。

C1版は不採用とする。必要時F2版のNoise 0dBにおける大幅改善は結果として残すが、高振幅f32の誤差条件と高Gainの悪化から、現在の統合候補への採用は保留する。

[必要時F2版の全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/moments-bool-holdout-paired.json)、[C1版の全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/moments-c1-holdout-paired.json)、[測定ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/holdout-harness.rs)に条件、全ブロック、入力の作成方法を保存した。対応する`-before.patch`と`-after.patch`は、乱数初期化の固定を含む実測ソースを`27ecc45`から復元する。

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

[[logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/high-output.png|alt=高振幅条件]]

図はC1版の63条件。必要時F2版も同じ21条件でf32の目標を超えた。

両版ともf64では63条件全てが0.001未満で、最大差8.06142e−5だった。しかしf32では21条件が目標を超え、最大差は0.0078125。基準信号の最大振幅は約10万で、f32の隣接値の間隔自体が0.001より大きい。小さいWet差が大きいDry信号の丸め境界をまたぐと、1段分の差として現れた。

超過した21条件はいずれも、31個の大きいVoiceと1個の小さいVoiceを混在させた条件だった。同じベロシティの32Voiceを使う30条件とMix 0%の3対照条件は目標内だった。絶対差の判定を相対差へ置き換えず、この条件群は目標未達として記録する。

## 近似区間を広げた係数の比較

同じ係数生成法で、次数5/7/9/11と区間±0.6/0.75/1/1.25/1.5の20組も評価した。図は多項式と元のHermite補間の差の上界を、32Voice・Master +12dBへ拡大した値で、f32丸め前の量である。

[[logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/polynomial-wide.png|alt=広い区間の数値誤差]]

例えば7次・±0.75はtanhとの差3.78578e−6、9次・±1は2.99637e−6だった。適用区間を広げるには次数の増加が必要になり、小振幅での演算数も増える。今回の比較では、まず5次・±0.4の実装と実シンセ条件の検証を優先し、この20組は係数と誤差を記録した。

[全20組の数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/polynomial-fit-wide.json)、[生成コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/fit-soft-polynomial-wide.py)。

## 原始関数の復元回数

履歴復元に使うフラグをなくす案と、履歴2点を別々のbitで追跡する案も作成した。どちらも必要時F2版との単体比較は一致し、2bit版は100万サンプルのGain・左右・振幅切替でもbit単位で一致した。

[[logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/cache-evaluations.png|alt=F2の評価回数]]

フラグをなくす案では、絶対入力が0.4を超える場合だけF2を保持し、一般経路で必要になった小振幅の履歴を入力から復元する。Stateは元の64バイトになるが、Noise Gain 9dBでは1出力あたりのF2評価が0.996回から1.555回へ増えた。状態だけを減らすと、混在する入力で重複計算が増える。

2bit版は、直前と2点前の履歴のうち未計算のF2だけを復元する。Stateは1フラグ版と同じ72バイトで、Noise Gain 9dBのF2評価は0.996回から0.976回へ減った。削減幅が2%程度なので、既存候補の速度評価を優先した。これらの回数はカウンタを加えた一時コードで測り、実行時間とは分けて扱った。

## 再現資料

- [多項式の係数・誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/polynomial-fit.json)、[生成コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/fit-soft-polynomial.py)
- [適用率の測定コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/profile-amplitude.py)、[標準](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/amplitude-standard.json)、[ステレオ・Noise](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/amplitude-stereo.json)
- 性能: [必要時F2版](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/moments-channel-standard-paired.json)、[C1版](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/moments-c1-standard-paired.json)、[直接比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/moments-c1-vs-bool-paired.json)。同じファイル名の`-before.patch`と`-after.patch`は`27ecc45`からの比較ソース差分。
- 音声: [標準](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/c1-standard-audio.json)、[stress](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/c1-stress-audio.json)、[同位相](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/c1-coherent-audio.json)、[C1版の高振幅](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/c1-high-output-audio.json)、[必要時F2版の高振幅](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/bool-high-output-audio.json)
- [高振幅試験](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/high-output-main.rs)、[同位相試験](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/coherent-main.rs)、[単体数値検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D9-soft-moments/assets/distortion-soft-moments/moments-c1-accuracy.rs)

使用率の再現は同ディレクトリの`profile-moments-cache.py --tree <候補ソース> --output profile.json`で行える。ハーネスは同梱の`profile-harness.rs`を既定で使う。連続入力比較の`moments-cachebits-stream.rs`は`BEFORE_ROOT`と`AFTER_ROOT`を各候補ソースへ置換し、`rustc --edition 2024 -O`でビルドする。
