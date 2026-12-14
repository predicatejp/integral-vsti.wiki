# 帯域制限波形の4点補間にFMAを使う

2026-12-15 · [DSP最適化のログ](Logs-Optimization) · [開発手順](Development)

帯域制限波形の4点補間にFMAを使うと、固定演奏31ケースのうち15ケースでステレオ出力1サンプル当たりの平均処理時間が1.68〜5.62%短縮した。Holm補正後に有意な増加を示したケースはなく、16ケースでは有意差を検出できなかった。出力波形は位相変調の追加検証を含む106条件で許容範囲に収まり、最大の相対RMS誤差は−249.1 dBだった。

## 変更点と生成命令

三角波・矩形波・ノコギリ波の帯域別テーブルでは、隣接4点から求めた3次多項式を各サンプルで評価する。Horner法の各段で乗算と加算を一度に行うようにした。単音とユニゾンの端数には `f64::mul_add`、ユニゾンを2音ずつ読む箇所には `_mm_fmadd_pd` を使う。係数と評価順は共通で、FMAでは積と和を計算した後に1回だけ丸める。

標準ベンチマークの実行ファイルを `objdump` で調べた。以下は `generate_bandlimited_sample` 内のテーブル1回分の多項式評価に限った命令数で、セル位置の計算や帯域間のクロスフェードは別に行う。

| 読み出し | 変更前 | 変更後 |
| --- | --- | --- |
| 1音 | `vmulsd` と `vaddsd` を3組 | `vfmadd213sd` を3回 |
| 2音同時 | `vmulpd` と `vaddpd` を3組 | `vfmadd213pd` を3回 |

## 測定結果

![固定演奏31ケースの処理時間の変化率](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/wavetable-fma-2026-12-15/timing.svg)

- 3発振器を使う `three-osc-keys` で平均4.48%、5音ユニゾンの `slow-pad` で4.23%、リバーブを加えた `reverb-pad` で3.02%短縮した。これらを含む8ケースでは全20組で変更後が速かった。短縮を検出した15ケースすべてで、前半と後半の10組ずつに分けても、各組でどちらの実装を先に実行したかで分けても、平均差は負だった。
- 最大の短縮率を示した `saw-chords` は20組すべてで短縮した。ただし2組で差が−25.73 nsと−28.33 nsになり、平均差を押し下げている。対応差の中央値は−3.67 ns（変更前平均の−3.45%）で、平均差−5.98 ns（−5.62%）より小幅だった。
- 補間を使う `saw-bass` は−0.08%、`chain-lead` は+0.32%で、いずれも有意差を検出できなかった。増加率が最大の `sine-mono` はこの補間を通らず、平均差は+0.189 ns、95%信頼区間は−0.061〜+0.440 nsだった。有意差がないケースでは同等性までは判断できない。
- 対応差のShapiro–Wilk検定で31ケース中20ケースのp値が0.05を下回り、ラグ1相関は−0.48〜+0.35だった。差の正規性や独立性には不確かさがあるため、t検定と信頼区間の解釈には注意が要る。外れ値を含む全測定を集計した。

時間の単位はステレオ1サンプル当たりのns。平均差は各組の変更後から変更前を引いた値の平均。変化率は平均差を変更前の平均で割った値で、負の値が短縮を示す。表の95%信頼区間はケースごとの平均差に対する補正前の区間。図ではその両端を変更前の平均で割って百分率で示した。

