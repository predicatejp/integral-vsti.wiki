# Compressor：単発インパルス・矩形パルスへの各変数の応答

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[コンプレッサー調査](Effects-Compressor-2026-11-05) / [試作 PR #77](https://github.com/predicatejp/integral-vsti/pull/77) / [Limiterのインパルス応答](Limiter-Impulse-2026-11-10)

## 確認する問い

現在のコンプレッサーに、同じ振幅の単発インパルスと10 ms幅の矩形パルスを入力し、検出ピーク・目標減衰量・平滑化した減衰量・ゲイン・出力の応答を比較する。Attackは初期値10 msと即時応答の0 ms、Releaseは両条件とも初期値100 msとする。

対象は [`195411ef12caccae0d6f8dad9edf652c52ad1e40`](https://github.com/predicatejp/integral-vsti/commit/195411ef12caccae0d6f8dad9edf652c52ad1e40) の [`src/compressor.rs`](https://github.com/predicatejp/integral-vsti/blob/195411ef12caccae0d6f8dad9edf652c52ad1e40/src/compressor.rs)。実装に一時的な観測用代入を挿入して既存の局所変数と状態を記録し、同じ入力を通した観測処理なしの原本と全出力のビット一致を確認した。

## 条件

| 項目 | 値 |
| --- | --- |
| サンプルレート | 48,000 Hz |
| Compressor | On |
| Threshold | −18 dBFS |
| Ratio | 4:1 |
| Attack | 10 ms、0 ms |
| Release | 100 ms |
| Knee | 6 dB（Thresholdを中心に−21〜−15 dBFS） |
| Makeup | 0 dB |
| Mix | 100% |
| 高レベル時の入力 L | `P=2×10^(−1/20)=1.782501876267491`、+5.020599913 dBFS |
| 高レベル時の入力 R | `P/2=0.8912509381337456`、−1 dBFS |
| 単発インパルス | `n=0` の1 sampleのみ高レベル |
| 単発矩形パルス | `n=0..479` の480 sample（10 ms）を高レベル |
| 上記以外の入力 | 左右とも0 |
| 初期状態 | 減衰量0、入力前に480 sampleの無音 |
| 記録範囲 | 各条件 `n=-480..14400`、14,881 sample、−10〜300 ms |
| 時間原点 | 入力が立ち上がるsampleを `n=0` とする |
| 時刻の読み方 | 状態は各sample更新後の値。矩形の最後の非ゼロsampleはn=479（9.9791667 ms）、n=480（10 ms）から無音 |

振幅は前回のLimiter試験と同じ。今回のThresholdに対しては23.0206 dB上で、Kneeの上端も超えている。処理値はコンプレッサー単体の入出力とする。追加音声遅延は0 sample。

## 単発インパルス

![単発インパルスの内部変数と出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/impulse-detail.png)

入力がある1 sampleだけ目標減衰量 `target=17.265449935 dB` となる。Attack=10 msでは、その1回の更新で減衰量が0から0.035932245 dBへ移動する。続くsampleは無音なので `target=0` となり、Releaseによる回復へ移る。インパルス入力後も10 msかけて圧縮量を増やし続ける動作ではない。

Attack=0 msでは最初のsampleで目標減衰量へ到達し、その値からReleaseを開始する。出力はいずれも `n=0` の1 sampleだけで、右出力は常に左の半分となる。

## 10 msの単発矩形パルス

![10 ms矩形パルスの内部変数と出力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/rectangle-detail.png)

Attack=10 msでは、入力のある480 sampleにわたって目標減衰量17.265449935 dBへ近づく。最後の入力sampleで10.913845861 dB、すなわち目標の `1−exp(−1)=63.2121%` に達する。入力自体は一定振幅だが、出力は最初の1.775143160から最後の0.507385092へ下降する。

Attack=0 msでは、入力のある480 sampleすべてに同じ減衰量17.265449935 dBが適用され、出力は0.244206657で一定となる。10 msで入力が0になると、出力もそのsampleから0になる。

## 数値結果

| 入力 | Attack | 最初の減衰量 [dB] | 入力最終sampleの減衰量 [dB] | 最小gain | 出力L：最初 → 最後 |
| --- | ---: | ---: | ---: | ---: | --- |
| 1 sampleインパルス | 10 ms | 0.035932245 | 0.035932245 | 0.995871692 | 1.775143160 → 1.775143160 |
| 1 sampleインパルス | 0 ms | 17.265449935 | 17.265449935 | 0.137002188 | 0.244206657 → 0.244206657 |
| 10 ms矩形 | 10 ms | 0.035932245 | 10.913845861 | 0.284647718 | 1.775143160 → 0.507385092 |
| 10 ms矩形 | 0 ms | 17.265449935 | 17.265449935 | 0.137002188 | 0.244206657 → 0.244206657 |

Attack=10 msの出力Lは、最初のsampleで+4.984667668 dBFS、10 ms矩形の最後のsampleで−5.893245948 dBFS。Attack=0 msでは両入力とも−12.244850022 dBFSとなる。コンプレッサーのThresholdは圧縮曲線の基準で、出力の上限値ではない。

## 入力終了後の回復

![300 msまでの減衰量とゲイン](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/recovery.png)

入力終了後、減衰量はdB値のまま指数関数的に0へ近づく。入力の最後のsampleから100 ms後には、その減衰量の `1/e ≈ 36.7879%` が残る。

| 入力 | Attack | 最大減衰量 [dB] | そこから100 ms後の減衰量 [dB] |
| --- | ---: | ---: | ---: |
| 1 sampleインパルス | 10 ms | 0.035932245 | 0.013218734 |
| 1 sampleインパルス | 0 ms | 17.265449935 | 6.351604074 |
| 10 ms矩形 | 10 ms | 10.913845861 | 4.014979516 |
| 10 ms矩形 | 0 ms | 17.265449935 | 6.351604074 |

図③と④、および回復図の各減衰量パネルは、それぞれの応答が見える縦軸範囲を使う。絶対量は目盛りと併記した数値で比較する。

**図⑤と回復図のゲインは、観測した減衰状態から求めた等価ゲイン。** 実装は無音時にも減衰状態を更新する一方、指数関数によるgain計算を省略して0を返す。無音中の曲線は、その時点の減衰状態を振幅倍率へ換算したものを表す。実際にgainを計算したsampleでは記録値と等価ゲインが完全一致し、今回はMakeup=0 dB、Mix=100%なので `gain=mixed_gain` となる。

## 各変数と更新式

`p` は検出ピーク、`T` はThreshold、`R` はRatio、`K` はKnee、`e` は `reduction_db` とする。

```text
p[n] = max(abs(xL[n]), abs(xR[n]))
lower_gain = 10^((T − K/2)/20) = 0.08912509381337455

p <= lower_gain:
    target = 0
p > lower_gain:
    over = 20 log10(p) − T
    curve = (over + K/2)^2 / (2K)  (K > 0 and over < K/2)
    curve = over                  (otherwise)
    target = curve × (1 − 1/R)

alpha_attack = exp(−1000/(Attack_ms × Fs))    # 0 msなら0
alpha_release = exp(−1000/(Release_ms × Fs))  # 0 msなら0
coefficient = alpha_attack  (target > e[n−1])
coefficient = alpha_release (target <= e[n−1])
e[n] = target + coefficient × (e[n−1] − target)

makeup_gain = 10^(Makeup/20) = 1
gain = 10^(−e[n]/20) × makeup_gain
mixed_gain = (1 − Mix/100) + gain × Mix/100
yL,R[n] = xL,R[n] × mixed_gain
```

無音時は `target=0` で状態更新した後、入力に0を乗算して返す。`over` と `curve` は `p>lower_gain` のときだけ計算する。

| 定数 | 値 |
| --- | ---: |
| Attack=10 msの残留係数 | 0.9979188352992993 |
| Attack=0 msの残留係数 | 0 |
| Release=100 msの残留係数 | 0.9997916883665486 |
| 高レベル時の `over` と `curve` | 23.020599913279625 dB |
| 高レベル時の `target` | 17.26544993495972 dB |

Attack=0 msでは最初のsampleで `e=target` になるため、同じ振幅が続くsampleで選ばれる係数はRelease側になる。差 `e−target` が0なので、減衰量はそのまま保持される。

入力がN sample続く場合、零初期状態に対する参照式は次のとおり。Nはインパルスなら1、矩形なら480、`r=17.26544993495972` とする。

```text
e[n] = 0                                            (n < 0)
e[n] = r × (1 − alpha_attack^(n+1))                  (0 <= n < N)
e[n] = r × (1 − alpha_attack^N) × alpha_release^(n−N+1) (n >= N)
```

入力終了後も無音を通しているため、減衰状態と等価ゲインだけが回復し、出力に残響は生じない。

## 検証と保存データ

4条件・計59,524 sampleを記録した。観測処理を加えた版と原本の出力は全sampleでビット一致した。独立に上記の式から求めた参照との最大絶対差は、目標減衰量0、減衰状態 `4.27×10⁻¹⁴ dB`、等価ゲイン `2.67×10⁻¹⁵`、出力 `1.78×10⁻¹⁵`。入力が0のsampleでは出力もすべて厳密に0で、左右比1:0.5を保持した。

環境はLinux x86_64、Rust 1.99.1、`rustc --edition=2024 -O`。数式との照合・作図はPython 3.11.2、NumPy 2.4.6、Matplotlib 3.11.2。記録用代入以外の数値処理は変更せず、原本のモジュールを独立コンパイルするため文書コメントを通常コメントへ変換した。

- [条件・対象ソースSHA-256・全数値結果 JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/results.json)
- [インパルス・Attack 10 ms：全sample CSV gzip](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/impulse-attack-10.csv.gz)
- [インパルス・Attack 0 ms：全sample CSV gzip](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/impulse-attack-0.csv.gz)
- [矩形・Attack 10 ms：全sample CSV gzip](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/rectangle-attack-10.csv.gz)
- [矩形・Attack 0 ms：全sample CSV gzip](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/rectangle-attack-0.csv.gz)
- [インパルス応答 PNG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/impulse-detail.png)
- [矩形パルス応答 PNG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/rectangle-detail.png)
- [回復応答 PNG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compressor-impulse-2026-11-10/recovery.png)

CSVは各約472〜503 KiB。列は `n,time_ms,input_l,input_r,peak,level_dbfs,over_db,curve_db,target_db,previous_reduction_db,coefficient,reduction_db,gain_evaluated,gain,mixed_gain,equivalent_gain,equivalent_mixed_gain,output_l,output_r`。無音の `level_dbfs` は−∞、分岐で計算を省いた `over_db/curve_db/gain/mixed_gain` はNaNとし、`gain_evaluated` に計算の有無を0/1で記録した。等価ゲインの列は観測状態から描画用に換算した値である。
