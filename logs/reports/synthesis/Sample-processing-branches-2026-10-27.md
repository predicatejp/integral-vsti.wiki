# サンプル処理の条件分岐と重複計算の削減（2026-10-27）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

[PR #32](https://github.com/predicatejp/integral-vsti/pull/32)。比較元は`238764f6745ee6757632a1f4b2f431ac2b708304`、変更後は`8244d3ac012abbf9faf99ff3896ade88d9b99b86`。

## 変更内容

- AHDSRの段階選択を3つの線形ランプの積へ変更する。ノートオフ位置でattack・decayの進行を止め、その値へreleaseを乗じる。0ms段階は境界で即時完了し、負のゼロも同じ扱いにする。
- Envelopeは入力設定・サンプルレート・ピークを保持する。設定変更時に検証し、設定変更やノート境界がなければ前回の状態更新で計算した現在値を再利用する。
- 数値入力の検証は独立した比較を短絡評価せず集約する。SVFは非有限値が伝播する2つの次期積分器を検証し、内部の重複した無音判定を除く。
- フィルタの段数・出力選択をインデックス計算に変更する。未使用の第2段の履歴はビットマスクで消去する。
- VST3の音声出力はバッファの有無・float32/64をループの外で選択する。パラメーター変更キューがない区間では20本の変更点カーソルの走査と設定比較を省く。
- 補間方式を変更キュー作成時に決め、各Voice共通の設定変換をVoiceループの外へ移す。

本体137行追加・109行削除、回帰テスト67行追加、計7ファイル。入力キャッシュによりOscillatorは312→376 bytes、Voiceは704→832 bytes、最大32枠を保持するSynthesizerは22,720→26,816 bytes（+4,096 bytes）となった。ライフサイクル・設定変更検出・無音時の早期終了に必要な分岐は維持する。

## 測定条件

Linux x86_64、Intel Core i9-14900K、CPU2固定。governorはpowersaveで周波数は固定しない。Rust 1.99.1 / LLVM 23.1.1。同時に複数の計測を実行せず、前→後、後→前、前→後の3ラウンドを逐次測定する。下表は各ラウンドの中央値の中央値。短縮率は`(1 - 後/前) × 100`。負数は処理時間の増加を示す。小さな差には周波数変動や測定揺れも含まれる。

### DSPコンポーネント

既存の`benchmarks/dsp.rs`の全86ケースを48,000 Hzと96,000 Hzで測定。4096回ウォームアップし、1バッチ20ms以上の反復数を選び、7バッチの最小・中央値・最大を収集する。256操作ごとにFTZ/DAZを設定・復元する。

```sh
rustc --edition=2024 -D warnings -C opt-level=3 -C panic=abort -C codegen-units=16 benchmarks/dsp.rs -o target/bench-dsp
taskset -c 2 target/bench-dsp 48000 '' --scoped-ftz
taskset -c 2 target/bench-dsp 96000 '' --scoped-ftz
```

Oscillatorは440 Hz。全4波形、1/4/7ユニゾン、detune 0/30 centを測定。シンセ全体のrender/unchanged/automationはSaw、sine/detuneはSine、フィルタはLP2。automationはQ、detuneはデチューン量を毎サンプル変更する。`sample`は1サンプル、`operation`は設定変更・ノートなど1操作の時間。

### VST3音声コールバック

両版をCargoのreleaseでビルドし、公式SDKヘッダからIAudioProcessor::processを呼ぶ。同じ検証用プログラム・同じ引数で共有ライブラリを切り替えて測定した。48,000 Hz、Saw、7ユニゾン、detune 25 cent、LP2、cutoff +1200 cent、Q初期値1、音程48から連続する1/32音。float32/64と音声バッファなし、1/256サンプル長、変更キューなし/Qの毎ブロック変更の全24ケース。

Q変更ではブロック末尾に正規化値`0.1 + (i % 100) × 0.001`の点を渡し、プラグインが前ブロック末尾から補間する。ステレオの両チャンネルは同じ出力領域を指す。1秒以上の発音と256回の呼び出しでウォームアップ後、1バッチ20ms以上の反復数で7バッチを測定。表の単位はコールバック時間をサンプル数で割ったns/sample。変更点の値更新を含め、両版を同じ呼び出し条件で比較する。

## 結果の要点

- DSPの32音×7ユニゾンの定常Sawは35.30〜35.59%、毎サンプルQ変更は19.29〜19.50%短縮。
- 2段フィルタ単体は19.23〜21.55%、LP2の連続変調は25.93〜26.53%短縮。
- VST3経由の256サンプル・変更キューなしでは、float32/64の1音が51.15〜51.27%、32音が43.11〜43.37%短縮。32音のQ変更も32.52〜32.55%短縮。
- 単独の状態を持たないAHDSR関数はattackで約0.37ns（12.33〜12.54%）、holdで約0.26ns（8.22〜8.81%）増加した。分岐を消すと使用しない段階のランプも計算するため、全段階が速くなるわけではない。音源内では入力検証と現在値の再計算削減も合わせ、全Oscillator計測が短縮した。
- VST3経由の1音・1サンプル長・Q変更は0.45〜0.94%増加。96kHzのFilter Noneは0.883→1.060ns（20.05%増）、48kHzは0.883→0.884ns。バイパスの実装は同じであり、この短い計測から増加原因までは特定できない。

## 出力と境界の検証

全4波形×7フィルタ設定×1/4/32音×44.1/48/96kHz×定常/連続変調×2048サンプル、計1,032,192サンプルを旧版と比較。初期値は7ユニゾン・detune 25 cent、位相Keep。連続変調ではdetune、cutoff、Q、音量attack、cutoff attack/sustain/amountを毎サンプル更新し、Note Off、再Note On、停止も通過する。

- 全サンプルが有限。
- 最大絶対差: `3.3639757646142243e-14`。
- 差分RMS: `1.1803920418974527e-15`。
- 比較元の最大絶対振幅: `38.35473055298252`。
- 全点で`abs(差) <= 1e-10 + 1e-10 × abs(比較対象)`を満たした。

releaseの54テスト、Clippy、フォーマット検査が成功。Envelopeの7テストはMiriでも成功。追加した回帰テストは0ms・負のゼロ・最小正の非正規化数の時間境界と、設定・レート・ピーク・ノート境界の変更時のキャッシュ更新を検証する。既存の直接式とのフィルタ比較、非有限値、状態保存、オートメーションの検証も成功した。

Linuxの公式SDKヘッダによるABI・音声検証は100インスタンス、float32/64、ノート、位相継続、波形オートメーション、状態保存、無音、ライフサイクルを含めて成功した。

## DSP: 48,000 Hz

| ケース | 単位 | 変更前 ns | 変更後 ns | 短縮率 |
|---|---|---:|---:|---:|
| `baseline` | operation | 0.475 | 0.481 | -1.26% |
| `envelope/attack` | sample | 3.007 | 3.384 | -12.54% |
| `envelope/hold` | sample | 3.111 | 3.385 | -8.81% |
| `envelope/decay` | sample | 3.382 | 3.380 | +0.06% |
| `envelope/sustain` | sample | 3.310 | 3.383 | -2.21% |
| `envelope/release` | sample | 4.480 | 3.317 | +25.96% |
| `oscillator/Sine/u1/d0` | sample | 21.575 | 15.228 | +29.42% |
| `oscillator/Sine/u4/d30` | sample | 33.200 | 25.471 | +23.28% |
| `oscillator/Sine/u7/d30` | sample | 44.524 | 37.332 | +16.15% |
| `oscillator/Sine/u7/d0` | sample | 21.580 | 15.272 | +29.23% |
| `oscillator/Triangle/u1/d0` | sample | 19.279 | 12.985 | +32.65% |
| `oscillator/Triangle/u4/d30` | sample | 22.342 | 16.724 | +25.15% |
| `oscillator/Triangle/u7/d30` | sample | 25.462 | 20.822 | +18.22% |
| `oscillator/Triangle/u7/d0` | sample | 19.268 | 13.001 | +32.53% |
| `oscillator/Square/u1/d0` | sample | 19.299 | 12.879 | +33.27% |
| `oscillator/Square/u4/d30` | sample | 22.291 | 16.337 | +26.71% |
| `oscillator/Square/u7/d30` | sample | 24.953 | 19.904 | +20.23% |
| `oscillator/Square/u7/d0` | sample | 19.294 | 12.887 | +33.21% |
| `oscillator/Sawtooth/u1/d0` | sample | 19.378 | 13.066 | +32.57% |
| `oscillator/Sawtooth/u4/d30` | sample | 22.087 | 15.996 | +27.58% |
| `oscillator/Sawtooth/u7/d30` | sample | 24.840 | 19.285 | +22.36% |
| `oscillator/Sawtooth/u7/d0` | sample | 19.391 | 13.077 | +32.56% |
| `oscillator/Sine/u7/detune-changing` | sample | 67.381 | 60.284 | +10.53% |
| `oscillator/idle/u7` | sample | 7.575 | 5.788 | +23.59% |
| `svf/one-stage` | sample | 7.076 | 7.064 | +0.17% |
| `filter/None` | sample | 0.883 | 0.884 | -0.11% |
| `filter/LowPass1` | sample | 7.128 | 7.059 | +0.97% |
| `filter/LowPass2` | sample | 9.139 | 7.382 | +19.23% |
| `filter/HighPass1` | sample | 7.145 | 7.059 | +1.20% |
| `filter/HighPass2` | sample | 8.907 | 7.164 | +19.57% |
| `filter/BandPass1` | sample | 7.161 | 7.058 | +1.44% |
| `filter/BandPass2` | sample | 9.181 | 7.206 | +21.51% |
| `filter/LowPass2/modulated` | sample | 18.775 | 13.907 | +25.93% |
| `filter/LowPass2/zero-state` | sample | 3.481 | 3.402 | +2.27% |
| `filter/LowPass2/decayed-tail` | sample | 3.481 | 3.402 | +2.27% |
| `voice/u1/None` | sample | 32.729 | 18.811 | +42.52% |
| `voice/u1/LowPass1` | sample | 37.219 | 21.857 | +41.27% |
| `voice/u1/LowPass2` | sample | 40.567 | 23.287 | +42.60% |
| `voice/u7/None` | sample | 38.331 | 25.703 | +32.94% |
| `voice/u7/LowPass1` | sample | 42.735 | 28.963 | +32.23% |
| `voice/u7/LowPass2` | sample | 46.598 | 29.532 | +36.62% |
| `synth/p1/u1/render` | sample | 41.339 | 24.539 | +40.64% |
| `synth/p1/u1/unchanged` | sample | 47.319 | 28.831 | +39.07% |
| `synth/p1/u1/automation` | sample | 181.879 | 163.800 | +9.94% |
| `synth/p1/u1/idle` | sample | 21.699 | 15.921 | +26.63% |
| `synth/p1/u1/released` | sample | 23.600 | 15.919 | +32.55% |
| `synth/p1/u1/sine` | sample | 51.611 | 36.727 | +28.84% |
| `synth/p1/u1/detune` | sample | 175.926 | 159.707 | +9.22% |
| `synth/p1/u7/render` | sample | 47.352 | 30.598 | +35.38% |
| `synth/p1/u7/unchanged` | sample | 52.922 | 34.953 | +33.95% |
| `synth/p1/u7/automation` | sample | 188.503 | 169.781 | +9.93% |
| `synth/p1/u7/idle` | sample | 21.674 | 15.944 | +26.44% |
| `synth/p1/u7/released` | sample | 23.587 | 15.904 | +32.57% |
| `synth/p1/u7/sine` | sample | 72.149 | 54.915 | +23.89% |
| `synth/p1/u7/detune` | sample | 215.097 | 198.227 | +7.84% |
| `synth/p8/u1/render` | sample | 327.158 | 188.484 | +42.39% |
| `synth/p8/u1/unchanged` | sample | 333.857 | 194.174 | +41.84% |
| `synth/p8/u1/automation` | sample | 566.009 | 461.102 | +18.53% |
| `synth/p8/u1/idle` | sample | 125.816 | 88.832 | +29.40% |
| `synth/p8/u1/released` | sample | 140.468 | 88.880 | +36.73% |
| `synth/p8/u1/sine` | sample | 368.801 | 235.937 | +36.03% |
| `synth/p8/u1/detune` | sample | 528.597 | 404.838 | +23.41% |
| `synth/p8/u7/render` | sample | 372.902 | 239.974 | +35.65% |
| `synth/p8/u7/unchanged` | sample | 380.005 | 244.598 | +35.63% |
| `synth/p8/u7/automation` | sample | 615.998 | 512.448 | +16.81% |
| `synth/p8/u7/idle` | sample | 125.822 | 88.895 | +29.35% |
| `synth/p8/u7/released` | sample | 140.449 | 88.871 | +36.72% |
| `synth/p8/u7/sine` | sample | 531.585 | 405.020 | +23.81% |
| `synth/p8/u7/detune` | sample | 845.034 | 701.994 | +16.93% |
| `synth/p32/u1/render` | sample | 1294.233 | 745.833 | +42.37% |
| `synth/p32/u1/unchanged` | sample | 1300.098 | 750.412 | +42.28% |
| `synth/p32/u1/automation` | sample | 1883.699 | 1485.104 | +21.16% |
| `synth/p32/u1/idle` | sample | 491.599 | 346.246 | +29.57% |
| `synth/p32/u1/released` | sample | 549.708 | 345.917 | +37.07% |
| `synth/p32/u1/sine` | sample | 1441.081 | 923.675 | +35.90% |
| `synth/p32/u1/detune` | sample | 1714.327 | 1248.188 | +27.19% |
| `synth/p32/u7/render` | sample | 1477.907 | 951.871 | +35.59% |
| `synth/p32/u7/unchanged` | sample | 1490.308 | 956.284 | +35.83% |
| `synth/p32/u7/automation` | sample | 2088.618 | 1685.661 | +19.29% |
| `synth/p32/u7/idle` | sample | 491.554 | 345.905 | +29.63% |
| `synth/p32/u7/released` | sample | 549.622 | 345.841 | +37.08% |
| `synth/p32/u7/sine` | sample | 2093.129 | 1600.340 | +23.54% |
| `synth/p32/u7/detune` | sample | 2986.395 | 2425.126 | +18.79% |
| `events/note-on/p32` | operation | 15.700 | 15.615 | +0.54% |
| `parameters/unchanged` | operation | 6.347 | 6.259 | +1.39% |
| `parameters/resonance-changing` | operation | 122.372 | 122.223 | +0.12% |

## DSP: 96,000 Hz

| ケース | 単位 | 変更前 ns | 変更後 ns | 短縮率 |
|---|---|---:|---:|---:|
| `baseline` | operation | 0.476 | 0.480 | -0.84% |
| `envelope/attack` | sample | 3.008 | 3.379 | -12.33% |
| `envelope/hold` | sample | 3.115 | 3.371 | -8.22% |
| `envelope/decay` | sample | 3.384 | 3.374 | +0.30% |
| `envelope/sustain` | sample | 3.320 | 3.370 | -1.51% |
| `envelope/release` | sample | 4.483 | 3.315 | +26.05% |
| `oscillator/Sine/u1/d0` | sample | 21.606 | 15.232 | +29.50% |
| `oscillator/Sine/u4/d30` | sample | 33.169 | 25.604 | +22.81% |
| `oscillator/Sine/u7/d30` | sample | 44.543 | 37.340 | +16.17% |
| `oscillator/Sine/u7/d0` | sample | 21.614 | 15.214 | +29.61% |
| `oscillator/Triangle/u1/d0` | sample | 19.308 | 13.047 | +32.43% |
| `oscillator/Triangle/u4/d30` | sample | 22.352 | 16.761 | +25.01% |
| `oscillator/Triangle/u7/d30` | sample | 25.562 | 20.949 | +18.05% |
| `oscillator/Triangle/u7/d0` | sample | 19.288 | 13.054 | +32.32% |
| `oscillator/Square/u1/d0` | sample | 19.287 | 12.949 | +32.86% |
| `oscillator/Square/u4/d30` | sample | 22.211 | 16.402 | +26.15% |
| `oscillator/Square/u7/d30` | sample | 25.001 | 19.968 | +20.13% |
| `oscillator/Square/u7/d0` | sample | 19.289 | 12.932 | +32.96% |
| `oscillator/Sawtooth/u1/d0` | sample | 19.379 | 13.070 | +32.56% |
| `oscillator/Sawtooth/u4/d30` | sample | 22.091 | 16.095 | +27.14% |
| `oscillator/Sawtooth/u7/d30` | sample | 24.893 | 19.373 | +22.17% |
| `oscillator/Sawtooth/u7/d0` | sample | 19.383 | 13.061 | +32.62% |
| `oscillator/Sine/u7/detune-changing` | sample | 67.521 | 60.221 | +10.81% |
| `oscillator/idle/u7` | sample | 7.578 | 5.792 | +23.57% |
| `svf/one-stage` | sample | 7.075 | 7.067 | +0.11% |
| `filter/None` | sample | 0.883 | 1.060 | -20.05% |
| `filter/LowPass1` | sample | 7.123 | 7.059 | +0.90% |
| `filter/LowPass2` | sample | 9.143 | 7.384 | +19.24% |
| `filter/HighPass1` | sample | 7.145 | 7.060 | +1.19% |
| `filter/HighPass2` | sample | 8.911 | 7.168 | +19.56% |
| `filter/BandPass1` | sample | 7.161 | 7.059 | +1.42% |
| `filter/BandPass2` | sample | 9.189 | 7.209 | +21.55% |
| `filter/LowPass2/modulated` | sample | 15.833 | 11.633 | +26.53% |
| `filter/LowPass2/zero-state` | sample | 3.482 | 3.402 | +2.30% |
| `filter/LowPass2/decayed-tail` | sample | 3.481 | 3.402 | +2.27% |
| `voice/u1/None` | sample | 32.697 | 18.811 | +42.47% |
| `voice/u1/LowPass1` | sample | 37.136 | 21.932 | +40.94% |
| `voice/u1/LowPass2` | sample | 40.580 | 23.329 | +42.51% |
| `voice/u7/None` | sample | 38.354 | 25.774 | +32.80% |
| `voice/u7/LowPass1` | sample | 42.795 | 29.031 | +32.16% |
| `voice/u7/LowPass2` | sample | 46.717 | 29.853 | +36.10% |
| `synth/p1/u1/render` | sample | 41.352 | 24.550 | +40.63% |
| `synth/p1/u1/unchanged` | sample | 47.379 | 28.865 | +39.08% |
| `synth/p1/u1/automation` | sample | 181.788 | 162.999 | +10.34% |
| `synth/p1/u1/idle` | sample | 21.739 | 15.939 | +26.68% |
| `synth/p1/u1/released` | sample | 23.727 | 15.943 | +32.81% |
| `synth/p1/u1/sine` | sample | 52.033 | 36.688 | +29.49% |
| `synth/p1/u1/detune` | sample | 175.657 | 159.899 | +8.97% |
| `synth/p1/u7/render` | sample | 47.380 | 30.842 | +34.91% |
| `synth/p1/u7/unchanged` | sample | 53.304 | 35.053 | +34.24% |
| `synth/p1/u7/automation` | sample | 188.412 | 169.310 | +10.14% |
| `synth/p1/u7/idle` | sample | 21.723 | 15.976 | +26.46% |
| `synth/p1/u7/released` | sample | 23.732 | 15.928 | +32.88% |
| `synth/p1/u7/sine` | sample | 72.369 | 54.973 | +24.04% |
| `synth/p1/u7/detune` | sample | 215.117 | 198.670 | +7.65% |
| `synth/p8/u1/render` | sample | 327.422 | 188.742 | +42.36% |
| `synth/p8/u1/unchanged` | sample | 334.164 | 193.939 | +41.96% |
| `synth/p8/u1/automation` | sample | 564.676 | 461.886 | +18.20% |
| `synth/p8/u1/idle` | sample | 125.853 | 88.983 | +29.30% |
| `synth/p8/u1/released` | sample | 140.497 | 88.883 | +36.74% |
| `synth/p8/u1/sine` | sample | 369.224 | 236.107 | +36.05% |
| `synth/p8/u1/detune` | sample | 528.653 | 404.898 | +23.41% |
| `synth/p8/u7/render` | sample | 375.019 | 241.961 | +35.48% |
| `synth/p8/u7/unchanged` | sample | 381.704 | 246.512 | +35.42% |
| `synth/p8/u7/automation` | sample | 615.439 | 511.585 | +16.87% |
| `synth/p8/u7/idle` | sample | 125.894 | 89.081 | +29.24% |
| `synth/p8/u7/released` | sample | 140.462 | 88.940 | +36.68% |
| `synth/p8/u7/sine` | sample | 532.233 | 405.585 | +23.80% |
| `synth/p8/u7/detune` | sample | 845.163 | 703.027 | +16.82% |
| `synth/p32/u1/render` | sample | 1294.037 | 746.409 | +42.32% |
| `synth/p32/u1/unchanged` | sample | 1301.095 | 751.633 | +42.23% |
| `synth/p32/u1/automation` | sample | 1869.720 | 1471.653 | +21.29% |
| `synth/p32/u1/idle` | sample | 491.732 | 345.950 | +29.65% |
| `synth/p32/u1/released` | sample | 549.650 | 345.841 | +37.08% |
| `synth/p32/u1/sine` | sample | 1443.388 | 922.917 | +36.06% |
| `synth/p32/u1/detune` | sample | 1715.731 | 1248.103 | +27.26% |
| `synth/p32/u7/render` | sample | 1483.988 | 960.189 | +35.30% |
| `synth/p32/u7/unchanged` | sample | 1490.827 | 964.575 | +35.30% |
| `synth/p32/u7/automation` | sample | 2076.646 | 1671.761 | +19.50% |
| `synth/p32/u7/idle` | sample | 491.788 | 346.240 | +29.60% |
| `synth/p32/u7/released` | sample | 549.766 | 345.926 | +37.08% |
| `synth/p32/u7/sine` | sample | 2094.024 | 1602.092 | +23.49% |
| `synth/p32/u7/detune` | sample | 2985.255 | 2422.732 | +18.84% |
| `events/note-on/p32` | operation | 15.663 | 15.619 | +0.28% |
| `parameters/unchanged` | operation | 6.356 | 6.307 | +0.77% |
| `parameters/resonance-changing` | operation | 122.545 | 122.321 | +0.18% |

## VST3: 48,000 Hz

| ケース | 単位 | 変更前 ns | 変更後 ns | 短縮率 |
|---|---|---:|---:|---:|
| `vst/f32/p1/n1/no-queue` | sample | 192.040 | 174.263 | +9.26% |
| `vst/f32/p1/n1/q-ramp` | sample | 332.066 | 333.682 | -0.49% |
| `vst/f32/p1/n256/no-queue` | sample | 63.995 | 31.186 | +51.27% |
| `vst/f32/p1/n256/q-ramp` | sample | 195.057 | 171.505 | +12.07% |
| `vst/f32/p32/n1/no-queue` | sample | 1809.695 | 1104.858 | +38.95% |
| `vst/f32/p32/n1/q-ramp` | sample | 2362.926 | 1660.740 | +29.72% |
| `vst/f32/p32/n256/no-queue` | sample | 1690.424 | 961.654 | +43.11% |
| `vst/f32/p32/n256/q-ramp` | sample | 2215.381 | 1494.841 | +32.52% |
| `vst/f64/p1/n1/no-queue` | sample | 190.697 | 173.182 | +9.18% |
| `vst/f64/p1/n1/q-ramp` | sample | 331.518 | 333.014 | -0.45% |
| `vst/f64/p1/n256/no-queue` | sample | 63.612 | 31.072 | +51.15% |
| `vst/f64/p1/n256/q-ramp` | sample | 194.660 | 171.215 | +12.04% |
| `vst/f64/p32/n1/no-queue` | sample | 1813.866 | 1102.493 | +39.22% |
| `vst/f64/p32/n1/q-ramp` | sample | 2360.003 | 1660.366 | +29.65% |
| `vst/f64/p32/n256/no-queue` | sample | 1692.284 | 958.340 | +43.37% |
| `vst/f64/p32/n256/q-ramp` | sample | 2211.754 | 1491.734 | +32.55% |
| `vst/no-output/p1/n1/no-queue` | sample | 188.897 | 173.068 | +8.38% |
| `vst/no-output/p1/n1/q-ramp` | sample | 328.995 | 332.091 | -0.94% |
| `vst/no-output/p1/n256/no-queue` | sample | 63.077 | 30.641 | +51.42% |
| `vst/no-output/p1/n256/q-ramp` | sample | 194.229 | 170.251 | +12.35% |
| `vst/no-output/p32/n1/no-queue` | sample | 1807.331 | 1100.686 | +39.10% |
| `vst/no-output/p32/n1/q-ramp` | sample | 2348.708 | 1655.528 | +29.51% |
| `vst/no-output/p32/n256/no-queue` | sample | 1690.908 | 958.238 | +43.33% |
| `vst/no-output/p32/n256/q-ramp` | sample | 2208.569 | 1488.491 | +32.60% |

[全ラウンドの生データ](Sample-processing-branches-2026-10-27-raw)
