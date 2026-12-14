# 音程とカットオフが一定の区間でフィルタ係数と段数をまとめて選ぶ

2026-12-14 · [DSP最適化のログ](Logs-Optimization) · [開発手順](Development)

48 kHz・256サンプルで音色を固定した31ケースを比較した。Holm補正後に15ケースで有意に処理時間が短くなり、有意な増加はなかった。16ケースでは差を検出できなかった。3発振器の鍵盤で12.07%、三角波のプラックで11.57%、ノコギリ波のコードで2.00%短縮した。

## 処理をまとめる条件

変更前も、カットオフ周波数・Q・サンプルレートが同じなら計算した係数を再利用していた。ただし、周波数の算出、設定値の検証、係数キャッシュの照合、出力と段数の選択を各Voiceで毎サンプル繰り返していた。

区間の先頭では従来どおり1サンプルを生成してノートと設定を反映する。音程が安定し、ベロシティ補正後のカットオフ変調量が0なら、残りのサンプルに対するフィルタの設定を一度だけ確認する。先頭が無音でフィルタ履歴も空なら係数を準備せずに戻る場合があるため、残りの先頭で現在の設定を使ってキャッシュを照合する。ここで係数、出力の種類、段数を求める。各サンプルでは発振器出力に音量エンベロープを掛け、左右の入力の有限性を確認し、準備した設定に従って積分器を更新する。

音程の移行中やカットオフ変調量が0以外の区間は、従来どおりサンプル単位で追従する。固定区間もカットオフ用AHDSRを進め、変調を再開したときの時刻を保つ。位相変調を使う音色は既存の発振器別の処理を継続する。

## 測定結果

![固定演奏31ケースの処理時間の変化率](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/fixed-filter-coefficients-2026-12-14/timing.svg)

three-osc-keysとtriangle-pluckは20組すべてで短縮した。ステレオ1サンプル当たりの短縮量はそれぞれ11.80 ns（95%信頼区間 10.44〜13.16 ns）と3.26 ns（3.07〜3.44 ns）。どちらも1段のローパスを使う。2段のローパスを使うsaw-chordsは18組で短縮し、平均差は−2.15 nsだった。square-leadは平均で2.23%短縮したが、Holm補正後は有意差を検出しなかった。

差が検出されなかったケースの同等性は保証できない。平均が増加した4ケースでは、最も大きい増加率はphase-mod-bellの0.22%で、平均差の95%信頼区間は−0.31〜+0.61 nsだった。系列全体の測定なので、カットオフが動く音色やバイパスでの差まで係数準備の効果とは断定できない。

31ケース中14件で対応差のShapiro–Wilk検定のp値が0.05未満だった。差の1次自己相関は−0.45〜+0.47で、測定間隔を空けても独立性を保証できない。特に外れ値や相関の影響を受けやすい小さな差については、単一のCPUとコンパイラで得た結果として扱う。

時間の単位はステレオ1サンプル当たりのns。平均差は各組の変更後から変更前を引いた値の平均。変化率は平均差を変更前の平均で割った値で、負の値が短縮を示す。表の95%信頼区間はケースごとの平均差に対する補正前の区間。図ではその両端を変更前の平均で割って百分率で示した。