| ケース | 変更前 | 変更後 | 平均差 | 変化率 | 95%信頼区間 | Holm補正p値 | 判定 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| sine-mono | 9.805 | 9.995 | +0.189 | +1.93% | [-0.061, +0.440] | 1 | 検出せず |
| saw-bass | 32.948 | 32.920 | -0.028 | -0.08% | [-0.187, +0.131] | 1 | 検出せず |
| triangle-pluck | 24.669 | 24.126 | -0.543 | -2.20% | [-0.731, -0.355] | 0.0001907 | 短縮 |
| square-lead | 25.247 | 24.566 | -0.681 | -2.70% | [-1.124, -0.237] | 0.07361 | 検出せず |
| saw-chords | 106.337 | 100.358 | -5.979 | -5.62% | [-9.382, -2.576] | 0.02719 | 短縮 |
| slow-pad | 182.777 | 175.044 | -7.733 | -4.23% | [-10.185, -5.281] | 6.146e-05 | 短縮 |
| three-osc-keys | 85.753 | 81.915 | -3.838 | -4.48% | [-4.738, -2.938] | 8.207e-07 | 短縮 |
| phase-mod-bell | 67.193 | 67.204 | +0.011 | +0.02% | [-0.281, +0.303] | 1 | 検出せず |
| portamento-lead | 34.016 | 33.236 | -0.780 | -2.29% | [-1.063, -0.497] | 0.0003204 | 短縮 |
| soft-bass | 40.772 | 40.760 | -0.012 | -0.03% | [-0.455, +0.431] | 1 | 検出せず |
| hard-lead | 27.175 | 26.634 | -0.541 | -1.99% | [-0.706, -0.376] | 3.757e-05 | 短縮 |
| compressor-bass | 42.233 | 42.016 | -0.217 | -0.51% | [-0.377, -0.058] | 0.1536 | 検出せず |
| compressor-chords | 115.379 | 112.983 | -2.396 | -2.08% | [-3.584, -1.209] | 0.008262 | 短縮 |
| delay-lead | 28.484 | 27.790 | -0.694 | -2.44% | [-0.947, -0.441] | 0.0003328 | 短縮 |
| ping-pong-keys | 73.912 | 70.889 | -3.023 | -4.09% | [-9.300, +3.253] | 1 | 検出せず |
| reverb-pad | 190.659 | 184.901 | -5.758 | -3.02% | [-6.352, -5.165] | 7.418e-13 | 短縮 |
| chorus-pad | 187.780 | 180.726 | -7.054 | -3.76% | [-8.451, -5.657] | 5.764e-08 | 短縮 |
| flanger-lead | 31.274 | 30.748 | -0.526 | -1.68% | [-0.731, -0.322] | 0.0006754 | 短縮 |
| phaser-keys | 116.990 | 114.891 | -2.100 | -1.79% | [-4.906, +0.707] | 1 | 検出せず |
| eq-keys | 115.950 | 112.536 | -3.414 | -2.94% | [-4.056, -2.771] | 2.6e-08 | 短縮 |
| limiter-chords | 103.829 | 100.289 | -3.540 | -3.41% | [-4.085, -2.994] | 8.994e-10 | 短縮 |
| chain-pad | 212.234 | 206.025 | -6.209 | -2.93% | [-7.006, -5.412] | 3.783e-11 | 短縮 |
| chain-lead | 66.257 | 66.471 | +0.214 | +0.32% | [-0.297, +0.725] | 1 | 検出せず |
| release-tail | 33.912 | 33.335 | -0.576 | -1.70% | [-0.816, -0.337] | 0.001402 | 短縮 |
| idle-pad | 3.461 | 3.451 | -0.010 | -0.27% | [-0.067, +0.048] | 1 | 検出せず |
| phase-mod-saw | 71.979 | 71.992 | +0.013 | +0.02% | [-0.238, +0.264] | 1 | 検出せず |
| phase-mod-square | 74.941 | 74.254 | -0.687 | -0.92% | [-1.621, +0.246] | 1 | 検出せず |
| phase-mod-triangle | 71.633 | 71.959 | +0.326 | +0.45% | [-0.024, +0.676] | 0.8587 | 検出せず |
| phase-mod-unison | 221.969 | 222.245 | +0.275 | +0.12% | [-0.062, +0.612] | 1 | 検出せず |
| master-unity | 9.833 | 9.918 | +0.085 | +0.86% | [-0.197, +0.367] | 1 | 検出せず |
| delay-tempo | 28.527 | 28.127 | -0.400 | -1.40% | [-0.739, -0.061] | 0.3265 | 検出せず |

## 音声と補間の検証

準備区間の後に4秒間のステレオ出力（float64）を取り出し、左右を合わせた誤差RMSを変更前の出力RMSで割った。許容値は10⁻⁴（−80 dB）。変更前が無音なら全サンプルが0のままかを判定した。

標準ケースの全103条件で許容範囲に収まった。最大の相対RMS誤差は96 kHzの `chain-lead` で3.49×10⁻¹³（−249.1 dB）。無音の3条件を含めた28条件で出力が完全に一致した。全条件の出力が有限だった。

