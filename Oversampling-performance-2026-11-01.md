# 全体オーバーサンプリングの性能実験（2026-11-01）

[設計案](Oversampling-design-2026-11-01)のx1／x2／x4を、既存Synthesizerと実験用のステレオFIRを組み合わせて測定した。対象ソースは`2af960bc260b66887159f30420e9a2c3747824a3`。

## 結果と判断

- x4の33＋257タップ構成は、513タップ1段に比べ、LPF単体の処理時間が36.8%短い。2段構成を採用する設計案を維持する。
- 48 kHz・32 Voice・Unison 7・Softでは、x1=2.472 µs、x2=4.972 µs、x4=9.850 µs／出力サンプル。全体の費用は概ね内部レートの倍率に比例する。
- 同条件のx4は1コアの処理予算の47.3%。32 Voice・PM・Softでは57.2%、連続パラメーター変更では58.0%だった。
- 96 kHz・32 Voice・Unison 7では、x4のSoft静的設定が92.4%、連続変更が115.1%。後者は今回のCPUでもリアルタイム処理予算を超える。x1を初期値とし、x4は負荷に余裕がある場合の選択肢とする。
- 少数VoiceではLPFの固定費が相対的に大きい。多声音での主要な費用は、既存DSPを内部レートで繰り返す部分にある。

![処理時間と1コア予算](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/oversampling-performance-2026-11-01/oversampling-performance.png)

## 測定条件

- CPU: Intel Core i9-14900K。P-coreの論理CPU 0に固定し、測定を逐次実行。Linux 6.1.0-41-amd64、x86_64。
- Rust 1.99.1 (`58cf8f9c3 2026-10-13`)。`rustc --edition=2024 -D warnings -C opt-level=3 -C panic=abort -C codegen-units=16`。標準x86_64ターゲット。
- governorはpowersave。クロックを固定せず、3巡で実行順をローテーション。FIRは対称係数・ハーフバンドのゼロ係数を利用。数値・履歴はf64、ステレオ。
- 測定対象はDSP直接呼び出しと出力FIR。各256出力サンプルのまとまりでFTZ/DAZを設定し、出力をblack_boxで消費する。
- 構築・メモリ確保・Note Onは計測前。8192出力サンプルのウォームアップ後、追加ウォームアップと20 ms以上の計測長を自動選択し、7バッチを測る。これを3巡行い、各巡の中央値3個の中央値を掲載。LPF単体は4096サンプルのウォームアップから開始する。
- 1巡112条件、計336測定。3巡の中央値の最大／最小の差は、全条件中の最大で5.79%。各巡の最小・中央値・最大と反復回数はCSVに保存。
- 1単位はホストへ返すステレオ1サンプル。1コア予算比率は `処理時間(ns) × ホストFs / 10^7` (%)。100%は音声の実時間とDSP計算時間が等しくなる目安。DAWのCPUメーターではなく、このDSP経路の処理時間からの換算値。

## 比較構成

| CSVのmode | 処理 | ホスト単位の遅延 |
| --- | --- | ---: |
| Raw1 | 既存SynthesizerをFsで処理 | 0 |
| Delay1 | Fsで処理＋純遅延 | 68 |
| Fir2 | 2Fsで処理＋257タップFIR＋純遅延4 | 68 |
| Direct4 | 4Fsで処理＋513タップFIR＋純遅延4 | 68 |
| Cascade4 | 4Fsで処理＋33タップハーフバンド＋257タップFIR | 68 |
| Render2 / Render4 | 2Fs／4Fsで生成した全サンプルを消費する診断用経路 | — |

本文のx1はDelay1、x4はCascade4。Render2/4は全内部サンプルを加算して最適化による生成処理の削除を防いだ比較経路。FIR付き経路との時間差にはコード生成・実行経路の差も入るため、その差をそのままLPF単体の時間とは扱わない。

FIRはKaiser β=8.6。ホストFs=1に正規化し、p=20000/44100、カットオフ=(p+0.5)/2。x2は257タップ・入力レート2、x4直接は513タップ・入力レート4。ハーフバンドは33タップ・入力レート4・カットオフ1。係数は窓付きsincを係数和1へ正規化し、f64へ格納した。履歴を二重保持して連続領域として参照し、残す出力のみ対称ペアの和と係数を積算する。

## LPF単体

入力には軽量な整数位相ランプを使い、左右を同時処理した。入力生成、履歴書き込み、モード分岐と遅延処理を含む。

| 構成 | ns／出力サンプル | 48 kHzの1コア予算比率 |
| --- | ---: | ---: |
| 入力生成のみ | 3.705 | 0.018% |
| 入力生成＋純遅延68 | 4.056 | 0.019% |
| x2・257 taps | 55.426 | 0.266% |
| x4・513 taps | 108.174 | 0.519% |
| x4・33＋257 taps | 68.338 | 0.328% |

## Synthesizer全体・48 kHz

基本設定はOsc1=Saw、Detune=25 cent、Width=100%、Phase=Zero、LP2、Cutoff=+1200 cent、Q=1、Master=0 dB、Pan=中央。音量AHDSRはA/H/D/R=0、S=1、Cutoff Amount=0。NoteはMIDI 48からVoice数分の連続音高、velocity=1。同時発音後に持続させて測った。Osc2/3は通常消音。Soft/HardはGain=12 dB、Mix=100%。

