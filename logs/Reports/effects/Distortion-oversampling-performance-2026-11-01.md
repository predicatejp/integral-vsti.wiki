# ディストーション限定オーバーサンプリングの性能（2026-11-01）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

**ディストーションだけを内部レートで処理し、間引きLPFをVoice加算後に共有する構成が有望。** 発振器・エンベロープ・SVFはホストレートで動かし、各Voiceで補間してから歪ませる。全体オーバーサンプリング、各Voiceで間引きまで完結する部分方式、間引きLPFを共有する部分方式を実測した。

48 kHz・32 Voice・Unison 7・Softのx4では、全体方式9.803 µs、Voice内完結5.891 µs、間引き共有4.726 µs／ステレオ出力サンプル。共有方式は全体方式から51.8%短縮した。

96 kHz・32 Voice・Unison 7・Soft＋連続パラメーター変更では、x4の1コア予算比が全体方式115.1%から共有方式49.7%へ下がった。

[[logs/assets/distortion-oversampling-2026-11-01/distortion-oversampling-performance.png|alt=性能比較]]

## 比較する処理経路

| scope | 処理経路 |
| --- | --- |
| whole | Synthesizer全体をR×Fsで処理 → Voice加算 → 共通の間引きLPF → Fs |
| local | 各Voiceで発振器・AHDSR・SVFをFsで処理 → 補間LPFでR×Fsへ → Gain・Clip・Mix → Voice内の間引きLPF → FsでVoice加算 |
| shared | 各Voiceで発振器・AHDSR・SVFをFsで処理 → 補間LPFでR×Fsへ → Gain・Clip・Mix → 内部サンプル位置ごとにVoice加算 → 共通の間引きLPF → Fs |

歪みは3構成ともVoiceごとに適用する。sharedは歪みの後の線形LPFを加算後へ移した構成で、Voiceを加算してから歪ませるものではない。全Voiceで同じ間引き係数を使うため、この共有が成立する。

部分方式の対象はディストーション由来の折り返し抑制。発振器・位相変調・SVFを通常レートで処理するため、全体方式とは音声の処理条件が異なる。性能表は、この作用範囲の異なる構成の費用を比較している。

## FIR・補間・遅延

[タップ削減案](Oversampling-reduced-taps-2026-11-01)の129タップ（β=4.6）と17タップハーフバンド（β=5.65）を使用。x2は129タップ、x4は129タップの2倍補間と17タップの2倍補間を直列にする。間引きは逆順。補間はゼロ挿入＋利得2のFIRと同じ出力を、2相のポリフェーズ計算で生成する。対称係数とハーフバンドのゼロ係数を利用し、履歴は初期化時に確保する。

- 全体方式は出力側だけにLPFを持つ。x2の32サンプルに純遅延2を加え、x4と同じ34ホストサンプルへ揃える。
- 部分方式は補間と間引きの両方が必要。x2は32＋32＋純遅延4、x4は32＋2＋2＋32で、いずれも68ホストサンプル。48 kHzで約1.42 ms。
- x1の比較基準は既存DSPの直接出力。
- 原音とのMixも内部レートで行うため、Dry/Wetは同じ補間・間引き経路を通る。

## 測定条件

- 対象コミット: `2af960bc260b66887159f30420e9a2c3747824a3`。実験用コピーに部分方式の経路を接続して測定。
- Core i9-14900K、Linux 6.1.0-41-amd64、CPU 0固定。Rust 1.99.1、`opt-level=3`、`panic=abort`、`codegen-units=16`、標準x86_64ターゲット。
- 構築・メモリ確保・Note Onは計測前。8192出力サンプルのウォームアップ後、追加4096サンプルと20 ms以上となる計測長の選択を行い、7バッチの中央値を取る。3巡の中央値3個の中央値を掲載。256出力サンプルごとにFTZ/DAZを設定。
- 3方式×30条件×3巡、計270測定。x1/x2/x4の順序を巡ごとに変更。全体方式とVoice内完結方式を交互に測定し、共有方式は追加の3巡として測定。クロックは固定していない。
- Osc1=Saw、Detune=25 cent、Width=100%、Phase=Zero、LP2、Cutoff=+1200 cent、Q=1、Pan中央、Master=0 dB。音量AHDSRはA/H/D/R=0、S=1、Cutoff Amount=0。MIDI 48からVoice数分をvelocity=1で持続発音。
- Soft/HardはGain=12 dB、Mix=100%。PM条件のみOsc2/3=Sine、Tune=0、Vol=-6 dB、各PM=50%。
- 連続変更は20 ms周期の三角軌跡でDetune=5〜75 cent、Q=1.45〜8.1、Gain=4.8〜24 dB、Mix=25〜100%。全体方式は全パラメーターを内部サンプルごとに更新。部分方式はDetune/Qをホストレートで更新し、Gain/Mixは同じ正規化値の軌跡を内部時刻で評価する。Gain/Mixの内部サンプル列はSynthesizerで一度作り、全Voiceへ共有する。
- 1コア予算比は `ns/出力サンプル × Fs / 10^7` (%)。DSP直接呼び出しの実測から換算した値。

