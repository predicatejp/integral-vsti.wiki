# Width・Pan追加時のDSP速度検証（2026-10-30）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

WidthとPanのequal-power計算、および各Voiceのステレオフィルタを追加した。左右の係数を共用し、積分器履歴を独立させる。波形と位相の更新はユニゾン音ごとに1回、定位のsin/cos計算は入力変更時だけ行う。

## 条件

- 追加前: `b85779c916dc7a80143836d03aa1821046cdc3f5`
- 追加後: `03ca6f8e82f3b6e646954944496a1216cec3aac2`
- Linux x86_64、Intel Core i9-14900K、CPU 0に固定、powersave、周波数固定なし。
- rustc 1.99.1、`-C opt-level=3 -C panic=abort -C codegen-units=16`。
- `benchmarks/dsp.rs`、48 kHz、`--scoped-ftz`（256サンプルごとにFTZ/DAZを保存・復元）。
- 各ケース7バッチ、1バッチ20ms以上の中央値。追加前→追加後を2巡実行。下表はコンパイルとの重複を避けた2巡目。
- 発音ケースはノート48から順に割り当て、velocity=1、Detune=30 cent、LP2、Cutoff=4800 cent、Q=1。発音後1秒進めてから測定する。
- `render`はSaw、`sine`と`detune`はSine。Width/Pan追加後の共通ケースはWidth=0、Pan=0。
- 単位はns/サンプル時刻。追加前のモノラル計算と、追加後の左右1組の計算を比較する。VST3のキュー走査・バッファ書き込みは測定対象に含まないDSP単体測定。

## 結果

| ケース | 追加前 ns | 追加後 ns | 時間増加 |
| --- | ---: | ---: | ---: |
| synth/p1/u1/render | 22.869 | 28.466 | 24.5% |
| synth/p32/u7/render | 790.589 | 1036.740 | 31.1% |
| synth/p32/u7/sine | 1316.707 | 1619.249 | 23.0% |
| synth/p32/u7/automation | 885.863 | 1147.837 | 29.6% |
| synth/p32/u7/detune | 1806.067 | 2159.497 | 19.6% |
| synth/p32/u7/idle | 323.131 | 366.288 | 13.4% |

32音・7ユニゾンのSaw固定設定は、1巡目では789.920→996.518 ns（26.2%増）、2巡目では790.589→1036.740 ns（31.1%増）。左右フィルタと定位倍率を含むステレオ処理の追加費用として記録する。

| 新機能のケース（32音・7ユニゾン） | 時間 ns |
| --- | ---: |
| width | 1039.436 |
| width-changing | 2722.957 |
| pan-changing | 2685.397 |

`width`はWidth=100%固定、`width-changing`は1000サンプルで0〜100%、`pan-changing`はWidth=100%で1000サンプルごとにPanを−100〜＋100%へ動かす。毎サンプルの変調では、各オシレータの定位倍率を毎回計算する費用が発生する。

状態サイズはOscillator 376→520 bytes、Filter 144→288 bytes、Voice 832→1136 bytes、Synthesizer 26816→36560 bytes。音声処理中の動的確保は発生しない。

## 再実行

各コミットで次を実行し、計測バイナリを別名で保持して逐次計測する。

```sh
rustc --edition=2024 -D warnings -C opt-level=3 -C panic=abort -C codegen-units=16 benchmarks/dsp.rs -o target/bench-dsp
taskset -c 0 target/bench-dsp 48000 synth/ --scoped-ftz
```

正しさは、equal-powerの二乗和・左右端点・位相維持・Detune=0、左右独立フィルタ、VST3 float32/64のWidth/Pan補間と片側無音フラグ、v9保存復元・v8以前の移行、GUIの19ノブ操作で検証した。

[全ケースの生データ](Stereo-width-pan-2026-10-30-raw)
