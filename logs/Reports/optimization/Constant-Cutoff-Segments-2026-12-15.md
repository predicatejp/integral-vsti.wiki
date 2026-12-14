# カットオフ変調が一定の区間でフィルタ係数をまとめて準備する

2026-12-15 · [DSP最適化のログ](Logs-Optimization) · [開発手順](Development)

**パッド4音色と `release-tail` で、ステレオ1サンプル当たりの平均処理時間が2.66〜3.76%短縮した。** 通常演奏31ケースを各20組測定し、Holm補正後に5件で短縮を検出した。残り26件では有意差を検出できなかった。`three-osc-keys` では20組中18組で処理時間が増えており、性能低下の可能性が残る。音源の出力は全103条件で一致した。

## 固定係数を使う条件

従来は音程が一定で位相変調がなく、ベロシティを反映したCutoff Amountが0のとき、区間の先頭でフィルタの設定を確定していた。Amountが0以外のときは、同じ係数をキャッシュから取得できても、サンプルごとに周波数の換算や設定の検証、係数の照合を繰り返していた。

変更後は、カットオフ用AHDSRがHoldかSustainで一定のときと、音量のReleaseが続く間にカットオフのReleaseが終了したときにも、固定係数の処理を使える。先頭を通常どおり発音した後、残りの区間が段の境界にかからず、次の変調量が先頭で使った変調量と一致することを確認する。先頭の更新でAttackやReleaseが完了し、次の値が変わる場合はサンプルごとの処理を続ける。

固定係数には先頭の変調倍率を反映する。カットオフ用AHDSRは区間の長さだけ進め、フィルタの積分器と音量用AHDSRはサンプルごとに更新する。

## 固定係数を使えた割合

速度測定とは別に、一時コピーで `Voice::generate_one_sample` の `active` が真の回数と、そのうち `FIXED` が真の回数を数えた。下表ではベロシティ補正後のAmountが0以外の8ケースについて、48 kHzで準備後4秒間に処理した各Voiceのサンプル数を合計した。各区間の先頭は通常処理のため、固定係数を使った数から除いた。

| 対象 | ブロック長 | 発音中の合計 | Hold・Sustainで固定 | 変調終了後に固定 | 固定係数の割合 |
| --- | ---: | ---: | ---: | ---: | ---: |
| パッド4ケースの各演奏 | 256 | 979,208 | 242,461 | 261,287 | 51.44% |
| パッド4ケースの各演奏 | 32 | 979,208 | 241,800 | 260,400 | 51.29% |
| release-tail | 256 | 105,604 | 0 | 103,022 | 97.56% |
| release-tail | 32 | 105,604 | 0 | 102,300 | 96.87% |
| ベース3ケースの各演奏 | 256・32 | 192,000 | 0 | 0 | 0% |

パッドは `slow-pad`、`reverb-pad`、`chorus-pad`、`chain-pad`。ベースは `saw-bass`、`soft-bass`、`compressor-bass` で、ノートオンから190 msでノートオフを受けるため、250 msのカットオフ用Decayが完了する前にReleaseに移る。固定係数の割合は各Voiceの発音中に限った集計で、音源全体の処理時間の短縮率とは異なる。

[ケース別の適用数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/constant-cutoff-segments-2026-12-15/counts.csv)

## 測定結果

![固定演奏31ケースの処理時間の変化率](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/constant-cutoff-segments-2026-12-15/timing.svg)

パッド4音色のうち `slow-pad`、`chorus-pad`、`chain-pad` と、音量のReleaseを含む `release-tail` は20組すべてで短縮した。`reverb-pad` は19組で短縮した。5件とも、前半と後半の10組ずつに分けた場合も、変更前後の実行順で分けた場合も、平均差は負だった。

`three-osc-keys` は平均+1.45%（+1.101 ns）、対応差の中央値は+0.453 nsだった。補正前の95%信頼区間は+0.396〜+1.806 ns、Holm補正後のp値は0.105。変更前を先に実行した9組の平均差は変更前の全体平均に対して+0.39%、変更後を先に実行した11組では+2.32%だった。前半は+1.11%、後半は+1.79%で、実行順と時期のどちらで分けても平均差は正だった。この音色はCutoff Amountが0で、変更前から固定係数の処理を使っている。今回の比較から増加の原因は特定できない。

