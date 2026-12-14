# 位相変調のない定常区間で先頭の発振器入力を再利用する

2026-12-15 · [DSP最適化のログ](Logs-Optimization) · [開発手順](Development)

48 kHz・256サンプルで音色を固定した31ケースを測定した。サイン波単音のsine-monoで7.86%、同じ音色でMasterを0 dBにしたmaster-unityで5.32%短縮した。ほかにphase-mod-unisonで0.23%の短縮を検出したが、この音色は最適化した経路を通らない。有意な増加はなく、28ケースは有意差を検出できなかった。

## 最適化の対象

音色やノートの変更を反映する区間の先頭では、通常の手順で3発振器を準備し、1サンプルを生成する。音程が安定し、ベロシティ補正後のカットオフ変調量と、Osc2からOsc1、Osc3からOsc2へのModがすべて0の区間を対象にした。続く発音中のサンプルでも変調入力は0のままである。そこで変調深度の参照と受け渡しを省き、先頭で設定した入力を使う。発振器内でもこの区間では発音と位相変調の有無を再確認しない。最適化ビルドの発音中のループからは3発振器の発音フラグと変調入力への書き込みが消え、リリース終了後の停止処理は残った。

どちらかのModが有効な区間では引き続き、同じ時刻の生波形をOsc3、Osc2、Osc1の順に使う。音量がゼロでも発振中は位相とノイズの乱数を進め、リリース完了後は止める。

31ケース中25ケースは両方のModが0の設定である。そのうち9ケースはカットオフを変調する設定で、16ケースはカットオフ変調量も0である。後者でもポルタメント中や発音終了後の区間は対象外となる。残る6ケースは位相変調を使う。

## 測定結果

![固定演奏31ケースの処理時間の変化率](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unmodulated-oscillator-inputs-2026-12-15/timing.svg)

sine-monoは20組すべてで、master-unityは19組で処理時間が短くなった。ステレオ1サンプル当たりの平均短縮量はそれぞれ0.833 ns（95%信頼区間 0.549〜1.117 ns）、0.557 ns（0.361〜0.753 ns）だった。両方とも1発振器のサイン波でフィルタはオフ。ノコギリ波のコードや3発振器の鍵盤では有意差を検出できず、サイン波での改善率を他の音色にも当てはめることはできない。

phase-mod-unisonの差は変更対象外の経路で生じており、入力の再利用による短縮とは特定できない。平均増加率が最大だったsoft-bassは+1.02%で、平均差の95%信頼区間は−0.098〜+0.923 ns。差を検出できなかったケースの同等性は保証できない。

対応差のShapiro–Wilk検定で31ケース中19件のp値が0.05未満だった。差の1次自己相関は−0.55〜+0.40で、測定間隔を空けても独立性は保証できない。外れ値や相関の影響を考慮し、特に小さな差はこの計測環境に限った結果として扱う。

時間の単位はステレオ1サンプル当たりのns。平均差は各組の変更後から変更前を引いた値の平均。変化率は平均差を変更前の平均で割った値で、負の値が短縮を示す。表の95%信頼区間はケースごとの平均差に対する補正前の区間。図ではその両端を変更前の平均で割って百分率で示した。

