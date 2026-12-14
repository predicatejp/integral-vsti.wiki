# ユニゾンの位相折り返しで整数への変換を省く

2026-12-15 · [DSP最適化のログ](Logs-Optimization) · [開発手順](Development)

48 kHz・256サンプルで通常演奏31ケースを各20組比較した。多重比較の補正後、5音ユニゾンのslow-padで1.05%、reverb-padで0.91%、3音ユニゾンのeq-keysで0.72%短縮した。有意な増加はなく、28ケースでは差を検出できなかった。

## 変更点と生成命令

Osc1のユニゾンが実際に2〜7音を生成しているとき、各位相に増分を足し、和が1以上なら1を引く。従来は比較結果を `u8` に変換してから `f64` に変換した。変更後は引く値を `1.0` と `0.0` から直接選ぶ。周期の境界、更新の順番、使わない位相を保持する範囲は同じである。Detuneが0の場合も含め、実発音数が1のときは従来の単音処理を使う。

標準ベンチマークと同じ設定でビルドし、`objdump` で `Voice` の通常系列、単サンプル、位相変調系列の機械語を確認した。AVX2で4個の位相を扱う箇所では、比較から減算までの命令が次のように変わった。

| 実装 | 比較から減算までの命令 |
| --- | --- |
| 変更前 | `vcmplepd` → `vextractf128` → `vpackssdw` → 必要に応じて `vpbroadcastd` → `vpand` → `vcvtdq2pd` → `vsubpd` |
| 変更後 | `vcmplepd` → `vandpd` → `vsubpd` |

この6〜7命令から3命令への削減は、位相更新の一部に限られる。31ケース中19ケースは複数ユニゾンと正のDetuneを設定している。うちidle-padはノートを発音せず、release-tailは測定区間の冒頭でのみ発振器が動く。

## 測定結果

![固定演奏31ケースの処理時間の変化率](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unison-phase-wrap-2026-12-15/timing.svg)

複数ユニゾンを設定した19ケースのうち、有意に短縮したのは3件。slow-padは20組中18組で短縮し、平均短縮量は1.932 ns（95%信頼区間 0.915〜2.948 ns）。reverb-padは17組、eq-keysは19組で短縮した。全20組の平均短縮量はそれぞれ1.755 ns（1.019〜2.491 ns）、0.837 ns（0.357〜1.318 ns）だった。eq-keysのHolm補正後のp値は0.04973で、有意水準の境界に近い。2音と7音の設定では有意差を検出できなかった。

位相変調を使う7音のphase-mod-unisonは変更後が19組で速かったが、第4ブロックで変更前の測定値が441.02 nsに達し、この組だけで219.39 nsの差があった。全組を残して計算した平均差は−14.26 ns（−6.03%）で、95%信頼区間は−36.87〜+8.35 nsと広い。平均値から6%の改善が再現すると判断することはできない。

Osc1の実発音数が1の12ケースでは有意差を検出できなかった。平均増加率が最大のsine-monoは+2.20%で、平均差の95%信頼区間は−0.075〜+0.507 ns。差を検出できなかったケースの同等性は保証できない。

31ケース中18件で対応差のShapiro–Wilk検定のp値が0.05未満だった。差の1次自己相関は−0.34〜+0.33で、測定間隔を空けても独立性は保証できない。外れ値を含む測定環境とコンパイラーに依存する結果として扱う。

時間の単位はステレオ1サンプル当たりのns。平均差は各組の変更後から変更前を引いた値の平均。変化率は平均差を変更前の平均で割った値で、負の値が短縮を示す。表の95%信頼区間はケースごとの平均差に対する補正前の区間。図ではその両端を変更前の平均で割って百分率で示した。

