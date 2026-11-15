# FM変調の動作・性能検証（2026-10-31）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

- 基準main: `877b789eee4c4a20ed409952324da60a0b4eebd6`
- 実装: `87d9247267aff3ff5781c047f13e10b67b78be58`
- Osc2 FMはOsc1、Osc3 FMはOsc2へ作用する。0〜100%、初期値0、GUIは1%刻み。
- `変調後Hz = Tune・Detune適用後Hz × (1 + FM/100 × 生波形)`。生波形は−1〜＋1、RMS補正・Vol・Pan・AHDSRの前。Noiseは音声と同じ乱数サンプルを共用する。
- 生波形とステレオ音声をサンプル出力としてまとめ、Osc3→Osc2→Osc1の順に生成する。基準周波数を保持し、変調を累積させない。

## 機能検証

Rust 72テスト、fmt/clippy、SDK ABI 100インスタンス、Linux/Xvfb GUI全31設定、Validator 47テストが成功した。Windows x86_64 MSVCバンドルを生成し、PE形式・ZIP内パス・ビルド情報を検証した。

- 周期4波形を変調源とし、44.1/48/96 kHz、FM2/FM3=0/0、0/100%、100%/0、37%/61%、100%/100%を解析的な位相積分と比較。Osc1は3ユニゾン・Detune=25 cent、Osc2/3はTune=＋1200/−1200 cent・Vol=−∞。Phase=Zeroの再トリガーとNote Offも照合した。許容誤差3×10⁻⁶以内。
- 変調用波形が振幅・Panより前の値であること、Noiseが固定シードの1回の乱数生成と一致することを検証した。
- 全5波形、44.1/48/96 kHz、Polyphony=32、Unison=7、最大ノート・Tune・Detune・FM・Volume・Q、LP2で出力の有限性と停止時の消音を確認した。
- VST3のfloat32/64でFM変更キューのランプ・保持・0サンプルフラッシュを音声と照合。Osc2/3消音・Pan右端でも生波形による変調が成立し、Phase=Zeroの再トリガー後も一致した。
- 保存形式v12（252 bytes）の全31設定を保存・破棄・再作成・復元し、Sineプリセットは両FM=0へ戻ることを検証した。

## FM無効時の波形比較

各比較504条件：44.1/48/96 kHz×周期4波形×全7フィルタ×Polyphony=1/8/32×固定/急速変更。各2,048サンプル・ステレオ、計2,064,384値。Unison=7、Detune=25 cent、再ノートオン・Note Off・停止を含む。急速変更はWidth/Pan/Cutoff/Q/Cutoff Amount、周期的にUnison/Detune/Filterも切り替える。

| 音源設定 | 最大絶対差 | 差のRMS |
| --- | ---: | ---: |
| Osc1のみ、Osc2/3消音 | 0 | 0 |
| 3発振器加算、Osc2/3は別の周期波・Tune=＋1200/−1200 cent・Vol=−6/−12 dB | 2.7356×10⁻¹³ | 1.3241×10⁻¹⁵ |

3発振器加算では生成・加算順が反転した丸め差だけが生じた。

## 性能

Intel Core i9-14900K、Linux x86_64、rustc 1.99.1、CPU 0固定、powersave、クロック固定なし。`benchmarks/dsp.rs`を`-C opt-level=3 -C panic=abort -C codegen-units=16`でコンパイルした。

48 kHz、`--scoped-ftz`（256サンプルごとのFTZ/DAZ保存復元）。各ケース7バッチ、1バッチ20 ms以上の中央値。基準→FM=0→両FM=50%→両FM=50%→FM=0→基準の順に逐次実行し、2回の中央値の平均を示す。単位はns/ステレオ1サンプル時刻。

Polyphony=32、Osc1 Unison=7・Detune=30 cent、LP2、Cutoff=4800 cent、Q=1。基本波形Saw、sine/detuneはSine、noiseはNoise。Osc2/3はSine・Tune=0・Vol=−∞。変調源は消音中も発音期間中は位相を進める。idleはノート未入力、releasedはrelease終了後。

| 条件 | 基準 ns | FM=0 ns | 両FM=50% ns | FM=0の基準比 |
| --- | ---: | ---: | ---: | ---: |
| synth/p32/u7/render | 1939.759 | 2282.587 | 2286.571 | +17.67% |
| synth/p32/u7/unchanged | 1947.615 | 2293.533 | 2295.303 | +17.76% |
| synth/p32/u7/automation | 1939.815 | 2328.843 | 2332.731 | +20.05% |
| synth/p32/u7/idle | 551.461 | 651.372 | 649.212 | +18.12% |
| synth/p32/u7/released | 551.521 | 650.418 | 649.590 | +17.93% |
| synth/p32/u7/sine | 2385.541 | 2681.809 | 2843.203 | +12.42% |
| synth/p32/u7/noise | 2021.630 | 2337.704 | 2376.953 | +15.63% |
| synth/p32/u7/detune | 2921.998 | 3614.704 | 3594.872 | +23.71% |
| synth/p32/u7/width | 1949.091 | 2293.229 | 2295.860 | +17.66% |
| synth/p32/u7/width-changing | 1967.297 | 2324.501 | 2329.810 | +18.16% |
| synth/p32/u7/pan-changing | 1950.408 | 2330.693 | 2332.891 | +19.50% |

FM=0でも生波形の受け渡しと周波数への適用処理が加わる。renderでは1.940→2.283 µs（＋17.67%）、両FM=50%で2.287 µsだった。初期実装のrenderは2.865 µsだったが、Oscillator::generate_sampleへinline指定を加え、呼び出し元で一時値を除去できる形にした。

Synthesizerの固定領域は56,712→57,240 bytes（＋528 bytes）。Voiceは1,760→1,776 bytes、Oscillatorは296 bytes。

[測定生データ](Oscillator-FM-2026-10-31-raw)