| サンプルレート | ブロック長 | 条件 | 最大の相対RMS誤差 |
| --- | ---: | --- | ---: |
| 48 kHz | 256 | 固定演奏31件とオートメーション5件 | −254.2 dB |
| 44.1 kHz | 127 | 固定演奏31件 | −254.9 dB |
| 96 kHz | 2,048 | 固定演奏31件 | −249.1 dB |
| 44.1 kHz | 1 | triangle-pluck、saw-chords、slow-pad、three-osc-keys、release-tail | −317.8 dB |

オートメーションは `auto-pitch-bend`、`auto-cutoff-amount`、`auto-width`、`auto-drive`、`auto-mix` を使った。

### 位相変調の信号源

位相変調を受ける発振器は専用のアンチエイリアス処理を通る。今回の補間誤差が変調を通じて出力に及ぼす影響を調べるため、変調信号を作るOsc2に帯域別テーブルを使った。標準ベンチマークの一時コピーで `BELL` のアルペジオを使い、Osc1をサイン波、Osc2を+1,200 cent・音量−∞・Mod 30%、Osc3のModを0%にして、48 kHz・256サンプルで同じ4秒間を比較した。この3条件は音声検証のみで、性能測定は標準の31ケースで行った。

| Osc2 | 相対RMS誤差 |
| --- | ---: |
| 三角波 | −308.2 dB |
| 矩形波 | −265.7 dB |
| ノコギリ波 | −286.3 dB |

### 回帰テスト

- 1音ずつ読んだ結果と2音同時に読んだ結果を、3波形の全帯域とクロスフェード区間で照合した。1周期を1,024等分すると、長さが1,024の倍数のテーブルではセル境界にしか当たらない。1,020等分にすると四分周期の境界を保ちつつセル内部でも両者を比較できる。
- Linux x86_64でRust 1.95.0と1.99.1のtest・release各183件、標準ベンチマークのRust 8件とPython 9件が成功した。VST 3.8.1 SDK（build 84）で100インスタンスのABI検証（float32/64）とValidator 47件が成功した。

## 条件と再現手順

- 変更前は [main の 72572b4](https://github.com/predicatejp/integral-vsti/commit/72572b4f9749fe5f13fe23113d95b9f65d5044b9)、変更後は [558adc0](https://github.com/predicatejp/integral-vsti/commit/558adc08e13b095d28317ab09f26631653232f32)。同じ[標準ベンチマーク](https://github.com/predicatejp/integral-vsti/blob/558adc08e13b095d28317ab09f26631653232f32/benchmarks/README.md)から、音色を固定した演奏31ケースを選んだ。
- Linux 6.1.0-41-amd64、Intel Core i9-14900Kの論理CPU 6、Rust 1.99.1、AVX2・FMA、Python 3.11.2、NumPy 2.4.6、SciPy 1.17.1。
- 48 kHz、256サンプル。準備2秒分と本測定と同じ演奏4秒分を1周以上処理し、再初期化後の準備を含めて実時間10 ms以上のウォームアップ後に4秒分を計測した。
- 2026-12-15 00:56:39〜00:59:36（日本時間、ビルドを含む）。20ブロックのそれぞれで31ケース×変更前後の62実行を無作為に並べた。seedは `2026121503`、ブロック間は5秒。全1,240実行を用い、対応のある両側t検定と31ケースに対するHolm補正を行った。有意水準は5%。

変更後の作業ツリーで計測用のPython環境を有効にして実行する。

```sh
git worktree add --detach target/perf-before 72572b4f9749fe5f13fe23113d95b9f65d5044b9
python3 scripts/bench-standard.py --before target/perf-before --after . \
  --rate 48000 --block 256 --audio-seconds 4 --cpu 6 \
  --blocks 20 --seed 2026121503 --cooldown-seconds 5 --burn-in-ms 10 \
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

[全実行の順序・時刻・測定値・検定結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/wavetable-fma-2026-12-15/paired.json) · [音声比較とSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/wavetable-fma-2026-12-15/samples.json) · [位相変調の信号源の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/wavetable-fma-2026-12-15/pm.json) · [図](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/wavetable-fma-2026-12-15/timing.svg)

各実行の開始・終了時刻は測定開始からの相対時間（ns）。JSON内のコンパイラー出力先は作業ディレクトリを `<work>` に置換した。