## 48 kHzの処理時間

単位: µs／ステレオ出力サンプル。x1列は全体方式のRaw1、すなわち既存DSPの比較基準。

| 条件 | x1 | 全体x2 | 各Voice x2 | 共有x2 | 全体x4 | 各Voice x4 | 共有x4 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 Voice / Uni 1 / Soft | 0.072 | 0.169 | 0.136 | 0.132 | 0.310 | 0.168 | 0.165 |
| 1 Voice / Uni 7 / Soft | 0.074 | 0.172 | 0.139 | 0.134 | 0.315 | 0.169 | 0.168 |
| 8 Voice / Uni 7 / Soft | 0.591 | 1.199 | 1.184 | 0.918 | 2.380 | 1.425 | 1.148 |
| 32 Voice / Uni 7 / Soft | 2.471 | 4.936 | 4.849 | 3.813 | 9.803 | 5.891 | 4.726 |
| 32 Voice / Uni 7 / Hard | 1.752 | 3.527 | 3.442 | 2.655 | 7.031 | 3.910 | 2.862 |
| 32 Voice / Uni 7 / PM / Soft | 3.007 | 5.998 | 5.407 | 4.369 | 11.931 | 6.523 | 5.242 |
| 32 Voice / Uni 7 / 連続変更 / Soft | 3.014 | 6.038 | 5.420 | 4.376 | 12.080 | 6.501 | 5.265 |

## 全体方式から共有方式への短縮率（48 kHz）

| 条件 | x2 | x4 |
| --- | ---: | ---: |
| 1 Voice / Uni 1 / Soft | 21.9% | 46.9% |
| 1 Voice / Uni 7 / Soft | 22.0% | 46.4% |
| 8 Voice / Uni 7 / Soft | 23.5% | 51.7% |
| 32 Voice / Uni 7 / Soft | 22.7% | 51.8% |
| 32 Voice / Uni 7 / Hard | 24.7% | 59.3% |
| 32 Voice / Uni 7 / PM / Soft | 27.2% | 56.1% |
| 32 Voice / Uni 7 / 連続変更 / Soft | 27.5% | 56.4% |

## x4の1コア処理予算比

| 出力レート | 条件 | 全体 | 各Voiceで間引き | 間引き共有 |
| --- | --- | ---: | ---: | ---: |
| 48 kHz | 32 Voice / Uni 7 / Soft | 47.1% | 28.3% | 22.7% |
| 48 kHz | 32 Voice / Uni 7 / PM / Soft | 57.3% | 31.3% | 25.2% |
| 48 kHz | 32 Voice / Uni 7 / 連続変更 / Soft | 58.0% | 31.2% | 25.3% |
| 96 kHz | 32 Voice / Uni 7 / Soft | 92.0% | 55.4% | 44.4% |
| 96 kHz | 32 Voice / Uni 7 / PM / Soft | 112.2% | 61.6% | 49.3% |
| 96 kHz | 32 Voice / Uni 7 / 連続変更 / Soft | 115.1% | 61.5% | 49.7% |

3巡の中央値の最大／最小差は全条件中の最大で0.77%。小さい差には計測のばらつきが含まれる。

## 数値検証

- 補間・歪み・間引きを、明示的なゼロ挿入と直接畳み込みを使う独立計算と比較。倍率2/4、None/Soft/Hard、インパルス/DC/広帯域入力、時変Gain/Mix、ステレオを検証し、絶対誤差2×10^-13未満。部分方式の線形経路のインパルスピークは68ホストサンプル。
- 全測定条件でウォームアップ出力の有限性と非ゼロの信号エネルギーを確認。
- Voice内完結方式と間引き共有方式を、2レート×7音色×3倍率の42条件・各4096ステレオサンプルで照合。最大絶対誤差3.553e-14、RMS誤差1.611e-15。LPFの移動による差は浮動小数点の加算順序の差に収まった。

## データ

- [比較グラフ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-oversampling-2026-11-01/distortion-oversampling-performance.png)
- [270測定のCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-oversampling-2026-11-01/distortion-oversampling-performance.csv)
- [集計CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-oversampling-2026-11-01/distortion-oversampling-summary.csv)

## UI接続後の試作実装

