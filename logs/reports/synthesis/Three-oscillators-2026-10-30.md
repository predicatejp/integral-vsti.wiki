# 3発振器化の動作・性能検証（2026-10-30）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

- 基準main: `e53b864a0b4c69469e4aa27c2f3d9742ab609df9`
- 実装: `e425b3ebf0c161eae39c5f7ca6f5596cd20d526d`
- VoiceへOsc2/3を追加。Osc1だけUnison/Detune/Widthを持ち、Osc2/3はWaveform・Tune・Volumeを持つ。Phase/Panは共通。3発振器へ各Volumeを掛けて加算し、共通音量AHDSRとVoiceフィルタへ通す。
- 4つのVolumeは−∞と−48〜＋12 dB。Osc1/Masterは0 dB、Osc2/3は−∞で開始する。消音中も発音期間中は位相・ノイズを進める。

## 条件

Intel Core i9-14900K、Linux x86_64、rustc 1.99.1。CPU 0、powersave、クロック固定なし。`benchmarks/dsp.rs`を`-C opt-level=3 -C panic=abort -C codegen-units=16`でコンパイルした。48 kHz、`--scoped-ftz`（256サンプルごとのFTZ/DAZ保存復元）。各ケース7バッチ、1バッチ20 ms以上の中央値。

基準→実装（Osc2/3消音）→実装（3発振器発音）→実装（3発振器発音）→実装（Osc2/3消音）→基準の順に逐次実行し、各中央値2個の平均を使用した。単位はns/ステレオ1サンプル時刻。

Polyphony=32、Osc1 Unison=7・Detune=30 cent、LP2・Cutoff=4800 cent・Q=1。Osc1は通常Saw、sine/detuneはSine、noiseはNoise。3発振器発音ではOsc2/3をSine・0 dB・Tune=＋1200/−1200 centとした。idleはノート未入力、releasedはrelease完了後。

## 処理時間

| 条件 | 基準 ns | Osc2/3消音 ns | 3発振器発音 ns | 消音時の基準比 |
| --- | ---: | ---: | ---: | ---: |
| synth/p32/u7/render | 930.279 | 1958.636 | 1935.595 | +110.54% |
| synth/p32/u7/unchanged | 937.260 | 1969.033 | 1946.278 | +110.08% |
| synth/p32/u7/automation | 1038.379 | 1968.530 | 1949.168 | +89.58% |
| synth/p32/u7/idle | 341.138 | 564.009 | 550.032 | +65.33% |
| synth/p32/u7/released | 341.707 | 565.885 | 549.453 | +65.61% |
| synth/p32/u7/sine | 1535.943 | 2398.731 | 2381.943 | +56.17% |
| synth/p32/u7/noise | 1088.439 | 2038.858 | 2028.995 | +87.32% |
| synth/p32/u7/detune | 2073.454 | 2932.159 | 2921.114 | +41.41% |
| synth/p32/u7/width | 938.056 | 1967.017 | 1943.572 | +109.69% |
| synth/p32/u7/width-changing | 988.543 | 1992.230 | 1966.592 | +101.53% |
| synth/p32/u7/pan-changing | 1001.058 | 1981.257 | 1958.019 | +97.92% |

追加発振器は消音中も位相と乱数を更新するため、音量を上げた場合と処理時間はほぼ同じ。Sawのrenderは約0.93→1.96 µs/サンプルとなり、48 kHzでは単一コア時間の約4.5%→9.4%に相当する（このベンチマークのDSP区間）。

Synthesizerの固定領域は33,344→56,712 bytes（＋23,368 bytes）。Voiceは1,032→1,760 bytes。音量EnvelopeをVoiceへ移したため、Oscillator単体は432→296 bytes。

## 波形と機能

- Osc1単独を基準版と比較。44.1/48/96 kHz、周期4波形、全7フィルタ、Polyphony=1/8/32、固定設定と急速変更の504条件、各2,048サンプル・ステレオ。Unison=7、Detune=25、再ノートオン・Note Off・停止を含む。急速変更はWidth・Pan・Cutoff・Q・Cutoff Amount、周期的なUnison/Detune/Filter切替。
- 全2,064,384値の差は最大1.7764×10⁻¹³、差のRMSは1.1505×10⁻¹⁵。共通AHDSRを合成後へ移した演算順による丸め差の範囲だった。
- Rust 68テスト成功。3発振器加算を解析的な正弦波＋共通AHDSR＋LP2と比較し、Tuneの±2400 cent、44.1/48/96 kHz、消音中の位相維持、共通Phase/Panを検証。
- SDK ABI検証100インスタンス成功。float32/64でTuneランプ・共通Phase=Zeroの再トリガー・4つのVolumeの完全消音、29設定の保存復元、Sineプリセットを検証。
- Linux/XvfbのGUI検証で全29設定の操作・ホスト通知・フォーカス・閉じる／再表示が成功。Validatorは47成功・0失敗。

[測定生データ](Three-oscillators-2026-10-30-raw)
