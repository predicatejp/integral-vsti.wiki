# カットオフ変調量が0の定常区間でAHDSRの更新をまとめる

2026-12-15 · [DSP最適化のログ](Logs-Optimization) · [開発手順](Development)

固定演奏31ケースのうち4件でステレオ1サンプル当たりの平均処理時間が6.83〜9.52%短縮した。この4件はどれも全20組で短縮し、Holm補正後に有意差があった。残る27件では有意差を検出できなかった。音声は103条件すべてで変更前と一致した。

## カットオフ用AHDSRの更新

フィルタのカットオフ変調量が0なら、カットオフ用AHDSRの現在値はその区間の出力に影響しない。ただし、変調を戻した時点の値と再発音時のAttack開始値には、区間中の経過時間を反映する必要がある。

音程が一定で位相変調がなく、ベロシティを反映した変調量が0の固定フィルタ経路を対象にした。先頭サンプルでノートや入力の変更を反映し、残りの区間が同じ段に収まるときは音声ループの前に経過サンプル数と残数をまとめて更新する。元から各段の値を絶対時刻から求めているため、区間直後の値を同じ式で計算できる。段の境界に達する場合や未処理のノート変更がある場合は、従来どおり1サンプルずつ進める。音量用AHDSRとフィルタ履歴は毎サンプル更新する。

固定演奏31ケースのうち16ケースにこの経路を使える区間がある。たとえば `saw-chords` と `three-osc-keys` は複数のVoiceでこの経路を通る。`portamento-lead` では音程移行中を除く。一方、`slow-pad` はカットオフを変調し、`phase-mod-bell` は位相を変調する。

## 測定結果

![固定演奏31ケースの処理時間の変化率](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/batch-cutoff-envelope-2026-12-15/timing.svg)

- 一括更新を使える16件のうち、`triangle-pluck` は9.52%、`sine-mono` は8.73%、`master-unity` は8.31%、`three-osc-keys` は6.83%短縮した。測定の前後半で分けても、各組でどちらを先に実行したかで分けても短縮した。残り12件と、一括更新を通らない15件では有意差を検出できなかった。
- `saw-chords` は平均−1.03%で、前半10組で+0.30%、後半10組で−2.37%だった。変更前を先に実行した組で−2.65%、変更後を先に実行した組で+0.29%と、実行順でも方向が変わった。`compressor-bass` は20組中15組で増加し、前後半と実行順のどちらで分けても平均は増加した。全体の平均差は+0.121 ns（+0.29%）、95%信頼区間は−0.001〜+0.242 nsだった。
- 増加率が最大の `phase-mod-triangle` は+1.20%。`phase-mod-unison` は平均+0.42%で、補正前の95%信頼区間は0を上回ったが、Holm補正後のp値は0.05974だった。差が検出されなかったケースにも小幅な増加の可能性が残る。
- 対応差のShapiro–Wilk検定で31件中18件のp値が0.05を下回った。短縮を検出した4件はいずれも0.05以上だった。全31件のラグ1相関は−0.35〜+0.41だった。正規性や独立性には不確かさがあり、t検定と信頼区間の解釈には注意が要る。全測定値を使い、外れ値も残した。

時間の単位はステレオ1サンプル当たりのns。平均差は各組の変更後から変更前を引いた値の平均。変化率は平均差を変更前の平均で割った値で、負の値が短縮を示す。表の95%信頼区間はケースごとの平均差に対する補正前の区間。図ではその両端を変更前の平均で割って百分率で示した。