| ケース | 変更前 | 変更後 | 平均差 | 変化率 | 95%信頼区間 | Holm補正p値 | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 11.008 | 10.430 | -0.578 | -5.25% | [-0.654, -0.502] | 5.193e-11 | 短縮 |
| saw-bass | 33.715 | 33.036 | -0.679 | -2.01% | [-0.809, -0.549] | 3.042e-08 | 短縮 |
| triangle-pluck | 28.145 | 24.889 | -3.256 | -11.57% | [-3.440, -3.071] | 1.157e-17 | 短縮 |
| square-lead | 26.121 | 25.538 | -0.583 | -2.23% | [-0.976, -0.189] | 0.09279 | 検出せず |
| saw-chords | 107.778 | 105.625 | -2.153 | -2.00% | [-2.903, -1.403] | 0.0002034 | 短縮 |
| slow-pad | 184.986 | 183.684 | -1.301 | -0.70% | [-1.874, -0.728] | 0.002765 | 短縮 |
| three-osc-keys | 97.765 | 85.969 | -11.797 | -12.07% | [-13.155, -10.438] | 5.407e-12 | 短縮 |
| phase-mod-bell | 67.353 | 67.500 | +0.147 | +0.22% | [-0.312, +0.606] | 1 | 検出せず |
| portamento-lead | 34.450 | 34.069 | -0.381 | -1.11% | [-0.646, -0.117] | 0.0997 | 検出せず |
| soft-bass | 41.855 | 40.638 | -1.217 | -2.91% | [-2.395, -0.039] | 0.414 | 検出せず |
| hard-lead | 28.162 | 27.357 | -0.805 | -2.86% | [-0.953, -0.657] | 1.67e-08 | 短縮 |
| compressor-bass | 42.790 | 42.242 | -0.547 | -1.28% | [-0.700, -0.395] | 1.034e-05 | 短縮 |
| compressor-chords | 119.600 | 117.331 | -2.269 | -1.90% | [-3.435, -1.102] | 0.01172 | 短縮 |
| delay-lead | 29.503 | 28.882 | -0.621 | -2.10% | [-0.962, -0.279] | 0.02035 | 短縮 |
| ping-pong-keys | 71.174 | 71.156 | -0.018 | -0.03% | [-0.491, +0.454] | 1 | 検出せず |
| reverb-pad | 194.951 | 193.301 | -1.649 | -0.85% | [-2.443, -0.856] | 0.00654 | 短縮 |
| chorus-pad | 190.979 | 189.844 | -1.135 | -0.59% | [-2.221, -0.049] | 0.414 | 検出せず |
| flanger-lead | 32.608 | 32.087 | -0.521 | -1.60% | [-0.970, -0.072] | 0.2786 | 検出せず |
| phaser-keys | 121.351 | 118.395 | -2.956 | -2.44% | [-4.173, -1.738] | 0.001399 | 短縮 |
| eq-keys | 119.754 | 117.299 | -2.456 | -2.05% | [-3.246, -1.665] | 7.582e-05 | 短縮 |
| limiter-chords | 108.585 | 106.026 | -2.559 | -2.36% | [-4.282, -0.835] | 0.09279 | 検出せず |
| chain-pad | 217.045 | 215.447 | -1.598 | -0.74% | [-3.195, -0.001] | 0.414 | 検出せず |
| chain-lead | 67.088 | 66.727 | -0.361 | -0.54% | [-0.638, -0.083] | 0.176 | 検出せず |
| release-tail | 34.514 | 34.254 | -0.260 | -0.75% | [-0.476, -0.045] | 0.2461 | 検出せず |
| idle-pad | 3.372 | 3.374 | +0.002 | +0.06% | [-0.065, +0.069] | 1 | 検出せず |
| phase-mod-saw | 72.131 | 72.285 | +0.154 | +0.21% | [-0.112, +0.421] | 1 | 検出せず |
| phase-mod-square | 74.283 | 74.410 | +0.127 | +0.17% | [-0.208, +0.463] | 1 | 検出せず |
| phase-mod-triangle | 72.089 | 72.019 | -0.069 | -0.10% | [-0.558, +0.419] | 1 | 検出せず |
| phase-mod-unison | 226.512 | 226.000 | -0.513 | -0.23% | [-1.003, -0.022] | 0.414 | 検出せず |
| master-unity | 11.093 | 10.428 | -0.665 | -6.00% | [-0.750, -0.580] | 3.462e-11 | 短縮 |
| delay-tempo | 29.601 | 28.954 | -0.647 | -2.19% | [-0.878, -0.416] | 0.0002635 | 短縮 |

## 音声と状態の検証

- 標準の固定演奏31ケースで、48 kHz・256サンプル、44.1 kHz・127サンプル、96 kHz・2,048サンプルを比較した。アルペジオ、コード、パッド、3発振器の鍵盤、リリース後の残響では44.1 kHz・1サンプルでも両実装を比較した。
- 準備後の4秒間の左右出力（float64）をバイト単位で比較し、全98条件の出力波形が一致した。変更前のRMSに対する誤差RMSの比は0（上限10⁻⁴、−80 dB）。基準が無音の区間では変更後も無音であることを確認した。
- カットオフ、Q、カットオフ変調量、ピッチベンド、段数を変える5ケースも48 kHz・256サンプルで4秒間比較した。全ての左右出力がバイト単位で一致した。
- フィルタの単体確認では、無履歴のハイパス1段に負のゼロを入力すると、通常処理が正のゼロを返し、準備済みの処理では負のゼロが残る場合があった。振幅差は0で、無音のままになる。
- 1段へ切り替えた際の第2段の消去は、区間の先頭で有限の入力を通常処理することを前提にする。音源では発振器・音量の範囲内で生成した信号を使う。フィルタ単体で先頭に非有限の入力を直接与えると、通常処理が消去前に戻るため、この前提は成立しない。
- 回帰テストでは全6種類のフィルタを連続して切り替え、片側が非有限の入力を含む系列を単サンプル処理と比較した。通常の系列生成とWindows向けのカットオフ倍率共有処理もLinux上で単サンプル処理と照合し、変調の停止・再開、ノートオフ、再発音と片側だけに残る残響を確認した。
- Linux x86_64でRust 1.95.0と1.99.1のtest・release各183件、標準ベンチマークのRust 8件とPython 9件が成功した。VST 3.8.1 SDK（build 84）で100インスタンスのABI検証（float32/64）とValidator 47件が成功した。

