# フィルタ第2段の履歴消去と残響処理の性能比較

2026-12-15 · [DSP最適化のログ](Logs-Optimization) · [開発手順](Development)

**通常演奏31ケースで処理時間の短縮を確認できず、両案とも採用を見送った。** 第2段の履歴マスクを条件分岐に置き換えた案では、変更前から最適化後の命令が2段時の書き戻しを省いていた。さらに残響中の反復処理から履歴消去の判定を外した案でも、残響を含む `release-tail` の平均差は−0.47%で、95%信頼区間にゼロを含んだ。両案とも103条件で音源出力が変更前と一致した。

## 残響区間の先頭で履歴消去を済ませる案

各Voiceのフィルタは、1段のときに第2段の履歴を消し、2段のときに両段の履歴を使う。残響だけが続く区間では入力がゼロで、段数も係数も変わらない。従来の `Filter::process_tail_samples` は、先頭の出力で履歴が変化した場合、区間内の残りの各サンプルでも第2段の履歴を消すかどうかを判定し、フィルタ設定を検証して係数キャッシュを照合していた。

変更後は1段時の履歴消去をゼロ代入で表し、区間の先頭でのみ実行する。先頭の処理で履歴が変化したら、既存の `prepare_fixed` で段数・応答・係数を確定し、残りのサンプルには `process_prepared_sample` を使う。2段時は第1段の出力を第2段に渡し、各段の履歴を毎サンプル更新する。先頭の処理で履歴が変化しなければ、微小な非ゼロの残響も含め、先頭の出力を残りの区間に複製する。

標準ベンチマークの最適化バイナリを `objdump -dC -Mintel --no-show-raw-insn` で調べた。`Filter::process_tail_samples` の残りのサンプルを処理するループから、第2段の履歴消去の判定と係数キャッシュの照合が外れた。`nm -nCS` で調べたこの関数のサイズは3,171バイトから2,677バイトになった。呼び出し先の `prepare_fixed` は変更前から存在する。

## 測定結果

![固定演奏31ケースの処理時間の変化率](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/timing.svg)

残響区間の変更を含む版と `main` の比較では、Holm補正後に有意な短縮や増加を検出したケースはなかった。`release-tail` は20組中11組で短縮した。変更前の平均に対する差は、変更前を先に実行した組で−0.33%、変更後を先に実行した組で−0.53%。前半10組では−1.14%、後半10組では+0.20%となり、測定期間を通じて一貫した短縮を確認できなかった。

`square-lead` と `chain-pad` は個別の95%信頼区間がゼロを含まないが、Holm補正後のp値はそれぞれ0.240、0.942だった。対応差のShapiro–Wilk検定では14ケースでp値が0.05未満となり、ラグ1相関は−0.39〜+0.46だった。`phase-mod-bell` の平均差は+4.65%で、変更前の平均に対して+90.05%の差が生じた組も含む。実行順の無作為化と休止時間だけでは独立性を保証できず、分布の偏りもあるため、差を検出できなかったケースで同等の性能とは結論できない。

時間の単位はステレオ1サンプル当たりのns。平均差は各組の変更後から変更前を引いた値の平均。変化率は平均差を変更前の平均で割った値で、負の値が短縮を示す。表の95%信頼区間はケースごとの平均差に対する補正前の区間。図ではその両端を変更前の平均で割って百分率で示した。