| ケース | 変更前 | 変更後 | 平均差 | 変化率 | 95%信頼区間 | Holm補正p値 | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 9.746 | 8.895 | -0.851 | -8.73% | [-0.941, -0.760] | 1.259e-12 | 短縮 |
| saw-bass | 32.987 | 32.921 | -0.066 | -0.20% | [-0.451, +0.320] | 1 | 検出せず |
| triangle-pluck | 24.171 | 21.870 | -2.301 | -9.52% | [-2.487, -2.116] | 8.031e-15 | 短縮 |
| square-lead | 24.549 | 24.410 | -0.140 | -0.57% | [-0.456, +0.177] | 1 | 検出せず |
| saw-chords | 101.598 | 100.548 | -1.050 | -1.03% | [-2.845, +0.745] | 1 | 検出せず |
| slow-pad | 175.389 | 175.510 | +0.121 | +0.07% | [-0.860, +1.101] | 1 | 検出せず |
| three-osc-keys | 81.975 | 76.380 | -5.595 | -6.83% | [-6.421, -4.769] | 4.118e-10 | 短縮 |
| phase-mod-bell | 67.316 | 67.757 | +0.441 | +0.65% | [-0.082, +0.963] | 1 | 検出せず |
| portamento-lead | 33.096 | 33.199 | +0.103 | +0.31% | [-0.139, +0.346] | 1 | 検出せず |
| soft-bass | 40.560 | 40.628 | +0.068 | +0.17% | [-0.084, +0.221] | 1 | 検出せず |
| hard-lead | 26.901 | 26.691 | -0.210 | -0.78% | [-0.602, +0.183] | 1 | 検出せず |
| compressor-bass | 41.947 | 42.068 | +0.121 | +0.29% | [-0.001, +0.242] | 1 | 検出せず |
| compressor-chords | 111.927 | 111.791 | -0.136 | -0.12% | [-0.729, +0.457] | 1 | 検出せず |
| delay-lead | 27.894 | 27.736 | -0.158 | -0.56% | [-0.470, +0.155] | 1 | 検出せず |
| ping-pong-keys | 71.128 | 71.161 | +0.033 | +0.05% | [-0.478, +0.544] | 1 | 検出せず |
| reverb-pad | 189.905 | 185.287 | -4.617 | -2.43% | [-15.331, +6.096] | 1 | 検出せず |
| chorus-pad | 181.239 | 181.503 | +0.264 | +0.15% | [-0.618, +1.146] | 1 | 検出せず |
| flanger-lead | 30.885 | 30.788 | -0.096 | -0.31% | [-0.431, +0.238] | 1 | 検出せず |
| phaser-keys | 113.533 | 113.180 | -0.353 | -0.31% | [-1.210, +0.503] | 1 | 検出せず |
| eq-keys | 113.498 | 111.812 | -1.686 | -1.49% | [-3.239, -0.134] | 0.8705 | 検出せず |
| limiter-chords | 101.308 | 100.606 | -0.702 | -0.69% | [-1.439, +0.035] | 1 | 検出せず |
| chain-pad | 206.355 | 206.396 | +0.042 | +0.02% | [-0.882, +0.965] | 1 | 検出せず |
| chain-lead | 65.917 | 65.928 | +0.011 | +0.02% | [-0.548, +0.570] | 1 | 検出せず |
| release-tail | 33.523 | 33.367 | -0.155 | -0.46% | [-0.522, +0.212] | 1 | 検出せず |
| idle-pad | 3.418 | 3.381 | -0.037 | -1.07% | [-0.114, +0.041] | 1 | 検出せず |
| phase-mod-saw | 71.890 | 72.329 | +0.439 | +0.61% | [-0.124, +1.003] | 1 | 検出せず |
| phase-mod-square | 74.305 | 74.450 | +0.145 | +0.19% | [-0.371, +0.660] | 1 | 検出せず |
| phase-mod-triangle | 71.774 | 72.638 | +0.864 | +1.20% | [-0.050, +1.778] | 1 | 検出せず |
| phase-mod-unison | 222.005 | 222.939 | +0.935 | +0.42% | [+0.381, +1.488] | 0.05974 | 検出せず |
| master-unity | 9.722 | 8.914 | -0.808 | -8.31% | [-0.877, -0.739] | 2.367e-14 | 短縮 |
| delay-tempo | 28.042 | 27.777 | -0.265 | -0.95% | [-0.463, -0.067] | 0.2939 | 検出せず |

## 音声と状態の検証

準備後4秒間のステレオ出力（float64）を変更前と比較した。次の全103条件で出力が完全に一致した。発音のある100条件では変更前の出力RMSに対する誤差RMSの比は0（許容値10⁻⁴、−80 dB）。変更前が無音の3条件も全サンプルが0だった。

| サンプルレート | ブロック長 | 検証条件 |
| --- | ---: | --- |
| 48 kHz | 256 | 固定演奏31件とオートメーション5件 |
| 44.1 kHz | 127 | 固定演奏31件 |
| 96 kHz | 2,048 | 固定演奏31件 |
| 44.1 kHz | 1 | triangle-pluck、saw-chords、slow-pad、three-osc-keys、release-tail |

オートメーションは `auto-cutoff`、`auto-cutoff-amount`、`auto-cutoff-attack`、`auto-resonance`、`auto-amp-attack` を使った。