対応差のShapiro–Wilk検定では13件でp値が0.05未満となり、ラグ1相関は−0.34〜+0.32だった。例えば `square-lead` の平均差は+1.28%で、変更前の平均に対して+26.55%の差が出た組がある。すべての測定値を解析に含めた。分布の偏りがあり、無作為化と休止時間だけで各組の独立性を保証できないため、有意差を検出できなかったケースで同等の性能とは結論できない。

時間の単位はステレオ1サンプル当たりのns。平均差は各組の変更後から変更前を引いた値の平均。変化率は平均差を変更前の平均で割った値で、負の値が短縮を示す。表の95%信頼区間はケースごとの平均差に対する補正前の区間。図ではその両端を変更前の平均で割って百分率で示した。

| ケース | 変更前 | 変更後 | 平均差 | 変化率 | 95%信頼区間 | Holm補正p値 | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 9.048 | 8.935 | -0.113 | -1.24% | [-0.392, +0.167] | 1 | 検出せず |
| saw-bass | 32.313 | 32.446 | +0.134 | +0.41% | [-0.084, +0.352] | 1 | 検出せず |
| triangle-pluck | 22.135 | 21.940 | -0.195 | -0.88% | [-0.671, +0.281] | 1 | 検出せず |
| square-lead | 24.037 | 24.343 | +0.307 | +1.28% | [-0.406, +1.019] | 1 | 検出せず |
| saw-chords | 99.058 | 99.386 | +0.328 | +0.33% | [-1.555, +2.212] | 1 | 検出せず |
| slow-pad | 172.426 | 165.948 | -6.478 | -3.76% | [-7.553, -5.402] | 3.255e-09 | 短縮 |
| three-osc-keys | 75.940 | 77.041 | +1.101 | +1.45% | [+0.396, +1.806] | 0.105 | 検出せず |
| phase-mod-bell | 67.796 | 67.409 | -0.387 | -0.57% | [-1.317, +0.543] | 1 | 検出せず |
| portamento-lead | 32.439 | 32.564 | +0.125 | +0.39% | [-0.073, +0.323] | 1 | 検出せず |
| soft-bass | 40.148 | 39.995 | -0.153 | -0.38% | [-0.354, +0.048] | 1 | 検出せず |
| hard-lead | 26.132 | 25.943 | -0.189 | -0.72% | [-0.471, +0.093] | 1 | 検出せず |
| compressor-bass | 41.455 | 41.503 | +0.048 | +0.12% | [-0.108, +0.205] | 1 | 検出せず |
| compressor-chords | 109.581 | 109.628 | +0.046 | +0.04% | [-0.614, +0.707] | 1 | 検出せず |
| delay-lead | 27.263 | 27.212 | -0.052 | -0.19% | [-0.375, +0.272] | 1 | 検出せず |
| ping-pong-keys | 73.973 | 71.004 | -2.969 | -4.01% | [-9.302, +3.364] | 1 | 検出せず |
| reverb-pad | 180.689 | 175.888 | -4.801 | -2.66% | [-5.704, -3.898] | 2.476e-08 | 短縮 |
| chorus-pad | 177.749 | 172.002 | -5.747 | -3.23% | [-6.585, -4.910] | 3.533e-10 | 短縮 |
| flanger-lead | 30.358 | 30.526 | +0.167 | +0.55% | [-0.302, +0.637] | 1 | 検出せず |
| phaser-keys | 111.295 | 111.510 | +0.215 | +0.19% | [-0.601, +1.031] | 1 | 検出せず |
| eq-keys | 110.234 | 110.926 | +0.692 | +0.63% | [-0.624, +2.008] | 1 | 検出せず |
| limiter-chords | 98.307 | 99.138 | +0.831 | +0.85% | [-0.569, +2.231] | 1 | 検出せず |
| chain-pad | 203.099 | 197.387 | -5.711 | -2.81% | [-6.513, -4.909] | 1.904e-10 | 短縮 |
| chain-lead | 65.195 | 65.120 | -0.075 | -0.11% | [-0.278, +0.129] | 1 | 検出せず |
| release-tail | 33.211 | 32.075 | -1.136 | -3.42% | [-1.336, -0.936] | 8.192e-09 | 短縮 |
| idle-pad | 3.440 | 3.454 | +0.014 | +0.40% | [-0.040, +0.068] | 1 | 検出せず |
| phase-mod-saw | 72.167 | 72.383 | +0.216 | +0.30% | [-0.162, +0.594] | 1 | 検出せず |
| phase-mod-square | 74.282 | 74.075 | -0.208 | -0.28% | [-0.490, +0.074] | 1 | 検出せず |
| phase-mod-triangle | 71.914 | 71.926 | +0.012 | +0.02% | [-0.171, +0.195] | 1 | 検出せず |
| phase-mod-unison | 222.333 | 222.112 | -0.221 | -0.10% | [-0.631, +0.189] | 1 | 検出せず |
| master-unity | 8.862 | 8.901 | +0.039 | +0.44% | [-0.047, +0.125] | 1 | 検出せず |
| delay-tempo | 27.329 | 27.343 | +0.014 | +0.05% | [-0.153, +0.181] | 1 | 検出せず |