PM条件はOsc2/3=Sine、Tune=0、Vol=-6 dB、各PM=50%（0.5回転）。Noise条件はOsc1をWhite Noiseへ変更し、初期化時の乱数シードを使用した。

連続変更条件はSoftを使い、周期20 msの三角軌跡でDetune=5〜75 cent、Q=1.45〜8.1、Gain=4.8〜24 dB、Mix=25〜100%を同時に更新する。内部サンプルごとに正規化値を作り、set_parametersへ渡す費用を含む。全倍率で実時間の変化速度を揃えた。

| 条件 | x1 µs | x2 µs | x4 µs | x2 / x1 | x4 / x1 | x4の1コア比率 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 Voice / Uni 1 | 0.052 | 0.154 | 0.256 | 2.97倍 | 4.94倍 | 1.2% |
| 1 Voice / Uni 7 | 0.054 | 0.157 | 0.263 | 2.94倍 | 4.91倍 | 1.3% |
| 8 Voice / Uni 7 | 0.411 | 0.869 | 1.689 | 2.12倍 | 4.11倍 | 8.1% |
| 32 Voice / Uni 7 | 1.735 | 3.514 | 6.969 | 2.02倍 | 4.02倍 | 33.5% |
| 32 Voice / Uni 7 / Soft | 2.472 | 4.972 | 9.850 | 2.01倍 | 3.99倍 | 47.3% |
| 32 Voice / Uni 7 / Hard | 1.758 | 3.560 | 7.080 | 2.03倍 | 4.03倍 | 34.0% |
| 32 Voice / Uni 7 / PM / Soft | 3.002 | 6.023 | 11.916 | 2.01倍 | 3.97倍 | 57.2% |
| 32 Voice / Uni 7 / 連続変更 / Soft | 3.001 | 6.081 | 12.091 | 2.03倍 | 4.03倍 | 58.0% |
| 32 Voice / Uni 7 / Noise / Soft | 2.355 | 4.663 | 9.093 | 1.98倍 | 3.86倍 | 43.6% |

## x4・1段と2段の全体処理比較

| 条件（48 kHz） | 513 taps µs | 33＋257 taps µs | 2段による時間短縮 |
| --- | ---: | ---: | ---: |
| 1 Voice / Uni 1 | 0.301 | 0.256 | 14.82% |
| 8 Voice / Uni 7 | 1.732 | 1.689 | 2.53% |
| 32 Voice / Uni 7 | 7.009 | 6.969 | 0.57% |
| 32 Voice / Uni 7 / Soft | 9.903 | 9.850 | 0.53% |
| 32 Voice / Uni 7 / PM / Soft | 11.978 | 11.916 | 0.52% |
| 32 Voice / Uni 7 / 連続変更 / Soft | 12.165 | 12.091 | 0.60% |

多声音ではLPFが全体に占める割合が小さく、構成間の小さい差には計測のばらつきも含まれる。2段案の優位性はLPF単体と少数Voiceで明瞭に確認できる。

## サンプルレート別の1コア予算比率

| Fs | 条件 | x1 | x2 | x4 |
| --- | --- | ---: | ---: | ---: |
| 44.1 kHz | 1 Voice / Uni 1 | 0.23% | 0.68% | 1.13% |
| 44.1 kHz | 32 Voice / Uni 7 / Soft | 10.94% | 22.02% | 43.60% |
| 44.1 kHz | 32 Voice / Uni 7 / 連続変更 / Soft | 13.26% | 26.85% | 53.29% |
| 48 kHz | 1 Voice / Uni 1 | 0.25% | 0.74% | 1.23% |
| 48 kHz | 32 Voice / Uni 7 / Soft | 11.86% | 23.87% | 47.28% |
| 48 kHz | 32 Voice / Uni 7 / 連続変更 / Soft | 14.40% | 29.19% | 58.04% |
| 96 kHz | 1 Voice / Uni 1 | 0.50% | 1.48% | 2.46% |
| 96 kHz | 32 Voice / Uni 7 / Soft | 23.20% | 46.70% | 92.35% |
| 96 kHz | 32 Voice / Uni 7 / 連続変更 / Soft | 28.61% | 57.77% | 115.10% |

## 数値検証

- 各FIR経路と純遅延について、インパルス・DC・決定的な広帯域入力を左右2チャンネルで処理し、直接畳み込みと比較。全出力の絶対誤差は2×10^-14未満で、出力は有限。
- 全FIR構成と純遅延のインパルスのピーク位置は68ホストサンプル。
- 実際のSynthesizerを接続した全レート・全音色・全比較モードの189構成について、各4096ステレオサンプルの出力の有限性と非ゼロの信号エネルギーを確認。

## 測定データ

- [全336測定のCSV](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/oversampling-performance-2026-11-01/oversampling-performance.csv)
- [112条件の集計CSV](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/oversampling-performance-2026-11-01/oversampling-performance-summary.csv)
- [比較グラフ](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/oversampling-performance-2026-11-01/oversampling-performance.png)

## タップ数削減の追試

[タップ数削減の追試](Oversampling-reduced-taps-2026-11-01)：129／65／33タップを比較し、窓の再調整と高域・阻止減衰・処理時間のトレードオフを測定した。

## 処理範囲を限定した追試

[ディストーション限定方式の性能比較](Distortion-oversampling-performance-2026-11-01)：全体方式、Voice内で間引きまで行う部分方式、間引きLPFを共有する部分方式を比較した。
