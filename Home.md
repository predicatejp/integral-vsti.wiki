# Integral

Integralの操作・音源仕様、開発手順、技術調査をまとめています。

- [音源仕様・操作](Instrument-Reference)
- [ビルド・検証・開発](Development)

## 主要エフェクタの実装方式・性能

- [Rate即時切替案の不採用・スペクトル・性能測定](Effect-Rate-Live-Switch-2026-11-12)
- [共有オーバーサンプリング：過去の測定と機能削除](Effect-Oversampling-2026-11-12)

- [Compressorのスロット追加・性能](Compressor-Slots-2026-11-11)
- [Master内Limiter・5 ms先読みと性能](Limiter-Master-2026-11-10)
- [Compressorのインパルス・矩形パルス応答](Compressor-Impulse-2026-11-10)
- [Limiterのインパルス応答・各変数の推移](Limiter-Impulse-2026-11-10)
- [Phaserのスロット追加・性能比較](Phaser-Slots-2026-11-10)
- [Chorus／Flanger共用と性能比較](Chorus-Slots-2026-11-10)
- [Reverbのスロット追加・性能比較](Reverb-Slots-2026-11-10)
- [テンポ同期Delayの追加・性能比較](Tempo-Delay-2026-11-09)
- [3スロットのエフェクタ系列・性能比較](Effect-Slots-2026-11-09)

- [8種類の最適化比較・更新した試聴ZIP（2026-11-07）](Effects-Optimization-2026-11-07)

- [8種類の独立試作・試聴ZIP・速度比較（2026-11-06）](Effect-Prototypes-2026-11-06)

- [8種類のエフェクタ比較調査（2026-11-05）](Effects-2026-11-05)

## 速度検証

- [AVX2・FMA必須環境の最適化：200 ns・−80 dBFS目標](AVX2-FMA-2026-11-14)
- [現行41ケースのDSP最適化：300 ns・−80 dBFS目標](Optimization-12h-2026-11-14)

- [現行構成の標準性能回帰スイート：41ケース・実行検証](Standard-performance-suite-2026-11-13)

- [音源全体の不要処理調査・個別比較（2026-11-02）](DSP-processing-audit-2026-11-02)

- [ディストーションのADAA・FIR高速化（2026-11-02）](Distortion-performance-2026-11-02)

