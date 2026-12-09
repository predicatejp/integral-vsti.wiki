# 音源・波形・測定方法のログ

[調査・実験ログ](Logs) · [技術資料](Technical-Guide)

[性能測定法と標準演奏](#性能測定法と標準演奏) · [発振器と位相変調](#発振器と位相変調) · [フィルタと定位](#フィルタと定位) · [ベロシティとプリセット](#ベロシティとプリセット) · [DSP実装と処理時間](#dsp実装と処理時間)

## 性能測定法と標準演奏

現在の測定コマンドとケース定義は[性能測定のREADME](https://github.com/predicatejp/integral-vsti/blob/main/benchmarks/README.md)にあります。

- [標準性能回帰スイートの41ケースへの更新（2026-11-13）](Standard-performance-suite-2026-11-13)
- [実験記録の保管庫（2026-11-03）](Experiment-records-2026-11-03)
- [無作為化ブロックによる性能比較と統計的妥当性（2026-11-02）](Paired-performance-statistics-2026-11-02)
- [性能回帰スイートのburn-in短縮（2026-11-02）](Performance-duration-2026-11-02)
- [性能回帰の測定条件厳格化とPR #56の再評価（2026-11-01）](Performance-regression-strict-2026-11-01)
- [通常運用の標準性能回帰スイート（2026-11-01）](Standard-performance-suite-2026-11-01)

## 発振器と位相変調

- [位相変調ADAAの原始関数テーブル縮小（2026-11-03）](Compact-PM-primitives-2026-11-03)
- [位相変調の2階ADAA標準採用と検証（2026-11-03）](Phase-modulation-ADAA2-adoption-2026-11-03)
- [無変調Osc1のADAA2周波数特性（2026-11-03）](Phase-modulation-ADAA2-unmodulated-response-2026-11-03)
- [位相変調：ADAAなし・1階・2階のノイズと実行速度（2026-11-03）](Phase-modulation-ADAA-evaluation-2026-11-03)
- [位相変調ADAA：対応比較の全統計（2026-11-03）](Phase-modulation-ADAA-statistics-2026-11-03)
- [位相変調のエイリアス抑制：手法調査（2026-11-03）](Phase-modulation-antialiasing-2026-11-03)
- [帯域ID参照表・整数キャストの比較（2026-11-02）](Band-ID-lookup-2026-11-02)
- [基本周期波の帯域制限（2026-11-02）](Bandlimited-oscillators-2026-11-02)
- [ピーク正規化の削除と処理時間（2026-11-02）](Peak-normalization-removal-2026-11-02)
- [FM上限200%・負の周波数の検証（2026-10-31）](FM-200-percent-2026-10-31)
- [FM 200%の測定生データ（2026-10-31）](FM-200-percent-2026-10-31-raw)
- [FM変調の動作・性能検証（2026-10-31）](Oscillator-FM-2026-10-31)
- [FM変調の測定生データ（2026-10-31）](Oscillator-FM-2026-10-31-raw)
- [位相変調・音量処理分離の検証（2026-10-31）](Phase-modulation-2026-10-31)
- [位相変調の性能測定生データ（2026-10-31）](Phase-modulation-2026-10-31-raw)
- [乱数生成器の統一と速度比較（2026-10-30）](Random-generator-unification-2026-10-30)
- [乱数生成器統一の測定生データ（2026-10-30）](Random-generator-unification-2026-10-30-raw)
- [3発振器化の動作・性能検証（2026-10-30）](Three-oscillators-2026-10-30)
- [3発振器化の測定生データ（2026-10-30）](Three-oscillators-2026-10-30-raw)
- [ホワイトノイズの生成方式・統計・速度検証（2026-10-30）](White-noise-2026-10-30)
- [ホワイトノイズ検証の測定生データ（2026-10-30）](White-noise-2026-10-30-raw)
- [Oscillatorの条件分岐を計算式へ置き換える（2026-10-27）](Oscillator-formulas-2026-10-27)
- [Oscillator計算式化の速度測定・生データ（2026-10-27）](Oscillator-formulas-2026-10-27-raw)
- [最適化前後の波形・スペクトル・パラメータ急変の検証（2026-10-21）](DSP-waveform-spectrum-audit-2026-10-21)

## フィルタと定位

Voiceのフィルタ、ステレオ定位、音源全体のオーバーサンプリングと出力フィルタを対象にした記録です。

- [フィルタのクランプ後の係数再利用（2026-11-01）](Filter-clamp-reuse-2026-11-01)
- [全体オーバーサンプリングと出力LPFの設計案（2026-11-01）](Oversampling-design-2026-11-01)
- [全体オーバーサンプリングの性能実験（2026-11-01）](Oversampling-performance-2026-11-01)
- [オーバーサンプリングFIRのタップ数削減（2026-11-01）](Oversampling-reduced-taps-2026-11-01)
- [ステレオ化後の高速化調査（2026-10-30）](Stereo-optimization-investigation-2026-10-30)
- [ステレオ高速化調査の生データ（2026-10-30）](Stereo-optimization-investigation-2026-10-30-raw)
- [定位係数共通化とテーブル参照の併用比較（2026-10-30）](Stereo-shared-panning-LUT-2026-10-30)
- [共通化＋テーブル参照比較の生データ（2026-10-30）](Stereo-shared-panning-LUT-2026-10-30-raw)
- [Width・Pan追加時のDSP速度検証（2026-10-30）](Stereo-width-pan-2026-10-30)
- [Width・Pan速度検証の生データ（2026-10-30）](Stereo-width-pan-2026-10-30-raw)

## ベロシティとプリセット

- [AmpとFilter Amountのベロシティ感度（2026-11-12）](Velocity-Sensitivity-2026-11-12)
- [Sineプリセットの現行設定確認（2026-11-03）](Sine-preset-2026-11-03)

## DSP実装と処理時間

- [実装の合理化（2026-11-03）](Implementation-cleanup-2026-11-03)
- [音源全体の不要処理調査（2026-11-02）](DSP-processing-audit-2026-11-02)
- [PR #56の無作為化ブロックによる再測定（2026-11-02）](Parameter-conversions-paired-2026-11-02)
- [実装合理化の調査（2026-11-01）](Implementation-rationalization-audit-2026-11-01)
- [パラメーター更新時の換算再利用（2026-11-01）](Parameter-conversions-2026-11-01)
- [実装整理に伴うDSPの比較（2026-10-30）](Implementation-rationalization-2026-10-30)
- [実装整理の測定生データ（2026-10-30）](Implementation-rationalization-2026-10-30-raw)
- [アセンブリレベルの処理省略調査（2026-10-29）](Assembly-audit-2026-10-29)
- [関数別の静的命令一覧（2026-10-29）](Assembly-audit-2026-10-29-functions)
- [アセンブリ調査・測定生データ（2026-10-29）](Assembly-audit-2026-10-29-raw)
- [DSP追加改善の適用と再測定（2026-10-29）](DSP-followup-implementation-2026-10-29)
- [DSP追加改善の適用: 生データ（2026-10-29）](DSP-followup-implementation-2026-10-29-raw)
- [数値型キャスト・条件付きアセンブリ・動作範囲の調査（2026-10-29）](Numeric-casts-and-assembly-2026-10-29)
- [数値変換の出現箇所（2026-10-29）](Numeric-casts-and-assembly-2026-10-29-locations)
- [数値キャスト・アセンブリ比較の生データ（2026-10-29）](Numeric-casts-and-assembly-2026-10-29-raw)
- [DSP追加改善の比較実験（2026-10-28）](DSP-followup-performance-2026-10-28)
- [DSP追加改善: 全測定結果（2026-10-28）](DSP-followup-performance-2026-10-28-raw)
- [サンプル処理の条件分岐と重複計算の削減（2026-10-27）](Sample-processing-branches-2026-10-27)
- [サンプル処理の速度測定: 生データ（2026-10-27）](Sample-processing-branches-2026-10-27-raw)
- [DSP改善の実装と速度測定（2026-10-21）](DSP-optimization-2026-10-21)
- [DSP改善: 生データ（2026-10-21）](DSP-optimization-2026-10-21-raw)
- [DSP速度検証 — 2026-10-21](DSP-performance-2026-10-21)
- [DSP速度検証 — 生データ（2026-10-21）](DSP-performance-2026-10-21-raw)
- [数値テーブル候補の追加・除外比較 — 2026-10-21](Lookup-table-ablation-2026-10-21)
- [テーブル追加・除外比較の生データ（2026-10-21）](Lookup-table-ablation-2026-10-21-raw)
- [数値テーブル参照の比較実験 — 2026-10-21](Lookup-table-experiment-2026-10-21)
- [数値テーブル比較の生データ（2026-10-21）](Lookup-table-experiment-2026-10-21-raw)
- [明示的SIMDの比較実験（2026-10-21）](SIMD-experiment-2026-10-21)