対象: `a7aaaea9a4ba42caa080f85149e488f9af72132e`。Distortion内にOS（x1／x2／x4）を追加し、VST3パラメーター・状態保存・内部時刻のGain／Mix補間まで接続。全倍率の遅延は68ホストサンプル。再生中の切替は32サンプルのフェードアウト、136サンプルの履歴充填、32サンプルのフェードインを行う。

48 kHz、Unison 7、上記と同じSaw／フィルタ／持続ノート設定。Rust 1.99.1、`rustc --edition=2024 -C opt-level=3`、標準x86_64。2000サンプルのウォームアップ後、24000サンプルを5回計測した中央値。CPU affinity・クロックは固定していない。オートメーションありは前述の20 ms三角軌跡を使う。以前の実験とは計測条件が異なるため、以下の同一計測内で倍率を比較する。

| Voice数 | Clipper | 連続変更 | x1 (µs) | x2 (µs) | x4 (µs) |
| --- | --- | --- | ---: | ---: | ---: |
| 1 | Soft | なし | 0.116 | 0.142 | 0.171 |
| 1 | Soft | あり | 0.198 | 0.273 | 0.314 |
| 1 | Hard | なし | 0.061 | 0.111 | 0.119 |
| 1 | Hard | あり | 0.174 | 0.235 | 0.257 |
| 32 | Soft | なし | 2.770 | 4.072 | 4.863 |
| 32 | Soft | あり | 3.135 | 4.399 | 5.234 |
| 32 | Hard | なし | 2.043 | 2.990 | 3.185 |
| 32 | Hard | あり | 2.391 | 3.405 | 3.659 |

32 Voice・Softのx4は4.863 µs／ステレオ出力サンプルで、48 kHzの1コア時間予算の23.3%。連続変更時は5.234 µs、25.1%。

検証: Rust 82テスト（Rust 1.95／1.99）、SDK ABI 100インスタンス、float32／64・44.1／48／96 kHz・実時間／オフライン・1／63／257サンプル分割の出力一致、倍率の実時間切替、GUI実入力と編集通知、SDK Validator 47項目が成功。ポリフェーズ出力はゼロ挿入と直接畳み込みによる参照値と比較し、共有間引きは独立Voiceの出力加算と比較した。

## None時の補間・間引き省略

修正コミット: `5d4e93ac9fef0513c23b2a2db9ea85764272fbaa`。Noneは実処理倍率をx1とし、GUI／保存値の倍率を保持する。Soft／Hardへ戻すと選択倍率へ切り替える。全倍率の68サンプル遅延と既存の切替フェードは維持する。None中の倍率選択はフェードも発生させない。

48 kHz、Saw、Detune=25 cent、Width=100%、Phase=Zero、LP2、Cutoff=+1200 cent、Q=1、RMS=0.5。MIDI 48からVoice数分を持続発音。発音なしの行はNote Onを送らず測定した。修正前後のDSPソースを同じRust 1.99.1・`opt-level=3`で個別にコンパイルし、CPU 0固定。8192サンプルのウォームアップ後、32768サンプルを7回計測した中央値。構築・Note Onは計測外。下表はUnison 7、単位µs／ステレオ出力サンプル。

| Voice数 | 発音 | 選択倍率 | 修正前 | 修正後 | 短縮率 |
| --- | --- | --- | ---: | ---: | ---: |
| 1 | なし | x1 | 0.019 | 0.019 | 0.7% |
| 1 | なし | x2 | 0.067 | 0.019 | 71.4% |
| 1 | なし | x4 | 0.075 | 0.019 | 74.7% |
| 1 | あり | x1 | 0.064 | 0.064 | -0.3% |
| 1 | あり | x2 | 0.114 | 0.064 | 43.8% |
| 1 | あり | x4 | 0.123 | 0.064 | 47.9% |
| 32 | なし | x1 | 0.596 | 0.591 | 0.9% |
| 32 | なし | x2 | 1.461 | 0.592 | 59.5% |
| 32 | なし | x4 | 1.625 | 0.592 | 63.6% |
| 32 | あり | x1 | 2.145 | 2.111 | 1.6% |
| 32 | あり | x2 | 3.122 | 2.110 | 32.4% |
| 32 | あり | x4 | 3.257 | 2.111 | 35.2% |

None時の全選択倍率でx1と出力が完全一致し、処理時間も同等となった。None↔Soft／Hardの切替、選択倍率の保持、ノート継続、停止後の消音を回帰テストで検証した。

[修正前CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-oversampling-2026-11-01/none-before.csv)・[修正後CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-oversampling-2026-11-01/none-after.csv)にはUnison 1も収録。
