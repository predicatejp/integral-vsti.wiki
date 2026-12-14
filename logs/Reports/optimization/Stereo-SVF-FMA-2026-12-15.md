# ステレオSVFのHigh・Band・Lowの計算にFMAを使う

2026-12-15 · [DSP最適化のログ](Logs-Optimization) · [開発手順](Development)

ステレオSVFの左右どちらかにゼロ以外の入力がある場合にFMAを使うと、固定演奏31ケースのうち15件でステレオ1サンプル当たりの平均処理時間が0.73〜3.01%短縮した。Holm補正後に有意な増加を示したケースはなく、16件では差を検出できなかった。音源出力103条件で相対RMS誤差は最大−232.8 dB、フィルタ単体120条件で入力停止後2秒間の相対RMS誤差は最大−273.8 dBだった。

## 変更点と生成命令

各VoiceのステレオSVFで、入力から `(damping + g) × s1` を引くHighの計算と、Band・Lowの計算にFMAを使った。左右の入力がともにゼロのときは乗算と加減算を分け、積分器の更新量が微小な場合も従来の丸めを保つ。第2段には第1段の残響が入るため、両段ともフィルタの入口の信号で判定する。係数、2つの積分器の更新式、非有限値の検出と履歴の消去条件は共通である。

標準ベンチマークを最適化ビルドし、`objdump` で `Voice::generate_samples` と `Voice::generate_sample` を確認した。High・Band・Lowを求める浮動小数点の算術命令は左右合わせて非ゼロ入力で1段8個から5個、2段16個から10個に減った。これには係数の準備、レジスタ間の転送、履歴更新などを含めていない。

固定演奏31ケースのうち、発音中にステレオSVFを使うのは22件。うち `triangle-pluck` と `three-osc-keys` は1段、ほか20件は2段を使用する。

## 測定結果

![固定演奏31ケースの処理時間の変化率](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/timing.svg)

- 短縮を検出したのは2段のフィルタを使う20件のうち15件。最大は `hard-lead` の3.01%で、`reverb-pad` は2.76%、`square-lead` は2.66%、`saw-chords` は1.71%短縮した。15件すべてで20組のうち16組以上が短縮し、5件は全20組で短縮した。測定の前後半や、変更前と変更後のどちらを先に実行したかで分けても、15件すべてで平均差は負だった。
- 1段の `triangle-pluck` は+0.18%、`three-osc-keys` は−0.97%で、どちらも有意差を検出できなかった。2段の `release-tail` は+0.06%で平均差は+0.019 ns、補正前の95%信頼区間は−0.165〜+0.204 nsだった。
- フィルタを通らない `phase-mod-saw` と `phase-mod-square` はそれぞれ平均+3.96%、+3.21%だった。最大の対応差は変更前平均の+84.16%、+78.81%で、対応差の中央値は−0.26%、+0.10%だった。測定のばらつきが大きく、有意差が検出されなかったことから同等性までは判断できない。
- 対応差のShapiro–Wilk検定で31件中16件のp値が0.05を下回り、ラグ1相関は−0.48〜+0.38だった。正規性と独立性には不確かさがあり、t検定と信頼区間の解釈には注意が要る。外れ値を含めて全測定を使用した。

時間の単位はステレオ1サンプル当たりのns。平均差は各組の変更後から変更前を引いた値の平均。変化率は平均差を変更前の平均で割った値で、負の値が短縮を示す。表の95%信頼区間はケースごとの平均差に対する補正前の区間。図ではその両端を変更前の平均で割って百分率で示した。