## 音声と状態の検証

準備後4秒間のステレオ出力（float64）を比較した。左右を合わせた誤差RMSを変更前の出力RMSで割り、10⁻⁴（−80 dB）以下を許容した。変更前が無音の場合は全サンプルが0のままかを検査した。

103条件すべてで左右の全サンプルが一致した。音が出る100条件で誤差RMSは0、無音の3条件では無音を維持した。

| サンプルレート | ブロック長 | 比較対象 |
| --- | ---: | --- |
| 48 kHz | 256 | 通常演奏31件とオートメーション5件 |
| 44.1 kHz | 127 | 通常演奏31件 |
| 96 kHz | 2,048 | 通常演奏31件 |
| 44.1 kHz | 1 | triangle-pluck、saw-chords、slow-pad、three-osc-keys、release-tail |

オートメーションには `auto-cutoff`、`auto-cutoff-amount`、`auto-cutoff-attack`、`auto-resonance`、`auto-filter-stages` を使った。

`series_preserves_filter_tail_silence_retrigger_and_modulation` に48 kHz・32サンプルの区間を6つ追加した。カットオフ用AHDSRはAttackとReleaseが各1サンプル、Holdが1.5 ms、Decayが0 ms、Sustainが0.25、Amountが2,400 cent。再発音後のHold、区間途中のSustainへの移行、Sustain、ノートオフ後に音量だけが変化する区間を検査した。通常の系列生成と複数Voiceで変調倍率を共有する系列生成について、単サンプル処理に対する区間ごとの相対RMS誤差、左チャンネルの無音、区間末尾の変調量を確認した。

Linux x86_64でRust 1.95.0と1.99.1のtest・release各184件、標準ベンチマークのRust 8件とPython 9件が成功した。VST 3.8.1 SDK（build 84）で100インスタンスのABI検証（float32/64）とValidator 47件が成功した。

## 条件と再現手順

- 変更前は [main の 2621ab4](https://github.com/predicatejp/integral-vsti/commit/2621ab4f163aa60c0029aea938d4fe9331d1394a)、変更後は [3c13bb8](https://github.com/predicatejp/integral-vsti/commit/3c13bb8b5d4ca38e35dbd04332714d336feae184)。同じ[標準ベンチマーク](https://github.com/predicatejp/integral-vsti/blob/3c13bb8b5d4ca38e35dbd04332714d336feae184/benchmarks/README.md)から、音色を固定した演奏31ケースを選んだ。
- Linux 6.1.0-41-amd64、Intel Core i9-14900Kの論理CPU 6、Rust 1.99.1、AVX2・FMA、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1。
- 48 kHz、256サンプル。準備2秒分と本測定と同じ演奏4秒分を1周以上処理し、再初期化後の準備を含めて実時間10 ms以上のウォームアップ後に4秒分を計測した。
- 2026-12-15 03:46:06〜03:48:58（日本時間、ビルドを含む）。20ブロックのそれぞれで31ケース×変更前後の62実行を無作為に並べた。seedは `2026121511`、ブロック間は5秒。全1,240実行を用い、対応のある両側t検定と31ケースに対するHolm補正を行った。有意水準は5%。

変更後の作業ツリーで計測用のPython環境を有効にして実行する。

```sh
git worktree add --detach target/perf-before 2621ab4f163aa60c0029aea938d4fe9331d1394a
python3 scripts/bench-standard.py --before target/perf-before --after . \
  --rate 48000 --block 256 --audio-seconds 4 --cpu 6 \
  --blocks 20 --seed 2026121511 --cooldown-seconds 5 --burn-in-ms 10 \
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

[全実行の順序・時刻・測定値・検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/constant-cutoff-segments-2026-12-15/paired.json) · [音声比較とSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/constant-cutoff-segments-2026-12-15/samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/constant-cutoff-segments-2026-12-15/timing.svg)

各実行の開始・終了時刻は測定開始からの相対時間（ns）。JSON内のコンパイラー出力先は作業ディレクトリを `<work>` に置換した。