- エンベロープ単体で整数・端数レートを使い、33サンプルごとに現在値、経過数、残数、発音状態を逐次更新と照合した。Attackの境界直前からRelease終了後までを含む。
- 48 kHzでカットオフのAttackを5 ms（240サンプル）に設定し、発音から32サンプル後に変調を戻す場合と、192サンプル後に変調を戻すと同時に再発音する場合を検証した。通常の系列処理とカットオフ倍率を共有する系列処理で、変調量と出力を単サンプル処理と照合した。
- Linux x86_64でRust 1.95.0と1.99.1のtest・release各184件、標準ベンチマークのRust 8件とPython 9件が成功した。VST 3.8.1 SDK（build 84）で100インスタンスのABI検証（float32/64）とValidator 47件が成功した。

## 比較した実装と採用判断

### 区間の出力後にまとめて進める実装

[39037ab](https://github.com/predicatejp/integral-vsti/commit/39037abadd4d81302ef448ce225656e64d43b1ca) は、固定区間の出力処理を終えた時点でカットオフ用AHDSRを進める。この実装と `4785bcf` を2026-12-15 01:43:50〜01:46:43（日本時間、ビルドを含む）に比較した。seedは `2026121504`。下記の再現手順の変更後コミットとseedをこの値に置き換える。

3件で有意に短縮し、2件で有意に増加、26件で差を検出できなかった。`saw-chords` は全20組で増加し、平均差は+0.783 ns（+0.78%、95%信頼区間+0.582〜+0.985 ns）。`compressor-bass` は17組で増加し、平均差は+0.273 ns（+0.65%、同+0.139〜+0.407 ns）。両ケースとも実行順で分けても測定前後半で分けても増加した。全31件のうち18件でShapiro–Wilk検定のp値が0.05を下回り、ラグ1相関は−0.68〜+0.43だった。出力は103条件で一致したが、処理時間が増加したため採用を見送った。

`compressor-bass` はカットオフ変調量が0でなく、一括更新を通らない。標準ベンチマークの機械語を調べると、両経路が入る `Voice::generate_samples` のスタック確保量が変更前の344バイトから536バイトに増え、ループの後まで区間長を保持していた。スタックへの退避や再読込の増加が影響した可能性がある。そこで、先頭サンプルの直後に一括更新を済ませ、固定区間に入る際に確認したサンプルレートを再利用した。スタック確保量は376バイトになった。性能への影響は各実装と変更前を独立に測定して判断した。

[全実行・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/batch-cutoff-envelope-2026-12-15/first-paired.json) · [波形比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/batch-cutoff-envelope-2026-12-15/first-samples.json) · [31ケースの図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/batch-cutoff-envelope-2026-12-15/first-timing.svg)

## 条件と再現手順

- 変更前は [main の 4785bcf](https://github.com/predicatejp/integral-vsti/commit/4785bcf611e244e69e4d51dc6fe691a3af332f6d)、変更後は [df97778](https://github.com/predicatejp/integral-vsti/commit/df97778196ce67cf595f5e5e85c4de61abd57483)。同じ[標準ベンチマーク](https://github.com/predicatejp/integral-vsti/blob/df97778196ce67cf595f5e5e85c4de61abd57483/benchmarks/README.md)から、音色を固定した演奏31ケースを選んだ。
- Linux 6.1.0-41-amd64、Intel Core i9-14900Kの論理CPU 6、Rust 1.99.1、AVX2・FMA、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1。
- 48 kHz、256サンプル。準備2秒分と本測定と同じ演奏4秒分を1周以上処理し、再初期化後の準備を含めて実時間10 ms以上のウォームアップ後に4秒分を計測した。
- 2026-12-15 01:48:34〜01:51:27（日本時間、ビルドを含む）。20ブロックのそれぞれで31ケース×変更前後の62実行を無作為に並べた。seedは `2026121505`、ブロック間は5秒。全1,240実行を用い、対応のある両側t検定と31ケースに対するHolm補正を行った。有意水準は5%。

変更後の作業ツリーで計測用のPython環境を有効にして実行する。

```sh
git worktree add --detach target/perf-before 4785bcf611e244e69e4d51dc6fe691a3af332f6d
python3 scripts/bench-standard.py --before target/perf-before --after . \
  --rate 48000 --block 256 --audio-seconds 4 --cpu 6 \
  --blocks 20 --seed 2026121505 --cooldown-seconds 5 --burn-in-ms 10 \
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

[全実行の順序・時刻・測定値・検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/batch-cutoff-envelope-2026-12-15/paired.json) · [音声比較とSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/batch-cutoff-envelope-2026-12-15/samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/batch-cutoff-envelope-2026-12-15/timing.svg)

各実行の開始・終了時刻は測定開始からの相対時間（ns）。JSON内のコンパイラー出力先は作業ディレクトリを `<work>` に置換した。