## 条件と再現手順

- 変更前は [main の d8f39df](https://github.com/predicatejp/integral-vsti/commit/d8f39df63c8aa7ff311aef89a9ae13886118d9b6)、変更後は [e3fe042](https://github.com/predicatejp/integral-vsti/commit/e3fe042f29c6cef5833be255c476ea9eb879a0d9)。同じ[標準ベンチマーク](https://github.com/predicatejp/integral-vsti/blob/e3fe042f29c6cef5833be255c476ea9eb879a0d9/benchmarks/README.md)から、音色を固定した演奏31ケースを選んだ。
- Linux 6.1.0-41-amd64、Intel Core i9-14900Kの論理CPU 6、Rust 1.99.1、AVX2・FMA、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1。
- 48 kHz、256サンプル。準備2秒分と本測定と同じ演奏4秒分を1周以上処理し、再初期化後の準備を含めて実時間10 ms以上のウォームアップ後に4秒分を計測した。
- 2026-12-14 20:33:07〜20:36:01（日本時間、ビルドを含む）。20ブロックのそれぞれで31ケース×変更前後の62実行を無作為に並べた。seedは `2026121405`、ブロック間は5秒。全1,240実行を用い、対応のある両側t検定と31ケースに対するHolm補正を行った。有意水準は5%。

変更後の作業ツリーで計測用のPython環境を有効にして実行する。

```sh
git worktree add --detach target/perf-before d8f39df63c8aa7ff311aef89a9ae13886118d9b6
python3 scripts/bench-standard.py --before target/perf-before --after . \
  --rate 48000 --block 256 --audio-seconds 4 --cpu 6 \
  --blocks 20 --seed 2026121405 --cooldown-seconds 5 --burn-in-ms 10 \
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

[全実行の順序・時刻・測定値・検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/fixed-filter-coefficients-2026-12-14/paired.json) · [音声比較とSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/fixed-filter-coefficients-2026-12-14/samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/fixed-filter-coefficients-2026-12-14/timing.svg)

各実行の開始・終了時刻は測定開始からの相対時間（ns）。JSON内のコンパイラー出力先は作業ディレクトリを `<work>` に置換した。


## 発振器とフィルタを別々のループにした場合

[別ループの実装 3449637](https://github.com/predicatejp/integral-vsti/commit/3449637cda6c839e3830c63d2e677cb7eada1d2e) は、先に区間全体の発振器出力を生成し、後からフィルタの種類と段数ごとにまとめて処理した。2026-12-14 20:28:06〜20:31:03（日本時間）に同じmainと同じ条件で別途20組を測定した。乱数seedは `2026121405`。波形は98条件で一致したが、31ケースのうち14件で有意に処理時間が増加し、3件で短縮、14件で有意差を検出しなかった。

特にsaw-chordsは平均で20.77 ns（19.18%）、square-leadは4.43 ns（16.95%）増え、どちらも20組すべてで遅くなった。フィルタの積分器は直前のサンプルに依存する。ループの分離によって発振器の計算と並行して進めにくくなった可能性がある。そこで発振器とフィルタを同じループで処理し、設定の準備だけをループの外に出した。それぞれの検定では同じ測定ブロック内で取得したmainの測定値と比較した。

[別ループの全測定値と検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/fixed-filter-coefficients-2026-12-14/first-paired.json) · [音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/fixed-filter-coefficients-2026-12-14/first-samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/fixed-filter-coefficients-2026-12-14/first-timing.svg)