| ケース | 変更前 | 変更後 | 平均差 | 変化率 | 95%信頼区間 | Holm補正p値 | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 9.040 | 8.948 | -0.092 | -1.02% | [-0.337, +0.152] | 1 | 検出せず |
| saw-bass | 32.982 | 32.288 | -0.694 | -2.11% | [-0.875, -0.514] | 4.101e-06 | 短縮 |
| triangle-pluck | 22.056 | 22.097 | +0.041 | +0.18% | [-0.135, +0.216] | 1 | 検出せず |
| square-lead | 24.626 | 23.972 | -0.654 | -2.66% | [-0.870, -0.438] | 0.0001027 | 短縮 |
| saw-chords | 100.754 | 99.035 | -1.719 | -1.71% | [-2.565, -0.873] | 0.009014 | 短縮 |
| slow-pad | 176.499 | 172.537 | -3.961 | -2.24% | [-4.914, -3.009] | 1.349e-06 | 短縮 |
| three-osc-keys | 78.232 | 77.476 | -0.756 | -0.97% | [-1.712, +0.200] | 1 | 検出せず |
| phase-mod-bell | 67.538 | 67.343 | -0.196 | -0.29% | [-0.441, +0.049] | 1 | 検出せず |
| portamento-lead | 33.365 | 32.592 | -0.774 | -2.32% | [-0.987, -0.560] | 9.117e-06 | 短縮 |
| soft-bass | 40.789 | 40.107 | -0.682 | -1.67% | [-0.902, -0.463] | 7.526e-05 | 短縮 |
| hard-lead | 26.788 | 25.980 | -0.807 | -3.01% | [-0.998, -0.617] | 1.025e-06 | 短縮 |
| compressor-bass | 42.187 | 41.400 | -0.787 | -1.86% | [-0.966, -0.607] | 6.303e-07 | 短縮 |
| compressor-chords | 112.258 | 111.120 | -1.138 | -1.01% | [-2.483, +0.208] | 1 | 検出せず |
| delay-lead | 27.852 | 27.363 | -0.489 | -1.76% | [-0.753, -0.225] | 0.01958 | 短縮 |
| ping-pong-keys | 71.284 | 71.348 | +0.064 | +0.09% | [-0.442, +0.570] | 1 | 検出せず |
| reverb-pad | 186.399 | 181.256 | -5.143 | -2.76% | [-6.488, -3.797] | 4.352e-06 | 短縮 |
| chorus-pad | 182.314 | 177.594 | -4.720 | -2.59% | [-5.943, -3.496] | 4.101e-06 | 短縮 |
| flanger-lead | 32.193 | 30.715 | -1.478 | -4.59% | [-3.310, +0.354] | 1 | 検出せず |
| phaser-keys | 114.079 | 112.021 | -2.059 | -1.80% | [-3.162, -0.955] | 0.01903 | 短縮 |
| eq-keys | 113.634 | 110.636 | -2.998 | -2.64% | [-4.710, -1.285] | 0.02803 | 短縮 |
| limiter-chords | 100.550 | 99.036 | -1.514 | -1.51% | [-2.991, -0.038] | 0.6297 | 検出せず |
| chain-pad | 208.448 | 203.813 | -4.635 | -2.22% | [-6.757, -2.513] | 0.004585 | 短縮 |
| chain-lead | 65.905 | 65.423 | -0.481 | -0.73% | [-0.752, -0.210] | 0.02619 | 短縮 |
| release-tail | 33.452 | 33.471 | +0.019 | +0.06% | [-0.165, +0.204] | 1 | 検出せず |
| idle-pad | 3.414 | 3.412 | -0.002 | -0.06% | [-0.086, +0.082] | 1 | 検出せず |
| phase-mod-saw | 72.317 | 75.183 | +2.866 | +3.96% | [-3.526, +9.258] | 1 | 検出せず |
| phase-mod-square | 74.868 | 77.270 | +2.403 | +3.21% | [-3.908, +8.713] | 1 | 検出せず |
| phase-mod-triangle | 72.201 | 72.178 | -0.023 | -0.03% | [-0.394, +0.348] | 1 | 検出せず |
| phase-mod-unison | 223.450 | 222.443 | -1.008 | -0.45% | [-1.675, -0.340] | 0.07752 | 検出せず |
| master-unity | 9.088 | 8.928 | -0.160 | -1.76% | [-0.352, +0.032] | 1 | 検出せず |
| delay-tempo | 27.879 | 27.544 | -0.336 | -1.20% | [-0.555, -0.116] | 0.07631 | 検出せず |

## 音声と状態の検証

### 音源の最終出力

準備後4秒間のステレオ出力（float64）を比較した。左右を合わせた誤差RMSを変更前の出力RMSで割り、10⁻⁴（−80 dB）以下を許容した。変更前が無音の場合は全サンプルが0のままかを検査した。

全103条件で許容範囲に収まった。最大の相対RMS誤差は96 kHzの `chain-lead` で2.29×10⁻¹²（−232.8 dB）。無音の3条件を含む27条件で出力が完全に一致した。

| サンプルレート | ブロック長 | 条件 | 最大の相対RMS誤差 |
| --- | ---: | --- | ---: |
| 48 kHz | 256 | 固定演奏31件とオートメーション5件 | −237.3 dB |
| 44.1 kHz | 127 | 固定演奏31件 | −238.8 dB |
| 96 kHz | 2,048 | 固定演奏31件 | −232.8 dB |
| 44.1 kHz | 1 | triangle-pluck、saw-chords、slow-pad、three-osc-keys、release-tail | −309.3 dB |

