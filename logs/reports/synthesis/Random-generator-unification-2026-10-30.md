# 乱数生成器の統一と速度比較（2026-10-30）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

位相用のSplitMix64とNoise用のxoshiro256+を、共通のRandomコンポーネント（xoshiro256+ 1.0）へ統一した。各用途は独立した状態を持つ。シードは初期化時に標準ライブラリのRandomStateで4ワード取得し、全要素0を補正する。

- 比較元main: `5f3109d160832fa729a9e7db7ef855286407356c`
- 実装: `25dd2f41de7bd2d42cc3492b6a840d38e7075309`
- Oscillator: 408→432 bytes、Synthesizer: 32,576→33,344 bytes。

## 測定条件

Intel Core i9-14900K、Linux x86_64、rustc 1.99.1。CPU 0へ固定、powersave、クロック固定なし。`-C opt-level=3 -C panic=abort -C codegen-units=16`、48 kHz。各ケース7バッチ、1バッチ20ms以上。変更前→変更後→変更後→変更前の順に逐次測定し、各実行の中央値2個の平均を比較した。

音源全体とNoise単体は`benchmarks/dsp.rs`の既存ケース、`--scoped-ftz`で256サンプルごとにFTZ/DAZを保存・復元した。音源全体はPolyphony=1/8/32、Unison=1/7、LP2、基本波形Saw、sine/detuneケースはSine、noiseケースはNoise。

位相用ケースはSine・7ユニゾン・Detune=25 cent・Phase=Randomで、毎サンプルNote On世代を更新し、7位相生成と音声サンプル生成をまとめて計測した。このケースは通常のMXCSRで測定した。シード取得・オシレータ作成は全ケースで測定区間の前に行った。

## 結果

単位はns/ステレオ1サンプル時刻。位相用ケースは7位相の再生成を含む。

| 条件 | 変更前 | 変更後 | 時間変化 |
| --- | ---: | ---: | ---: |
| synth/p32/u7/render | 925.550 | 930.278 | +0.51% |
| synth/p32/u7/unchanged | 929.523 | 938.572 | +0.97% |
| synth/p32/u7/automation | 1031.835 | 1040.901 | +0.88% |
| synth/p32/u7/idle | 339.773 | 344.193 | +1.30% |
| synth/p32/u7/released | 340.788 | 344.723 | +1.15% |
| synth/p32/u7/sine | 1533.785 | 1536.139 | +0.15% |
| synth/p32/u7/noise | 1086.624 | 1092.546 | +0.55% |
| synth/p32/u7/detune | 2058.889 | 2073.667 | +0.72% |
| synth/p32/u7/width | 930.083 | 937.424 | +0.79% |
| synth/p32/u7/width-changing | 966.577 | 978.161 | +1.20% |
| synth/p32/u7/pan-changing | 969.346 | 986.852 | +1.81% |
| oscillator/Noise/u1/d0 | 11.889 | 11.902 | +0.11% |
| oscillator/Noise/u4/d30 | 15.550 | 15.547 | -0.02% |
| oscillator/Noise/u7/d30 | 18.726 | 18.778 | +0.28% |
| oscillator/Noise/u7/d0 | 11.897 | 11.899 | +0.02% |
| random-phase/note-on | 44.251 | 42.861 | -3.14% |

Noise単体は−0.02〜＋0.28%でほぼ同速。ランダム位相での再発音処理は約3.14%短縮した。音源全体66条件の変化率は中央値＋0.74%、範囲−0.66〜＋3.87%。固定状態が増える構成で、小さな速度増減が見られた。これらはDSP単体の測定値で、実ホストの処理時間とは区別する。

## 正しさの検証

- 66件のRustテスト、Clippy、フォーマット検証に成功。
- xoshiro256+の固定シードの出力列は作者の参照C実装と一致。同じ状態からの再現と全要素0の初期値を検証した。
- Phase変更・再ノートオンによるNoise列の保持、Noise生成による位相用乱数状態の保持、release後・停止後の乱数停止、Noiseの実効値・平均値・左右相関を検証した。
- 既存4波形を44.1/48/96 kHz × 7フィルタ × Polyphony 1/8/32 × 定常/急変の504条件で比較。Phase=Keep、各2048サンプル、左右計2,064,384個のf64値が変更前とビット単位で一致した。急変時には定位・カットオフ・Q・Amount・Unison・Detune・フィルタタイプの変更、Note Off・再発音・停止を含めた。
- Linux ABI smoke test、SDK Validatorの47テスト、Windows x86_64 MSVC向けビルドに成功。

[測定生データ](Random-generator-unification-2026-10-30-raw)