| ケース | 変更前 | 変更後 | 平均差 | 変化率 | 95%信頼区間 | Holm補正p値 | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 10.607 | 9.774 | -0.833 | -7.86% | [-1.117, -0.549] | 0.0002052 | 短縮 |
| saw-bass | 32.914 | 32.959 | +0.046 | +0.14% | [-0.108, +0.199] | 1 | 検出せず |
| triangle-pluck | 24.817 | 24.717 | -0.101 | -0.41% | [-0.370, +0.169] | 1 | 検出せず |
| square-lead | 25.277 | 25.464 | +0.187 | +0.74% | [-0.494, +0.868] | 1 | 検出せず |
| saw-chords | 104.633 | 104.716 | +0.084 | +0.08% | [-0.646, +0.813] | 1 | 検出せず |
| slow-pad | 182.576 | 183.716 | +1.140 | +0.62% | [-1.007, +3.287] | 1 | 検出せず |
| three-osc-keys | 85.570 | 85.502 | -0.067 | -0.08% | [-0.967, +0.832] | 1 | 検出せず |
| phase-mod-bell | 67.276 | 66.951 | -0.326 | -0.48% | [-0.571, -0.080] | 0.337 | 検出せず |
| portamento-lead | 34.144 | 33.918 | -0.226 | -0.66% | [-0.651, +0.200] | 1 | 検出せず |
| soft-bass | 40.603 | 41.016 | +0.412 | +1.02% | [-0.098, +0.923] | 1 | 検出せず |
| hard-lead | 27.378 | 27.572 | +0.194 | +0.71% | [-0.334, +0.721] | 1 | 検出せず |
| compressor-bass | 42.138 | 42.086 | -0.052 | -0.12% | [-0.208, +0.104] | 1 | 検出せず |
| compressor-chords | 116.626 | 116.212 | -0.414 | -0.35% | [-1.877, +1.049] | 1 | 検出せず |
| delay-lead | 28.491 | 28.588 | +0.097 | +0.34% | [-0.108, +0.302] | 1 | 検出せず |
| ping-pong-keys | 70.915 | 70.733 | -0.182 | -0.26% | [-0.465, +0.100] | 1 | 検出せず |
| reverb-pad | 192.888 | 192.190 | -0.697 | -0.36% | [-1.700, +0.306] | 1 | 検出せず |
| chorus-pad | 188.785 | 188.664 | -0.121 | -0.06% | [-0.852, +0.609] | 1 | 検出せず |
| flanger-lead | 31.636 | 31.588 | -0.047 | -0.15% | [-0.448, +0.353] | 1 | 検出せず |
| phaser-keys | 118.271 | 118.814 | +0.544 | +0.46% | [-2.696, +3.784] | 1 | 検出せず |
| eq-keys | 116.300 | 116.991 | +0.690 | +0.59% | [-0.144, +1.525] | 1 | 検出せず |
| limiter-chords | 104.636 | 104.960 | +0.324 | +0.31% | [-1.456, +2.103] | 1 | 検出せず |
| chain-pad | 214.101 | 214.811 | +0.710 | +0.33% | [-1.114, +2.534] | 1 | 検出せず |
| chain-lead | 66.433 | 66.813 | +0.380 | +0.57% | [-0.053, +0.812] | 1 | 検出せず |
| release-tail | 34.138 | 34.111 | -0.027 | -0.08% | [-0.181, +0.127] | 1 | 検出せず |
| idle-pad | 3.455 | 3.470 | +0.015 | +0.45% | [-0.071, +0.102] | 1 | 検出せず |
| phase-mod-saw | 72.075 | 71.870 | -0.205 | -0.28% | [-0.507, +0.097] | 1 | 検出せず |
| phase-mod-square | 74.426 | 74.267 | -0.159 | -0.21% | [-0.702, +0.384] | 1 | 検出せず |
| phase-mod-triangle | 71.936 | 71.580 | -0.356 | -0.49% | [-0.644, -0.068] | 0.4898 | 検出せず |
| phase-mod-unison | 225.943 | 225.426 | -0.517 | -0.23% | [-0.719, -0.315] | 0.001017 | 短縮 |
| master-unity | 10.486 | 9.929 | -0.557 | -5.32% | [-0.753, -0.361] | 0.0002987 | 短縮 |
| delay-tempo | 28.773 | 28.655 | -0.117 | -0.41% | [-0.267, +0.032] | 1 | 検出せず |

## 音声と状態の検証

- 標準の固定演奏31ケースで、48 kHz・256サンプル、44.1 kHz・127サンプル、96 kHz・2,048サンプルを比較した。アルペジオ、コード、パッド、3発振器の鍵盤、リリース後の残響では44.1 kHz・1サンプルでも両実装を比較した。
- 準備後の4秒間の左右出力（float64）をバイト単位で比較し、全98条件の出力波形が一致した。変更前のRMSに対する誤差RMSの比は0（上限10⁻⁴、−80 dB）。基準が無音の区間では変更後も無音であることを確認した。
- 48 kHz・256サンプルで、位相変調、位相変調とベンドの併用、Osc2の音量、Osc2の音程、ピッチベンドを動かす5ケースもそれぞれ4秒分比較し、出力がバイト単位で一致した。
- 発音中に両方のModを有効から0へ戻し、再び有効にした。消音中のOsc2の位相とOsc3のノイズ列を引き継いだ変調音を、通常の系列生成とWindows向けのカットオフ倍率共有処理について単サンプル生成と照合した。各経路の初期状態は同じVoiceを複製して揃えた。
- Linux x86_64でRust 1.95.0と1.99.1のtest・release各183件、標準ベンチマークのRust 8件とPython 9件が成功した。VST 3.8.1 SDK（build 84）で100インスタンスのABI検証（float32/64）とValidator 47件が成功した。

## 条件と再現手順