オートメーションには `auto-cutoff`、`auto-cutoff-amount`、`auto-cutoff-attack`、`auto-resonance`、`auto-filter-stages` を使った。

### 高Qと変調時の残響

SVF単体では44.1、48、96、192 kHzでローパス・ハイパス・バンドパスを各1段と2段で比較した。次の5設定で計120条件。両実装ともFTZ・DAZを有効にした。入力区間には左に振幅1、32サンプル遅れて右に振幅−0.5のインパルスを入れ、右の先頭32サンプルが無音であることを確かめた。

- 固定3設定はQ 10、20・1,000・20,000 Hzのいずれかで64サンプル。各チャンネルにインパルスを1回入れた。
- スイープはQ 10、20 Hzから20,000 Hzを経て20 Hzへ、対数周波数で1秒間往復した。両端の時刻を含めてサンプルレートに1を足したフレーム数とし、インパルスの間隔は211サンプルとした。
- 急変時は256サンプルにわたり、1 Hzと100,000 Hzを交互に指定して内部の20 Hzと20,000 Hzへ制限した。Qは0.5、10、10を繰り返し、インパルスの間隔は7サンプルとした。

入力区間の後は最後の係数を保ち、無入力で2秒間、最大256サンプルずつ `process_tail_samples` で残響を生成した。左右と入力中・残響を分けた計480区間で個別に相対RMS誤差を計算した。二乗前に変更前の区間ピークで正規化し、全出力が有限であることを確認した。

| 設定 | 入力中の最大相対RMS誤差 | 残響の最大相対RMS誤差 |
| --- | ---: | ---: |
| Q 10・周波数固定 | −281.2 dB | −274.4 dB |
| Q 10・スイープ | −294.3 dB | −280.5 dB |
| 周波数とQの急変 | −285.2 dB | −273.8 dB |

[SVF単体の区間別の比較結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/svf.csv)

### ローカル検証

- 左チャンネルで第2段の2つの積分器をそれぞれ最小正規化数の2倍に設定し、更新量だけがFTZでゼロになる場合に32サンプル分の出力と履歴を維持することを確認した。右チャンネルは第2積分器だけに最小正規化数を設定した。
- Linux x86_64でRust 1.95.0と1.99.1のtest・release各184件、標準ベンチマークのRust 8件とPython 9件が成功した。VST 3.8.1 SDK（build 84）で100インスタンスのABI検証（float32/64）とValidator 47件が成功した。

## FMAの適用範囲と残響