| ケース | 変更前 | 変更後 | 平均差 | 変化率 | 95%信頼区間 | Holm補正p値 | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 8.951 | 8.908 | -0.043 | -0.48% | [-0.137, +0.051] | 1 | 検出せず |
| saw-bass | 32.443 | 32.275 | -0.168 | -0.52% | [-0.403, +0.066] | 1 | 検出せず |
| triangle-pluck | 22.187 | 22.083 | -0.104 | -0.47% | [-0.509, +0.301] | 1 | 検出せず |
| square-lead | 24.123 | 23.871 | -0.253 | -1.05% | [-0.430, -0.075] | 0.2399 | 検出せず |
| saw-chords | 98.573 | 98.959 | +0.386 | +0.39% | [-0.641, +1.414] | 1 | 検出せず |
| slow-pad | 172.252 | 172.238 | -0.014 | -0.01% | [-1.005, +0.977] | 1 | 検出せず |
| three-osc-keys | 77.288 | 76.493 | -0.795 | -1.03% | [-1.607, +0.016] | 1 | 検出せず |
| phase-mod-bell | 67.420 | 70.553 | +3.133 | +4.65% | [-3.238, +9.504] | 1 | 検出せず |
| portamento-lead | 32.633 | 32.555 | -0.078 | -0.24% | [-0.277, +0.121] | 1 | 検出せず |
| soft-bass | 40.031 | 39.928 | -0.103 | -0.26% | [-0.290, +0.085] | 1 | 検出せず |
| hard-lead | 26.139 | 26.011 | -0.128 | -0.49% | [-0.334, +0.077] | 1 | 検出せず |
| compressor-bass | 41.496 | 41.554 | +0.058 | +0.14% | [-0.122, +0.238] | 1 | 検出せず |
| compressor-chords | 110.994 | 111.302 | +0.309 | +0.28% | [-1.801, +2.418] | 1 | 検出せず |
| delay-lead | 27.415 | 27.356 | -0.059 | -0.21% | [-0.409, +0.292] | 1 | 検出せず |
| ping-pong-keys | 71.077 | 70.988 | -0.089 | -0.12% | [-0.405, +0.228] | 1 | 検出せず |
| reverb-pad | 181.933 | 181.160 | -0.772 | -0.42% | [-1.951, +0.406] | 1 | 検出せず |
| chorus-pad | 178.874 | 177.985 | -0.889 | -0.50% | [-2.077, +0.299] | 1 | 検出せず |
| flanger-lead | 30.973 | 30.523 | -0.450 | -1.45% | [-1.115, +0.216] | 1 | 検出せず |
| phaser-keys | 111.638 | 111.920 | +0.282 | +0.25% | [-0.516, +1.081] | 1 | 検出せず |
| eq-keys | 110.626 | 110.836 | +0.209 | +0.19% | [-0.661, +1.079] | 1 | 検出せず |
| limiter-chords | 98.948 | 98.365 | -0.583 | -0.59% | [-1.237, +0.072] | 1 | 検出せず |
| chain-pad | 204.988 | 203.426 | -1.563 | -0.76% | [-2.971, -0.155] | 0.9423 | 検出せず |
| chain-lead | 65.421 | 65.288 | -0.132 | -0.20% | [-0.490, +0.225] | 1 | 検出せず |
| release-tail | 33.363 | 33.207 | -0.156 | -0.47% | [-0.404, +0.092] | 1 | 検出せず |
| idle-pad | 3.429 | 3.451 | +0.022 | +0.64% | [-0.036, +0.079] | 1 | 検出せず |
| phase-mod-saw | 72.241 | 72.094 | -0.147 | -0.20% | [-0.612, +0.319] | 1 | 検出せず |
| phase-mod-square | 74.416 | 74.081 | -0.335 | -0.45% | [-0.734, +0.064] | 1 | 検出せず |
| phase-mod-triangle | 72.107 | 71.878 | -0.229 | -0.32% | [-0.530, +0.073] | 1 | 検出せず |
| phase-mod-unison | 232.967 | 222.703 | -10.264 | -4.41% | [-32.903, +12.375] | 1 | 検出せず |
| master-unity | 8.958 | 9.020 | +0.062 | +0.69% | [-0.213, +0.337] | 1 | 検出せず |
| delay-tempo | 27.531 | 27.771 | +0.240 | +0.87% | [-0.068, +0.548] | 1 | 検出せず |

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

`silence_keeps_tails_and_clears_unused_stages` は、第1段が無音でも第2段の残響を出力すること、1段に切り替えた直後に第2段の履歴を消去すること、2段へ戻しても古い残響が出ないことを検査する。`stationary_filter_tail_preserves_nonzero_output` はFTZ下で微小な残響が一定になった場合の履歴と出力を検査する。

Linux x86_64でRust 1.95.0と1.99.1のtest・release各184件、標準ベンチマークのRust 8件とPython 9件が成功した。VST 3.8.1 SDK（build 84）で100インスタンスのABI検証（float32/64）とValidator 47件が成功した。

### フィルタ単体の残響

SVF単体では44.1、48、96、192 kHzでローパス・ハイパス・バンドパスを各1段と2段で比較した。次の5設定で計120条件。両実装ともFTZ・DAZを有効にした。入力区間には左に振幅1、32サンプル遅れて右に振幅−0.5のインパルスを入れ、右の先頭32サンプルが無音であることを確かめた。

- 固定3設定はQ 10、20・1,000・20,000 Hzのいずれかで64サンプル。各チャンネルにインパルスを1回入れた。
- スイープはQ 10、20 Hzから20,000 Hzを経て20 Hzへ、対数周波数で1秒間往復した。両端の時刻を含めてサンプルレートに1を足したフレーム数とし、インパルスの間隔は211サンプルとした。
- 急変時は256サンプルにわたり、1 Hzと100,000 Hzを交互に指定して内部の20 Hzと20,000 Hzへ制限した。Qは0.5、10、10を繰り返し、インパルスの間隔は7サンプルとした。

入力区間の後は最後の係数を保ち、無入力で2秒間、最大256サンプルずつ `process_tail_samples` で残響を生成した。左右と入力中・残響を分けた計480区間で個別に相対RMS誤差を計算した。二乗前に変更前の区間ピークで正規化し、全出力が有限であることを確認した。すべての区間で最大絶対誤差、相対RMS誤差ともに0だった。