- 変更前は [main の 8bdef07](https://github.com/predicatejp/integral-vsti/commit/8bdef07749f01b74ec864b5091ebc984a4f8d6da)、変更後は [9ea0b37](https://github.com/predicatejp/integral-vsti/commit/9ea0b3711fdd0dccc028e6b44370a9b98fddfd2a)。同じ[標準ベンチマーク](https://github.com/predicatejp/integral-vsti/blob/9ea0b3711fdd0dccc028e6b44370a9b98fddfd2a/benchmarks/README.md)から、音色を固定した演奏31ケースを選んだ。
- Linux 6.1.0-41-amd64、Intel Core i9-14900Kの論理CPU 6、Rust 1.99.1、AVX2・FMA、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1。
- 48 kHz、256サンプル。準備2秒分と本測定と同じ演奏4秒分を1周以上処理し、再初期化後の準備を含めて実時間10 ms以上のウォームアップ後に4秒分を計測した。
- 2026-12-15 00:20:24〜00:23:18（日本時間、ビルドを含む）。20ブロックのそれぞれで31ケース×変更前後の62実行を無作為に並べた。seedは `2026121501`、ブロック間は5秒。全1,240実行を用い、対応のある両側t検定と31ケースに対するHolm補正を行った。有意水準は5%。

変更後の作業ツリーで計測用のPython環境を有効にして実行する。

```sh
git worktree add --detach target/perf-before 8bdef07749f01b74ec864b5091ebc984a4f8d6da
python3 scripts/bench-standard.py --before target/perf-before --after . \
  --rate 48000 --block 256 --audio-seconds 4 --cpu 6 \
  --blocks 20 --seed 2026121501 --cooldown-seconds 5 --burn-in-ms 10 \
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

[全実行の順序・時刻・測定値・検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unmodulated-oscillator-inputs-2026-12-15/paired.json) · [音声比較とSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unmodulated-oscillator-inputs-2026-12-15/samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unmodulated-oscillator-inputs-2026-12-15/timing.svg)

各実行の開始・終了時刻は測定開始からの相対時間（ns）。JSON内のコンパイラー出力先は作業ディレクトリを `<work>` に置換した。

## Voiceだけを変更した場合

[Voiceだけで入力を再利用する実装](https://github.com/predicatejp/integral-vsti/commit/92f800d741b45f72e3fe2e3bb3f2afd1d7ad7ec3) を2026-12-15の00:10:47〜00:13:42（日本時間）に同じmainと比較した。条件は上記と同じで、20組を別に取得した。音声は98条件で一致した。処理時間は31ケース中6件で有意に増加し、残る25件で差を検出できなかった。

saw-bassで1.73%（0.57 ns）、slow-padで1.48%（2.70 ns）増加した。slow-padは20組すべてで遅かった。ほかにsoft-bass、compressor-bass、chorus-pad、chain-padで有意な増加があった。

この実装の機械語を確認すると、発音フラグの書き込みを省いたことで、発振器が発音中かどうかを確認する読み取りが残った。そこで発音中で変調のない区間を発振器側でも区別した。各実装の検定には、それぞれ同じ測定ブロック内で取得したmainの値を使った。

[Voiceのみ変更した場合の全測定値と検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unmodulated-oscillator-inputs-2026-12-15/first-paired.json) · [音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unmodulated-oscillator-inputs-2026-12-15/first-samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unmodulated-oscillator-inputs-2026-12-15/first-timing.svg)

## カットオフが動く区間にも適用した場合

[発振器側で無変調区間を区別する実装](https://github.com/predicatejp/integral-vsti/commit/fb556c99b750f0c39c9704416fa4c83a35abf326) では、カットオフが動く区間も含めて入力を再利用した。発振器の内部では、波形の種類を判定する前に位相変調の有無を確認し、変調ありの周期波だけを専用の処理に渡した。2026-12-15の00:15:49〜00:18:43（日本時間）に上記と同じ条件でmainと別途20組を比較した。

音声は98条件で一致した。sine-monoで7.73%、master-unityで7.49%短縮した一方、10ケースで有意に処理時間が増加し、19ケースで差を検出できなかった。増加したのはカットオフ変調のある7ケースと位相変調のある3ケースで、slow-padは全20組で遅くなり、平均で2.61%増加した。このためカットオフが動く経路と位相変調の経路は元の処理を維持し、入力の再利用は固定カットオフの区間に限定して検証した。

[カットオフ変調時も再利用した場合の全測定値と検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unmodulated-oscillator-inputs-2026-12-15/second-paired.json) · [音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unmodulated-oscillator-inputs-2026-12-15/second-samples.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/unmodulated-oscillator-inputs-2026-12-15/second-timing.svg)