[High・Band・Lowの3か所にFMAを使った実装](https://github.com/predicatejp/integral-vsti/commit/0a103f65dd24eec648db06170527c9f53da1b3c1) と `45c9f38` を2026-12-15 02:49:26〜02:52:24（日本時間、ビルドを含む）に比較した。seedは `2026121506`。再現には下記の変更後コミットとseedをこの値に置き換える。

この実装は3出力の算術命令を1段8個から5個に減らし、103条件の最大相対RMS誤差は−232.8 dBだった。一方、処理時間は9件で短縮、12件で増加、10件で差を検出できなかった。増加した12件では全20組で時間が延び、`release-tail` は+57.17%（平均差+19.268 ns、95%信頼区間+19.047〜+19.489 ns）だった。対応差のShapiro–Wilk検定で16件のp値が0.05未満となり、ラグ1相関は−0.38〜+0.38だった。

### 残響が一定になった後の処理

`Filter::process_tail_samples` は最初の1サンプルで積分器の履歴が変化しなければ、同じ出力を区間の残りへコピーする。非正規化数をゼロにするFTZが有効なとき、積分器への更新量が十分に小さくなると、乗算の結果がゼロになり、履歴が一定になる。BandやLowにFMAを使うと、積の段階では丸めず履歴を足した結果で判定するため、微小な変化が続く場合がある。

標準ベンチマークの一時コピーで、この一括処理の適用数を調べた。48 kHz・256サンプル、準備後の4秒分を対象に、各Voiceで区間の先頭を除いたフレーム数を合計した。時間測定と切り離し、各案とも同じ条件で確認した。

| FMAの適用箇所 | release-tailで一括処理したフレーム数 | saw-chordsで一括処理したフレーム数 |
| --- | ---: | ---: |
| 変更前 | 579,364 | 635,504 |
| High・Band・Low | 0 | 78,090 |
| High・Band | 286,114 | 477,044 |
| High・Low | 142,320 | 160,094 |
| High | 579,364 | 635,504 |
| 非ゼロ入力のみHigh・Band・Low | 579,364 | 635,504 |

`release-tail` で一括処理の対象になり得る区間の先頭を除いたフレーム数は629,744だった。3か所にFMAを使うと、そのうち580,502フレームで、各区間の先頭サンプルの処理直後に積分器の全値の絶対値が10⁻³⁰⁰未満でありながら履歴が変化していた。HighだけにFMAを使った場合と、非ゼロ入力に限り3か所で使った場合は、確認した7ケースすべてで一括処理したフレーム数が変更前と一致した。

[適用数の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/counts.csv) · [3か所に適用した場合の測定値と検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/first-paired.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/first-timing.svg) · [出力波形の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/first-samples.json) · [SVF単体の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/first-svf.csv)

### HighだけにFMAを使う場合

[Highだけを変更](https://github.com/predicatejp/integral-vsti/commit/2bcbced7d0faf24fbfd8782ba1f1fefe6ec2603a)して、同じ `45c9f38` と比較した。2026-12-15 02:54:55〜02:57:51（日本時間、ビルドを含む）、seedは `2026121507`。測定は毎回、変更前も含めて独立にやり直した。

1段あたりの算術命令は8個から7個になった。103条件の最大相対RMS誤差は−235.1 dB。`release-tail` の平均差は+0.42%で有意差を検出できなかった。一方、`slow-pad`、`square-lead` など7件で0.98〜1.76%増加し、いずれも実行順別、測定前半と後半の両方で平均差が正だった。ほか24件で有意差を検出できず、有意に短縮したケースはなかった。対応差のShapiro–Wilk検定で17件のp値が0.05未満となり、ラグ1相関は−0.46〜+0.81だった。

[Highだけに適用した場合の測定値と検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/second-paired.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/second-timing.svg) · [出力波形の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/second-samples.json) · [SVF単体の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/second-svf.csv)

## 条件と再現手順

- 変更前は [main の 45c9f38](https://github.com/predicatejp/integral-vsti/commit/45c9f382a4ad4aac97c4a707e10e8fdc7a790938)、変更後は [01745ec](https://github.com/predicatejp/integral-vsti/commit/01745ec45bb39e0e312b31c3fbf9ecdffa703136)。同じ[標準ベンチマーク](https://github.com/predicatejp/integral-vsti/blob/01745ec45bb39e0e312b31c3fbf9ecdffa703136/benchmarks/README.md)から、音色を固定した演奏31ケースを選んだ。
- Linux 6.1.0-41-amd64、Intel Core i9-14900Kの論理CPU 6、Rust 1.99.1、AVX2・FMA、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1。
- 48 kHz、256サンプル。準備2秒分と本測定と同じ演奏4秒分を1周以上処理し、再初期化後の準備を含めて実時間10 ms以上のウォームアップ後に4秒分を計測した。
- 2026-12-15 03:00:39〜03:03:34（日本時間、ビルドを含む）。20ブロックのそれぞれで31ケース×変更前後の62実行を無作為に並べた。seedは `2026121508`、ブロック間は5秒。全1,240実行を用い、対応のある両側t検定と31ケースに対するHolm補正を行った。有意水準は5%。

変更後の作業ツリーで計測用のPython環境を有効にして実行する。

```sh
git worktree add --detach target/perf-before 45c9f382a4ad4aac97c4a707e10e8fdc7a790938
python3 scripts/bench-standard.py --before target/perf-before --after . \
  --rate 48000 --block 256 --audio-seconds 4 --cpu 6 \
  --blocks 20 --seed 2026121508 --cooldown-seconds 5 --burn-in-ms 10 \
  --case sine-mono --case saw-bass --case triangle-pluck \
  --case square-lead --case saw-chords --case slow-pad \
  --case three-osc-keys --case phase-mod-bell --case portamento-lead \
  --case soft-bass --case hard-lead --case compressor-bass \
  --case compressor-chords --case delay-lead --case ping-pong-keys \
  --case reverb-pad --case chorus-pad --case flanger-lead \
  --case phaser-keys --case eq-keys --case limiter-chords \
  --case chain-pad --case chain-lead --case release-tail \
  --case idle-pad --case phase-mod-saw --case phase-mod-square \
  --case phase-mod-triangle --case phase-mod-unison --case master-unity \
  --case delay-tempo \
  --output target/performance/paired.json
```

[全実行の順序・時刻・測定値・検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/paired.json) · [音声比較とSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/stereo-svf-fma-2026-12-15/timing.svg)

各実行の開始・終了時刻は測定開始からの相対時間（ns）。JSON内のコンパイラー出力先は作業ディレクトリを `<work>` に置換した。
