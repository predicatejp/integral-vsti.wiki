# 位相変調時に使わないカットオフ変調量の計算を省く

2026-12-15 · [DSP最適化のログ](Logs-Optimization) · [開発手順](Development)

**処理時間の短縮幅が小さかったため、採用を見送った。** [PR #126](https://github.com/predicatejp/integral-vsti/pull/126) は未マージでクローズした。

位相変調を使う6ケースすべてで、ステレオ1サンプル当たりの平均処理時間が0.88〜1.70%短縮した。 通常演奏31ケースを各20組測定した。残り25件ではHolm補正後に有意差を検出できなかった。フィルタ有効時の追加18条件を含む計123条件で、変更前後の音声出力が一致した。

## フィルタの有無で変わる処理

位相変調では発振器ごとに最大32サンプルをまとめて生成する。変更前は音量用AHDSRを処理するループでカットオフ用AHDSRの値にも毎回Amountを掛け、32要素の配列に保存していた。フィルタが無効なら配列の値を一度も使わない。

[Voiceの系列処理](https://github.com/predicatejp/integral-vsti/blob/440673c3c40be1e07a3aba57ce9a7a336c1ef257/src/voice.rs#L635-L735)では、フィルタが無効なら `advance_samples` で区間全体を進める。AHDSRの同じ段に収まる区間では、区間直後の値だけを求める。段の境界を含む場合は1サンプルずつ進める。音量のReleaseが先に終わることもあるため、発振が止まった後もカットオフ用AHDSRは時間どおりに進める。

フィルタが有効なら、カットオフ変調量を各サンプルのフィルタ処理の直前に求め、処理後にAHDSRを更新する。発振器の生成順序はOsc3、Osc2、Osc1のままとした。

## 測定結果

![通常演奏31ケースの処理時間の変化率と信頼区間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/phase-mod-cutoff-2026-12-15/timing.svg)

`phase-mod-bell` と `phase-mod-unison` は20組すべて、残りの位相変調4件は各19組で短縮した。6件とも、前半・後半の10組ずつに分けた場合も、変更前と変更後のどちらを先に実行したかで分けた場合も平均差は負だった。短縮率が最も大きかったのは `phase-mod-triangle` の1.70%。短縮時間が最も大きかったのは `phase-mod-unison` の1.962 nsだった。

平均の増加率が最も大きかった `phaser-keys` は20組中16組で遅くなった。平均差は+1.072 ns（+0.96%）、中央値は+0.733 ns、補正前の95%信頼区間は+0.108〜+2.035 ns、Holm補正後のp値は0.777だった。変更前を先に測った10組の平均差は変更前の全体平均に対して+0.24%、変更後を先に測った10組では+1.68%。この音色は位相変調を使わず、今回変更した処理を通らない。今回の計測では増加の原因は特定できず、性能低下の可能性は残る。

対応差のShapiro–Wilk検定では31件中19件でp値が0.05未満だった。位相変調6件のうち4件もこれに含まれる。ラグ1相関は全体で−0.38〜+0.20。外れ値を除かず全測定値を使った。分布に偏りがあり、順序の無作為化と休止だけで独立性を保証できないため、各組での変化の向きも確認した。有意差が検出されなかったケースの性能が同等とは限らない。

単位はステレオ1サンプル当たりのns。各組で変更後の時間から変更前の時間を引き、その平均を変更前の平均時間で割って変化率を求めた。負の値は短縮を示す。表の95%信頼区間は個々の平均差に対する補正前の区間で、図では両端を変更前の平均時間に対する比率で示した。

| ケース | 変更前 | 変更後 | 平均差 | 変化率 | 95%信頼区間 | Holm補正p値 | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 9.206 | 8.992 | -0.215 | -2.33% | [-0.489, +0.060] | 1 | 検出せず |
| saw-bass | 32.259 | 32.185 | -0.074 | -0.23% | [-0.209, +0.060] | 1 | 検出せず |
| triangle-pluck | 21.956 | 22.001 | +0.045 | +0.21% | [-0.204, +0.294] | 1 | 検出せず |
| square-lead | 24.017 | 24.069 | +0.052 | +0.21% | [-0.109, +0.212] | 1 | 検出せず |
| saw-chords | 99.447 | 99.265 | -0.182 | -0.18% | [-0.854, +0.490] | 1 | 検出せず |
| slow-pad | 166.574 | 166.743 | +0.169 | +0.10% | [-0.654, +0.993] | 1 | 検出せず |
| three-osc-keys | 78.349 | 77.370 | -0.979 | -1.25% | [-2.680, +0.722] | 1 | 検出せず |
| phase-mod-bell | 67.133 | 66.098 | -1.035 | -1.54% | [-1.244, -0.826] | 9.28e-08 | 短縮 |
| portamento-lead | 32.563 | 32.572 | +0.010 | +0.03% | [-0.213, +0.232] | 1 | 検出せず |
| soft-bass | 39.970 | 39.849 | -0.121 | -0.30% | [-0.301, +0.058] | 1 | 検出せず |
| hard-lead | 26.059 | 26.109 | +0.050 | +0.19% | [-0.075, +0.175] | 1 | 検出せず |
| compressor-bass | 41.433 | 41.570 | +0.137 | +0.33% | [-0.134, +0.408] | 1 | 検出せず |
| compressor-chords | 111.579 | 111.215 | -0.364 | -0.33% | [-2.470, +1.742] | 1 | 検出せず |
| delay-lead | 27.320 | 27.458 | +0.138 | +0.51% | [-0.116, +0.393] | 1 | 検出せず |
| ping-pong-keys | 70.918 | 69.977 | -0.941 | -1.33% | [-1.390, -0.493] | 0.008132 | 短縮 |
| reverb-pad | 175.896 | 176.374 | +0.479 | +0.27% | [-0.060, +1.018] | 1 | 検出せず |
| chorus-pad | 172.706 | 172.471 | -0.235 | -0.14% | [-0.827, +0.357] | 1 | 検出せず |
| flanger-lead | 30.499 | 30.712 | +0.213 | +0.70% | [-0.152, +0.578] | 1 | 検出せず |
| phaser-keys | 111.725 | 112.796 | +1.072 | +0.96% | [+0.108, +2.035] | 0.7771 | 検出せず |
| eq-keys | 110.963 | 111.331 | +0.368 | +0.33% | [-0.181, +0.916] | 1 | 検出せず |
| limiter-chords | 99.168 | 99.307 | +0.139 | +0.14% | [-0.466, +0.745] | 1 | 検出せず |
| chain-pad | 197.873 | 198.268 | +0.394 | +0.20% | [-0.838, +1.626] | 1 | 検出せず |
| chain-lead | 65.375 | 65.456 | +0.081 | +0.12% | [-0.603, +0.765] | 1 | 検出せず |
| release-tail | 31.941 | 31.986 | +0.044 | +0.14% | [-0.144, +0.233] | 1 | 検出せず |
| idle-pad | 3.282 | 3.236 | -0.046 | -1.41% | [-0.111, +0.019] | 1 | 検出せず |
| phase-mod-saw | 71.992 | 70.888 | -1.104 | -1.53% | [-1.374, -0.834] | 1.854e-06 | 短縮 |
| phase-mod-square | 74.211 | 73.055 | -1.156 | -1.56% | [-1.579, -0.733] | 0.0004407 | 短縮 |
| phase-mod-triangle | 71.796 | 70.574 | -1.222 | -1.70% | [-1.595, -0.849] | 4.444e-05 | 短縮 |
| phase-mod-unison | 222.406 | 220.444 | -1.962 | -0.88% | [-2.571, -1.353] | 5.425e-05 | 短縮 |
| master-unity | 8.850 | 8.888 | +0.038 | +0.43% | [-0.034, +0.110] | 1 | 検出せず |
| delay-tempo | 27.461 | 27.637 | +0.176 | +0.64% | [-0.050, +0.402] | 1 | 検出せず |

## 音声と状態の検証

準備後の4秒間について、左右を合わせたステレオ出力（float64）の誤差RMSを変更前の出力RMSで割り、10⁻⁴（−80 dB）以下を許容した。標準の105条件と、フィルタを有効にした追加の18条件の全サンプルが一致した。発音した120条件で誤差RMSは0。変更前が無音の3条件では全サンプルが0のままだった。

| 設定 | 音色 | サンプルレートとブロック長 | 条件数 |
| --- | --- | --- | ---: |
| 標準 | 通常演奏31件 | 48 kHz・256、44.1 kHz・127、96 kHz・2,048 | 93 |
| 標準 | 位相変調6件 | 44.1 kHz・1、48 kHz・32 | 12 |
| 2段ローパスとカットオフ変調を追加 | 位相変調6件 | 48 kHz・256、44.1 kHz・33、96 kHz・2,048 | 18 |

位相変調6件は `phase-mod-bell`、`phase-mod-saw`、`phase-mod-square`、`phase-mod-triangle`、`phase-mod-unison`、`ping-pong-keys`。標準設定ではいずれもフィルタが無効。音声比較用のコピーでは変更前後とも `benchmarks/standard.rs` の `BELL` に `(9, 2.), (10, 1200.), (11, 2.), (19, 2400.)` を加えた。これによりFilterをLowPass2、Cutoffを1,200 cent、Qを2、Amountを2,400 centに設定した。速度の測定には標準設定だけを使った。

`series_preserves_filter_tail_silence_retrigger_and_modulation` に48 kHz・32サンプルの区間を3つ追加した。位相変調中にフィルタを無効にして発音し、次の区間でノートオフ、最後の区間でフィルタを有効にして再発音する。音量のReleaseは0 ms、カットオフのReleaseは100 ms。通常の系列処理とVoice間で倍率を共有する系列処理の両方で、単サンプル処理を基準に無音区間、再発音後の相対RMS誤差、区間末尾の変調量を確認した。一時コピーで時間を発振中のサンプル数だけ進めるようにすると、再発音後の変調量の差をこの検査で検出した。

Linux x86_64でRust 1.95.0と1.99.1のtest・release各184件、標準ベンチマークのRust 8件とPython 9件が成功した。VST 3.8.1 SDK（build 84）で100インスタンスのABI検証（float32/64）とValidator 47件が成功した。

## 条件と再現手順

- 変更前は [main の d2b77df](https://github.com/predicatejp/integral-vsti/commit/d2b77dfcee0a21c4a0e0ec50d24caa0e24f3cf7f)、変更後は [440673c](https://github.com/predicatejp/integral-vsti/commit/440673c3c40be1e07a3aba57ce9a7a336c1ef257)。同じ[標準ベンチマーク](https://github.com/predicatejp/integral-vsti/blob/440673c3c40be1e07a3aba57ce9a7a336c1ef257/benchmarks/README.md)から、音色を固定した演奏31ケースを選んだ。
- Linux 6.1.0-41-amd64、Intel Core i9-14900Kの論理CPU 6、Rust 1.99.1、AVX2・FMA、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1。
- 48 kHz、256サンプル。準備2秒分と本測定と同じ演奏4秒分を1周以上処理し、再初期化後の準備を含めて実時間10 ms以上のウォームアップ後に4秒分を計測した。
- 2026-12-15 11:46:25〜11:49:14（日本時間、ビルドを含む）。20ブロックのそれぞれで31ケース×変更前後の62実行を無作為に並べた。seedは `2026121512`、ブロック間は5秒。全1,240実行を用い、対応のある両側t検定と31ケースに対するHolm補正を行った。有意水準は5%。

変更後の作業ツリーで計測用のPython環境を有効にして実行する。

```sh
git worktree add --detach target/perf-before d2b77dfcee0a21c4a0e0ec50d24caa0e24f3cf7f
python3 scripts/bench-standard.py --before target/perf-before --after . \
  --rate 48000 --block 256 --audio-seconds 4 --cpu 6 \
  --blocks 20 --seed 2026121512 --cooldown-seconds 5 --burn-in-ms 10 \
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

[全実行の順序・時刻・測定値・検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/phase-mod-cutoff-2026-12-15/paired.json) · [音声比較とSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/phase-mod-cutoff-2026-12-15/samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/phase-mod-cutoff-2026-12-15/timing.svg)

各実行の開始・終了時刻は測定開始からの相対時間（ns）。JSON内のコンパイラー出力先は作業ディレクトリを `<work>` に置換した。