- [PR #56の対応比較による再測定と不採用（2026-11-02）](Parameter-conversions-paired-2026-11-02)

- [性能回帰スイートのburn-in短縮（2026-11-02）](Performance-duration-2026-11-02)

- [無作為化ブロックによる性能比較と統計的妥当性（2026-11-02）](Paired-performance-statistics-2026-11-02)

- [性能回帰の測定条件厳格化とPR #56の再評価（2026-11-01）](Performance-regression-strict-2026-11-01)

- [パラメーター更新時の換算再利用（2026-11-01）](Parameter-conversions-2026-11-01)

- [フィルタのクランプ後の係数再利用（2026-11-01）](Filter-clamp-reuse-2026-11-01)

- [通常運用の標準性能回帰スイート（2026-11-01）](Standard-performance-suite-2026-11-01)

- [乱数生成器の統一と速度比較（2026-10-30）](Random-generator-unification-2026-10-30)

- [ホワイトノイズの生成方式・統計・速度検証（2026-10-30）](White-noise-2026-10-30)

- [実装整理に伴うDSPの比較（2026-10-30）](Implementation-rationalization-2026-10-30)

- [定位係数共通化とテーブル参照の併用比較（2026-10-30）](Stereo-shared-panning-LUT-2026-10-30)

- [ステレオ化後の高速化調査（2026-10-30）](Stereo-optimization-investigation-2026-10-30)

- [Width・Pan追加時のDSP速度検証（2026-10-30）](Stereo-width-pan-2026-10-30)

- [数値キャスト・条件付きアセンブリ・動作範囲の調査（2026-10-29）](Numeric-casts-and-assembly-2026-10-29)

- [アセンブリレベルの処理省略調査（2026-10-29）](Assembly-audit-2026-10-29)

- [DSP追加改善の適用と再測定（2026-10-29）](DSP-followup-implementation-2026-10-29)

- [DSP追加改善の比較実験（2026-10-28）](DSP-followup-performance-2026-10-28)

- [サンプル処理の条件分岐と重複計算の削減（2026-10-27）](Sample-processing-branches-2026-10-27)

- [Oscillatorの条件分岐を計算式へ置き換える（2026-10-27）](Oscillator-formulas-2026-10-27)

- [DSPコンポーネントの速度検証（2026-10-21）](DSP-performance-2026-10-21)
- [測定結果の生データ](DSP-performance-2026-10-21-raw)
- [数値テーブル参照の比較実験（2026-10-21）](Lookup-table-experiment-2026-10-21)
- [全テーブル候補の追加・除外比較（2026-10-21）](Lookup-table-ablation-2026-10-21)

- [DSP改善の実装と速度測定](DSP-optimization-2026-10-21)

## 波形・音質の検証

- [位相変調：ADAAなし・1階・2階のノイズと実行速度（2026-11-03）](Phase-modulation-ADAA-evaluation-2026-11-03)

- [位相変調のエイリアス抑制：手法調査（2026-11-03）](Phase-modulation-antialiasing-2026-11-03)

- [基本周期波の帯域制限・スペクトル・性能比較（2026-11-02）](Bandlimited-oscillators-2026-11-02)
- [帯域ID参照表・整数キャストの速度比較](Band-ID-lookup-2026-11-02)
- [ピーク正規化の削除と処理時間](Peak-normalization-removal-2026-11-02)

- [最適化前後の波形・スペクトル・疎な変更キュー](DSP-waveform-spectrum-audit-2026-10-21)

- [明示的SIMDの比較実験](SIMD-experiment-2026-10-21)

- [3発振器化の動作・性能検証（2026-10-30）](Three-oscillators-2026-10-30)

- [FM変調の動作・性能検証（2026-10-31）](Oscillator-FM-2026-10-31)

- [FM上限200%・負の周波数の検証（2026-10-31）](FM-200-percent-2026-10-31)

- [位相変調・音量処理分離の検証（2026-10-31）](Phase-modulation-2026-10-31)

## GUIの安定性

- [Windowsタイマーリーク修正と再試験（2026-10-31）](Windows-GUI-timer-leak-2026-10-31)
- [GUI描画の再入防止と回帰試験（2026-11-01）](GUI-draw-reentry-2026-11-01)
- [ホストのOpenGLコンテキスト復元（2026-11-01）](GUI-GL-context-2026-11-01)

## ディストーション

- [全Voice合成後の共有ディストーションと性能比較（2026-11-09）](Shared-Distortion-2026-11-09)

- [ディストーションの動作・速度検証（2026-11-01）](Distortion-2026-11-01)

## オーバーサンプリング

- [全体オーバーサンプリングと出力LPFの設計案（2026-11-01）](Oversampling-design-2026-11-01)
- [全体オーバーサンプリングの性能実験（2026-11-01）](Oversampling-performance-2026-11-01)
- [オーバーサンプリングFIRのタップ数削減（2026-11-01）](Oversampling-reduced-taps-2026-11-01)
- [ディストーション限定オーバーサンプリングの性能（2026-11-01）](Distortion-oversampling-performance-2026-11-01)

- [ディストーションのエイリアス周波数特性（2026-11-01）](Distortion-alias-analysis-2026-11-01)

- [1次ADAAとオーバーサンプリングの併用・6条件比較（2026-11-01）](Distortion-ADAA-2026-11-01)

- [ADAAの原始関数テーブル化（2026-11-01）](Distortion-ADAA-LUT-2026-11-01)

- [2次ADAA：エイリアス・負荷・誤差・遅延（2026-11-01）](Distortion-ADAA2-2026-11-01)

- [Dryを保存した9通りの比較：x1/x2/x4 × ADAAなし/1次/2次（2026-11-01）](Distortion-ADAA-nine-combinations-2026-11-01)

- [ADAA各方式の計算負荷：単体とシンセ全体（2026-11-01）](Distortion-ADAA-computational-cost-2026-11-01)

- [実装合理化の調査と小規模比較（2026-11-01）](Implementation-rationalization-audit-2026-11-01)

## 実験記録の保管

- [測定資料・図・聴取用音声の保管庫（2026-11-03）](Experiment-records-2026-11-03)

- [無変調Osc1のADAA2周波数特性（2026-11-03）](Phase-modulation-ADAA2-unmodulated-response-2026-11-03)

- [位相変調の2階ADAA標準採用と検証（2026-11-03）](Phase-modulation-ADAA2-adoption-2026-11-03)

- [ディストーションのADAA2固定と性能比較（2026-11-03）](Distortion-ADAA2-only-2026-11-03)

- [位相変調ADAAのテーブル縮小と検証（2026-11-03）](Compact-PM-primitives-2026-11-03)

- [Mod表示と出力ピークメータ（2026-11-03）](Mod-peak-meter-2026-11-03)

- [Sineプリセットの現行設定確認](Sine-preset-2026-11-03)

- [実装の合理化と性能回帰](Implementation-cleanup-2026-11-03)

- [12時間の最適化検討（2026-11-04）](Optimization-12h-2026-11-04)

## 操作画面

- [金属パネルGUI・固定表示の再利用と描画性能](UI-Metal-Panel)

- [ノブの縮小とOff状態の表示（2026-11-07）](UI-Knob-Size-and-Off-State-2026-11-07)

- [Oscillatorセクションの統合とエフェクト列（2026-11-08）](UI-Oscillator-Effects-Columns-2026-11-08)

- [エフェクタの選択・非表示・交換ボタン（2026-11-11）](UI-Effect-Slots-2026-11-11)

- [Effectsパネルの統合と2段のノブ配置（2026-11-11）](UI-Shared-Effects-Panel-2026-11-11)

- [Amp・Filter Amountのベロシティ感度（2026-11-12）](Velocity-Sensitivity-2026-11-12)

- [小さい見出しへの統一とDSPリセット（2026-11-12）](UI-DSP-Reset-2026-11-12)
