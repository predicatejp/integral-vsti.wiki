# ADAA各方式の計算負荷

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

対象コミット: `3788554b2b64e5b091a26bf0a0fb57ccbd6ff14e`（2026-11-01）。実装済みのADAAなし／1次／2次をSoft・Hardそれぞれで測定した。Softの1次・2次は原始関数テーブル、ADAAなしは`f64::tanh()`、Hardは区分関数の直接計算を使用する。

## 測定条件

- Intel Core i9-14900K、Linux 6.1.0-41-amd64、x86_64、Rust 1.99.1。CPU 0に固定し、測定は逐次実行。
- 最適化: `opt-level=3`、`panic=abort`、`codegen-units=16`。256サンプルごとに本体のFloatModeでFTZ/DAZを有効化し、ブロック後に元へ復元。その費用も測定に含む。
- 生成結果は`black_box`へ渡す。初期化・確保・CSV書き出しは測定区間の外。
- グラフの棒は中央値、エラーバーはバッチ平均の最小〜最大。個々のサンプル処理の最悪時間を表すものではない。

## クリッパー単体

`benchmarks/dsp.rs`の`distortion/`を使用。Gain +12 dB、左は−1〜約+1の1024サンプル周期ランプ、右は符号反転。4096回のウォームアップ後、1バッチ20 ms以上になる反復数を選び、7バッチ測定する。単位はns／ステレオ1サンプル。

[[logs/assets/adaa-cost-2026-11-01/components.png|alt=ADAAクリッパー単体の計算負荷]]

| 方式 | Soft | Hard |
| --- | ---: | ---: |
| ADAAなし | 16.635 | 5.372 |
| 1次ADAA | 21.958 | 7.628 |
| 2次ADAA | 28.921 | 8.159 |

この入力では、1次に対する2次の増分はSoftで31.7%、Hardで7.0%。ADAAの費用はテーブル参照に加え、履歴更新・差商・近接入力の処理を含む。

再実行コマンド:

```sh
rustc --edition=2024 -D warnings -C opt-level=3 -C panic=abort -C codegen-units=16 benchmarks/dsp.rs -o target/bench-dsp
taskset -c 0 target/bench-dsp 48000 distortion/ --scoped-ftz
```

## シンセ全体：固定パラメーター

48 kHz、1／32 Voice、Saw、Unison 7、Detune 25 cent、Phase Zero、Width 100%、LP2、Cutoff +1200 cent、Q=1、Mix 100%、Master 0 dB。ノート48からVoice数分を同時に発音し、Osc1を0 dB、Osc2/3を消音。Gain +12／+48 dB、Clipper=None／Soft／Hard、Sample x1／x2／x4、ADAAなし／1次／2次を測定した。

各ケースで4096サンプルをウォームアップし、24,576サンプルを測定。全ケースを7周し、各周の測定順を変えて時間帯の偏りを抑えた。図はµs／ホスト1サンプル（ステレオ）。発振器・エンベロープ・フィルタ・クリップ・ADAA・補間／間引き・遅延・混合を含むDSP全体の時間。

[[logs/assets/adaa-cost-2026-11-01/synth-gain12.png|alt=Gain12dBでのシンセ全体の計算負荷]]

32 Voice・Gain +12 dBの中央値（µs）：

| Sample | ADAA | Soft | Hard |
| --- | --- | ---: | ---: |
| x1 | なし | 3.290 | 2.259 |
| x1 | 1次 | 3.005 | 2.545 |
| x1 | 2次 | 3.521 | 2.778 |
| x2 | なし | 4.691 | 3.307 |
| x2 | 1次 | 4.678 | 3.727 |
| x2 | 2次 | 5.404 | 3.957 |
| x4 | なし | 5.819 | 3.728 |
| x4 | 1次 | 6.161 | 4.231 |
| x4 | 2次 | 7.755 | 4.563 |

[[logs/assets/adaa-cost-2026-11-01/synth-gain48.png|alt=Gain48dBでのシンセ全体の計算負荷]]

クリッパー入力の範囲と近接度によって通る計算経路が変わるため、ADAAの増分は単体測定やGain設定によって異なる。たとえばGain +12 dBの32 Voiceでは、Softの1次ADAAはx1でADAAなしより軽く、x2ではほぼ同じ、x4では重くなった。

Clipper=Noneは32 Voiceの全固定設定で2.001〜2.004 µs。Sample／ADAAの選択による追加処理を省く動作と整合する。

## シンセ全体：連続パラメーター変更

固定設定と同じ音源構成で、20 ms周期の三角波を用い、Detuneを5〜75 cent、Qを1.45〜8.1、Gainを0〜12 dBまたは0〜48 dB、Mixを25〜100%へ毎ホストサンプル変更した。既知のGainの次境界も渡し、内部サンプル時刻への補間を含めて測定した。

[[logs/assets/adaa-cost-2026-11-01/automation.png|alt=連続パラメーター変更時のシンセ全体の計算負荷]]

## 計算時間から見た負荷

48 kHzでは1ホストサンプルの時間予算は約20.833 µs。例えば32 Voice・Soft・Gain +12 dB・x4の2次ADAAは7.755 µsで、DSP単体の計算時間は1コアの時間予算の約37.2%に相当する。ホストのCPUメーター値とは異なり、VST3イベント配送やGUIなどはこの数値に加算される。

## 図と測定データ

- 単体: [PNG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/components.png) / [SVG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/components.svg)
- 固定Gain +12 dB: [PNG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/synth-gain12.png) / [SVG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/synth-gain12.svg)
- 固定Gain +48 dB: [PNG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/synth-gain48.png) / [SVG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/synth-gain48.svg)
- 連続変更: [PNG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/automation.png) / [SVG](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/automation.svg)
- [単体の結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/components.csv)
- [全216条件の集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/synth-summary.csv)
- [7周・1512バッチの生データ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/adaa-cost-2026-11-01/synth-raw.csv)