| ケース | 変更前 | 変更後 | 平均差 | 変化率 | 95%信頼区間 | Holm補正p値 | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 9.834 | 10.050 | +0.216 | +2.20% | [-0.075, +0.507] | 1 | 検出せず |
| saw-bass | 32.929 | 32.990 | +0.061 | +0.18% | [-0.109, +0.231] | 1 | 検出せず |
| triangle-pluck | 24.696 | 24.967 | +0.271 | +1.10% | [+0.066, +0.476] | 0.3318 | 検出せず |
| square-lead | 25.618 | 25.287 | -0.331 | -1.29% | [-1.042, +0.381] | 1 | 検出せず |
| saw-chords | 105.590 | 104.375 | -1.215 | -1.15% | [-1.936, -0.494] | 0.06292 | 検出せず |
| slow-pad | 183.553 | 181.621 | -1.932 | -1.05% | [-2.948, -0.915] | 0.02416 | 短縮 |
| three-osc-keys | 87.051 | 86.105 | -0.947 | -1.09% | [-3.035, +1.141] | 1 | 検出せず |
| phase-mod-bell | 67.171 | 67.235 | +0.064 | +0.10% | [-0.221, +0.349] | 1 | 検出せず |
| portamento-lead | 34.083 | 34.057 | -0.026 | -0.08% | [-0.339, +0.287] | 1 | 検出せず |
| soft-bass | 40.758 | 40.768 | +0.010 | +0.03% | [-0.209, +0.230] | 1 | 検出せず |
| hard-lead | 28.314 | 27.216 | -1.098 | -3.88% | [-2.245, +0.048] | 1 | 検出せず |
| compressor-bass | 42.177 | 42.227 | +0.050 | +0.12% | [-0.187, +0.286] | 1 | 検出せず |
| compressor-chords | 116.440 | 116.066 | -0.375 | -0.32% | [-1.067, +0.318] | 1 | 検出せず |
| delay-lead | 29.509 | 28.332 | -1.177 | -3.99% | [-2.676, +0.323] | 1 | 検出せず |
| ping-pong-keys | 70.738 | 70.952 | +0.214 | +0.30% | [-0.065, +0.492] | 1 | 検出せず |
| reverb-pad | 192.931 | 191.175 | -1.755 | -0.91% | [-2.491, -1.019] | 0.002521 | 短縮 |
| chorus-pad | 188.966 | 188.931 | -0.035 | -0.02% | [-2.523, +2.453] | 1 | 検出せず |
| flanger-lead | 31.735 | 31.949 | +0.214 | +0.67% | [-0.310, +0.739] | 1 | 検出せず |
| phaser-keys | 118.583 | 117.550 | -1.033 | -0.87% | [-2.398, +0.331] | 1 | 検出せず |
| eq-keys | 116.984 | 116.147 | -0.837 | -0.72% | [-1.318, -0.357] | 0.04973 | 短縮 |
| limiter-chords | 105.585 | 104.560 | -1.024 | -0.97% | [-2.146, +0.097] | 1 | 検出せず |
| chain-pad | 215.683 | 214.648 | -1.035 | -0.48% | [-4.246, +2.177] | 1 | 検出せず |
| chain-lead | 66.611 | 66.428 | -0.183 | -0.27% | [-0.634, +0.268] | 1 | 検出せず |
| release-tail | 34.101 | 34.612 | +0.510 | +1.50% | [-0.529, +1.550] | 1 | 検出せず |
| idle-pad | 3.408 | 3.428 | +0.020 | +0.59% | [-0.047, +0.087] | 1 | 検出せず |
| phase-mod-saw | 72.052 | 71.883 | -0.170 | -0.24% | [-0.491, +0.151] | 1 | 検出せず |
| phase-mod-square | 74.614 | 74.112 | -0.502 | -0.67% | [-1.378, +0.374] | 1 | 検出せず |
| phase-mod-triangle | 71.630 | 71.710 | +0.081 | +0.11% | [-0.146, +0.307] | 1 | 検出せず |
| phase-mod-unison | 236.629 | 222.368 | -14.261 | -6.03% | [-36.873, +8.351] | 1 | 検出せず |
| master-unity | 9.847 | 9.853 | +0.006 | +0.06% | [-0.117, +0.128] | 1 | 検出せず |
| delay-tempo | 28.697 | 28.697 | +0.001 | +0.00% | [-0.212, +0.214] | 1 | 検出せず |

## 音声と状態の検証

- 標準の固定演奏31ケースで、48 kHz・256サンプル、44.1 kHz・127サンプル、96 kHz・2,048サンプルを比較した。アルペジオ、コード、パッド、3発振器の鍵盤、リリース後の残響では44.1 kHz・1サンプルでも両実装を比較した。
- 準備後の4秒間の左右出力（float64）をバイト単位で比較し、全98条件の出力波形が一致した。変更前のRMSに対する誤差RMSの比は0（上限10⁻⁴、−80 dB）。基準が無音の区間では変更後も無音であることを確認した。
- 複数ユニゾンでWidth、Pitch Bend、位相変調を併用したPitch Bend、Cutoff、Cutoff Amountを動かす5ケースを48 kHz・256サンプルで各4秒比較し、左右出力がバイト単位で一致した。
- 7音のユニゾンを同じ周波数の単独発振器7個と照合する回帰テストで、出力に加えて更新後の各位相も比較した。中央の音は92サンプル目に位相と増分の和がちょうど1になり、0へ戻る。
- Linux x86_64でRust 1.95.0と1.99.1のtest・release各183件、標準ベンチマークのRust 8件とPython 9件が成功した。VST 3.8.1 SDK（build 84）で100インスタンスのABI検証（float32/64）とValidator 47件が成功した。

## 条件と再現手順

- 変更前は [main の b7e382d](https://github.com/predicatejp/integral-vsti/commit/b7e382defdaaa051bf448af85ecd5c1a711f69b6)、変更後は [fb34b80](https://github.com/predicatejp/integral-vsti/commit/fb34b80ed3cb86594be644fd599cf42dc47933fc)。同じ[標準ベンチマーク](https://github.com/predicatejp/integral-vsti/blob/fb34b80ed3cb86594be644fd599cf42dc47933fc/benchmarks/README.md)から、音色を固定した演奏31ケースを選んだ。
- Linux 6.1.0-41-amd64、Intel Core i9-14900Kの論理CPU 6、Rust 1.99.1、AVX2・FMA、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1。
- 48 kHz、256サンプル。準備2秒分と本測定と同じ演奏4秒分を1周以上処理し、再初期化後の準備を含めて実時間10 ms以上のウォームアップ後に4秒分を計測した。
- 2026-12-15 00:35:49〜00:38:43（日本時間、ビルドを含む）。20ブロックのそれぞれで31ケース×変更前後の62実行を無作為に並べた。seedは `2026121502`、ブロック間は5秒。全1,240実行を用い、対応のある両側t検定と31ケースに対するHolm補正を行った。有意水準は5%。

変更後の作業ツリーで計測用のPython環境を有効にして実行する。

```sh
git worktree add --detach target/perf-before b7e382defdaaa051bf448af85ecd5c1a711f69b6
python3 scripts/bench-standard.py --before target/perf-before --after . \
  --rate 48000 --block 256 --audio-seconds 4 --cpu 6 \
  --blocks 20 --seed 2026121502 --cooldown-seconds 5 --burn-in-ms 10 \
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

[全実行の順序・時刻・測定値・検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unison-phase-wrap-2026-12-15/paired.json) · [音声比較とSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unison-phase-wrap-2026-12-15/samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unison-phase-wrap-2026-12-15/timing.svg)

各実行の開始・終了時刻は測定開始からの相対時間（ns）。JSON内のコンパイラー出力先は作業ディレクトリを `<work>` に置換した。