[フィルタ単体の区間別の比較結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/svf.csv)

## 履歴のマスクだけを条件分岐に置き換えた場合

[条件分岐だけを変更した版](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/first.patch)（`ee8c52fb95e1ff4cb044572c6b807675e03c57bc`） と `2621ab4` を2026-12-15 03:13:55〜03:16:47（日本時間、ビルドを含む）に比較した。seedは `2026121509`。下記の再現手順では差分を `first.patch` に、seedを `2026121509` に置き換える。各比較では変更前も含めて新たに全ケースを測定した。

`Filter::process_sample` は、第2段に残る左右各2個の積分器の値に、1段なら全ビット0、2段なら全ビット1のマスクを掛ける。これを `if count == 1` によるゼロ代入に置き換えた。入力検証の後、無音判定の前に第2段の履歴を消去する。2段のときは両段の履歴を引き継ぐ。

通常演奏の計測と同じコンパイル条件のバイナリを `objdump -dC -Mintel --no-show-raw-insn` で確認した。変更前からコンパイラーが2段時にゼロ代入を飛ばす分岐を生成していた。たとえば `Voice::generate_sample` の該当箇所は両版とも段数の判定から `test`、`jne`、`vxorpd`、`vmovupd` の順で、2段時は `jne` が後ろの2命令を飛び越す。

命令のアドレス、RIP相対の変位、命令列の位置合わせを除くと、`Voice::generate_sample`、`Voice::generate_samples`、`Voice::generate_pipeline_samples` の逆アセンブル結果は変更前後で一致した。`Filter::process_tail_samples` ではレジスタの選択や分岐の配置に差があったが、両版とも2段時の書き戻しは既に省かれていた。

通常演奏31ケースすべてでHolm補正後の有意差を検出できなかった。`saw-bass` の平均差は−0.002 ns（−0.01%）、`slow-pad` は−0.298 ns（−0.17%）、`release-tail` は−0.058 ns（−0.17%）。いずれも前半と後半で平均差の符号が異なった。対応差のShapiro–Wilk検定では15ケースでp値が0.05未満となり、ラグ1相関は−0.32〜+0.39だった。`phase-mod-square` では個々の対応差が変更前の平均に対して−1.41〜+81.31%に広がった。すべての測定値を含めており、同等の性能を示す根拠にはならない。音声は103条件すべてで一致した。

[全実行の測定値と検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/first-paired.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/first-timing.svg) · [出力波形の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/first-samples.json)

## 条件と再現手順

- 変更前は [main の 2621ab4](https://github.com/predicatejp/integral-vsti/commit/2621ab4f163aa60c0029aea938d4fe9331d1394a)、変更後は [残響区間での変更を含む版](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/final.patch)（`a35d15c656999dd68606fce1234c6d4d2b2599a5`）。同じ[標準ベンチマーク](https://github.com/predicatejp/integral-vsti/blob/2621ab4f163aa60c0029aea938d4fe9331d1394a/benchmarks/README.md)から、音色を固定した演奏31ケースを選んだ。
- Linux 6.1.0-41-amd64、Intel Core i9-14900Kの論理CPU 6、Rust 1.99.1、AVX2・FMA、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1。
- 48 kHz、256サンプル。準備2秒分と本測定と同じ演奏4秒分を1周以上処理し、再初期化後の準備を含めて実時間10 ms以上のウォームアップ後に4秒分を計測した。
- 2026-12-15 03:17:57〜03:20:48（日本時間、ビルドを含む）。20ブロックのそれぞれで31ケース×変更前後の62実行を無作為に並べた。seedは `2026121510`、ブロック間は5秒。全1,240実行を用い、対応のある両側t検定と31ケースに対するHolm補正を行った。有意水準は5%。

両案とも比較元への差分を保存した。各差分を個別に適用し、測定時のGitツリーと一致することを確認した。次の手順は比較元のリポジトリで計測用のPython環境を有効にして実行する。

```sh
base=2621ab4f163aa60c0029aea938d4fe9331d1394a
git worktree add --detach target/perf-before "$base"
git worktree add --detach target/perf-after "$base"
curl -fsSL https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/final.patch -o target/filter.patch
git -C target/perf-after apply ../filter.patch
python3 target/perf-before/scripts/bench-standard.py --before target/perf-before --after target/perf-after \
  --rate 48000 --block 256 --audio-seconds 4 --cpu 6 \
  --blocks 20 --seed 2026121510 --cooldown-seconds 5 --burn-in-ms 10 \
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

[全実行の順序・時刻・測定値・検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/paired.json) · [音声比較とSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/svf-second-stage-2026-12-15/timing.svg)

各実行の開始・終了時刻は測定開始からの相対時間（ns）。JSON内のコンパイラー出力先は作業ディレクトリを `<work>` に置換した。
