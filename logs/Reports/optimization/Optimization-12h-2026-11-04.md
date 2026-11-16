# 12時間の最適化検討（2026-11-04）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

期間：2026-11-04 06:55:07〜18:55:07 JST。
固定比較元：`27ecc45e105abaab7497e26146ca5a6d0c68dce4`。
配布版：`4aa7f97eb39324644ef9dd13d0eba16ff00f8f51`。

## 結果

準備・設定配送・キュー列挙の重複を省き、32サンプルの系列生成、左右SVFのSSE2、左右同値ADAAの共有、Hard積分式の整理を適用した。

CPU時間半減は条件ごとに判定する。以下は平均時間の比であり、すべての設定で半減したという結果ではない。音源の計算時間を測っており、DAW全体のCPU表示とは区別する。

| 最終検証 | 条件数 | ブロック数 | 処理時間短縮 | 平均時間が半分以下 | 半減を支持する補助検定 | 有意短縮 / 悪化 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [標準演奏・連続操作23条件](Optimization-12h-Final-standard-control-2026-11-04) | 23 | 40 | 24.12〜99.29% | 5 | 4 | 23 / 0 |
| [事前に固定した追加18条件](Optimization-12h-Final-heldout-2026-11-04) | 18 | 40 | 18.16〜60.45% | 3 | 2 | 18 / 0 |
| [Linux VST3・SAMPLE64](Optimization-12h-Final-linux-sample64-2026-11-04) | 19 | 20 | 27.16〜98.38% | 6 | 6 | 19 / 0 |
| [Linux VST3・SAMPLE32](Optimization-12h-Final-linux-sample32-2026-11-04) | 19 | 20 | 27.16〜98.28% | 6 | 5 | 19 / 0 |
| [サンプルレート・バッファ長32条件](Optimization-12h-Final-robustness-rate-block-2026-11-04) | 32 | 20 | 27.46〜64.25% | 12 | 12 | 32 / 0 |
| [Polyphony・Unison容量18条件](Optimization-12h-Final-capacity-2026-11-04) | 18 | 20 | 35.85〜54.42% | 6 | 6 | 18 / 0 |
| [E-coreでの8条件](Optimization-12h-Final-ecore-2026-11-04) | 8 | 20 | 35.29〜64.97% | 1 | 1 | 8 / 0 |
| [Windows VST3・SAMPLE64（Wine 11）](Optimization-12h-Final-windows-sample64-2026-11-04) | 19 | 20 | 25.74〜98.48% | 6 | 3 | 19 / 0 |
| [Windows VST3・SAMPLE32（Wine 11）](Optimization-12h-Final-windows-sample32-2026-11-04) | 19 | 20 | 25.55〜98.61% | 7 | 4 | 19 / 0 |

最終版を9系列・175条件で再測定した。追加調整前の独立測定とレート・バッファ長32条件の20ブロック確認も保持し、観測を混合しない。標準23条件には初期無音1条件を含む。Windowsの測定はMSVC targetのVST3をWine 11で読み込み、同じCPU上で変更前後を比較した。各ページに全ケースの時間・対応差・信頼区間・検定統計量・生データを掲載する。「半減を支持」はafter−0.5×beforeを0と比較する片側t検定＋族内Holm補正（5%）の補助評価で、通常の前後比較とは分けた。

波形は時間位置・ゲイン・ピークを合わせ直さず、同じ時刻の左右サンプルを直接比較した。目標は最大絶対差0.001未満（−60 dBFS未満）。

- [105条件・90,288,000チャンネルサンプル](Optimization-12h-Final-delivery-audio-2026-11-04)：最大絶対差はfloat64で2.13×10⁻¹⁴、float32換算後で1.42×10⁻¹⁴。高ゲイン15条件はbit一致。
- [96 kHz・60分の連続演奏](Optimization-12h-Final-delivery-long-audio-2026-11-04)：345,600,000ステレオframe、最大絶対差はfloat64で7.11×10⁻¹⁵、float32換算後で1.82×10⁻¹²。
- [R61の追加差分](Optimization-12h-R61-post-release-cold-2026-11-04)：90音声条件とVoice・Synthesizerの全状態を比較し、出力bit・状態が一致した。
- 非整数レートを含むEnvelope576境界と900万sampleのイベント走査は、出力bit・発音状態が一致した。実VST3のSAMPLE32/64も別に比較した。
- [実装規模](Optimization-12h-O37-implementation-size-audit-2026-11-04)：製品コードは+1,075/−316行（差引+759）。SynthesizerStateは141,536→114,408 bytes（19.17%減）。
- [PR #70](https://github.com/predicatejp/integral-vsti/pull/70) / [配布物の版情報・ビルド由来](Optimization-12h-O38-build-artifact-provenance-2026-11-04)。

## 残る改善課題

- [発振器・位相変調](Optimization-12h-O41-remaining-costs-2026-11-04)：原始関数の参照・差商・呼出し境界の費用を分離する。
- [Envelope・Filter・Voice](Optimization-12h-Remaining-envelope-filter-2026-11-04)：連続変更時の設定配送・検証・係数更新を分離する。
- [Distortion](Optimization-12h-D21-remaining-costs-2026-11-04)：Softの原始関数・整定履歴と、近似のfloat32絶対誤差を同時に評価する。

いずれも既存測定から整理した次の検証課題であり、未測定の改善率を予測値として加えていない。

## 目標と測定方法

CPU処理時間を固定比較元の50%以下へ削減し、最大絶対誤差を0.001未満に保つ。完全一致、最大差、RMS差を区別する。通常演奏に加え、急速な設定変更、高ゲイン、可変長区間、停止・再開、長時間演奏を確認した。

Intel Core i9-14900K。通常はCPU 0、E-core確認はCPU 16へ固定した。SMT siblingと他の重いローカル処理を停止して最終計測を直列に行った。CPU governorはpowersave。条件・コンパイラー・バイナリhashは各JSONに保存した。

各ブロック内のケース・変更前後の順序を無作為化し、ケースごとに最低10 msかつシナリオ1周のburn-in、ブロック間5秒の休止を置いた。準備は2秒分、測定は4秒分の音声生成。最低10ブロック、標準23条件と事前固定の追加18条件は各40ブロックとした。外れ値は削除していない。

対応のある両側t検定と各ケース族内のHolm補正（α=0.05）を主判定に用いる。95%信頼区間はケース単位。対応差の符号入替検定を補助判定とし、Shapiro–Wilkとlag-1相関も掲載する。5秒の休止だけで独立性が保証されたとは扱わず、差未検出を同等性とは解釈しない。

[全175条件の独立再集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-performance-final2/final2-statistics-audit.json)では、全raw blockから平均・標準偏差・t値・p値・Holm補正・半減の補助検定を再計算し、各表と一致することを確認した。

探索中の候補比較と固定基準に対する最終比較を分けた。途中の短縮率を足し合わせて最終性能とは扱わない。最後に停止済みVoiceの系列を省略するR61を採用し、製品版を再固定した。R61前後の音声・全State一致を確認したうえで、9系列を新しい乱数順序で測り直した。

## 実験と再現資料

各ページに改善対象、変更内容、条件、結果、図、生データ、採否を記録した。[全掲載ファイルの指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/published-files.json)も保存した。

### 最終検証・再現

- [105条件・90,288,000チャンネルサンプル](Optimization-12h-Final-audio-2026-11-04)
- [Polyphony・Unison容量18条件](Optimization-12h-Final-capacity-2026-11-04)
- [最終CIのABI検証fixtureの修正](Optimization-12h-Final-ci-fixtures-2026-11-04)
- [105条件・90,288,000チャンネルサンプル](Optimization-12h-Final-delivery-audio-2026-11-04)
- [96 kHz・60分の連続演奏](Optimization-12h-Final-delivery-long-audio-2026-11-04)
- [E-coreでの8条件](Optimization-12h-Final-ecore-2026-11-04)
- [事前に固定した追加18条件](Optimization-12h-Final-heldout-2026-11-04)
- [Linux VST3・SAMPLE32](Optimization-12h-Final-linux-sample32-2026-11-04)
- [Linux VST3・SAMPLE64](Optimization-12h-Final-linux-sample64-2026-11-04)
- [96 kHz・60分の連続演奏](Optimization-12h-Final-long-audio-2026-11-04)
- [最終DSP差分の独立レビュー](Optimization-12h-Final-review-2026-11-04)
- [サンプルレート・バッファ長32条件](Optimization-12h-Final-robustness-rate-block-2026-11-04)
- [最終性能検証：レート・バッファ長32条件の独立再確認](Optimization-12h-Final-robustness-rate-block-confirmation-2026-11-04)
- [標準演奏・連続操作23条件](Optimization-12h-Final-standard-control-2026-11-04)
- [Windows VST3・SAMPLE32（Wine 11）](Optimization-12h-Final-windows-sample32-2026-11-04)
- [Windows VST3・SAMPLE64（Wine 11）](Optimization-12h-Final-windows-sample64-2026-11-04)
- [共通の再現ツール・比較基点・最終検証計画](Optimization-12h-Reproduction-2026-11-04)

### 統合・実行環境

- [C1-combined: 第1統合候補：不要な発音処理とテーブル参照の整理](Optimization-12h-C1-combined-2026-11-04)
- [C2: 第2統合候補 — 発音中6.66〜32.05%短縮](Optimization-12h-C2-combined-2026-11-04)
- [C3: 第3統合候補](Optimization-12h-C3-combined-2026-11-04)
- [C4-combined: 第4統合候補](Optimization-12h-C4-combined-2026-11-04)
- [C9-combined: 系列生成を含む統合候補と固定基準の比較](Optimization-12h-C9-combined-2026-11-04)
- [C12-combined: 絶対時刻Envelope・位相変調・クリッパー系列化の統合比較](Optimization-12h-C12-combined-2026-11-04)
- [C14: 同位相32音・最大音量での長いAttack比較](Optimization-12h-C14-coherent-attack-2026-11-04)
- [L1: 30分の連続演奏での差分検証](Optimization-12h-L1-long-run-2026-11-04)
- [L2: 系列生成を含む30分の連続演奏](Optimization-12h-L2-long-series-2026-11-04)
- [P1: 実行命令数から残った処理を調べる](Optimization-12h-P1-instructions-2026-11-04)
- [P2: 命令・メモリー・分岐の削減](Optimization-12h-P2-instructions-2026-11-04)
- [統合後の残存処理：6条件のCallgrind比較](Optimization-12h-P3-residual-profile-2026-11-04)
- [W1: Windows MSVC版の実VST3呼び出し](Optimization-12h-W1-windows-vst-2026-11-04)
- [W2-linux-vst: 実際のLinux VST3呼出しで統合版を比較する](Optimization-12h-W2-linux-vst-2026-11-04)
- [W3-current-windows: 統合版をWindows用DLLで比較する](Optimization-12h-W3-current-windows-2026-11-04)
- [W4](Optimization-12h-W4-chunk64-2026-11-04)

### 発振器・位相変調

- [O1: ADAAテーブルの参照渡し — 有意な速度差を検出せず。](Optimization-12h-O1-borrow-2026-11-04)
- [O3: floorの整数変換への置換 — 1.31%悪化、採用せず。](Optimization-12h-O3-floor-2026-11-04)
- [O4-table-pointers: テーブルの直接参照 — 約1〜3%短縮、69音声条件で完全一致。](Optimization-12h-O4-table-pointers-2026-11-04)
- [O5-magic-floor: 浮動小数点格子による周期除去 — 0.93%悪化。](Optimization-12h-O5-magic-floor-2026-11-04)
- [O6: 位相変調ADAAのF2履歴再利用](Optimization-12h-O6-primitive-cache-2026-11-04)
- [O7-validated-input: 重複入力検証の省略 — 発音中約2.3〜7.1%短縮。](Optimization-12h-O7-validated-input-2026-11-04)
- [O8-f32-wavetable: 波形補間をf32へ変更 — 最大絶対誤差0.0425。](Optimization-12h-O8-f32-wavetable-2026-11-04)
- [O9-linear-wavetable: 通常波形の2点補間 — 既存表密度では精度条件を超過。](Optimization-12h-O9-linear-wavetable-2026-11-04)
- [O10: 通常波形係数のf64保存](Optimization-12h-O10-f64-wavetable-2026-11-04)
- [O11: Sine象限の整数変換](Optimization-12h-O11-sine-cast-2026-11-04)
- [O12: 位相ADAAのテーブル記述を共有参照にする](Optimization-12h-O12-bank-layout-2026-11-04)
- [O13: 補助発振器の単音特殊化](Optimization-12h-O13-mono-2026-11-04)
- [O14: 位相変調履歴と保持位相の同時更新](Optimization-12h-O14-pm-phase-update-2026-11-04)
- [O15: SineのADAA2を局所モーメントで求める](Optimization-12h-O15-sine-moments-2026-11-04)
- [O16: 保持位相更新のSSE2並列化](Optimization-12h-O16-simd-phase-2026-11-04)
- [O17: 通常Sine読出しのSSE2並列化](Optimization-12h-O17-simd-sine-2026-11-04)
- [O18: 64bit固定小数点位相と整数LUT索引](Optimization-12h-O18-fixed-phase-2026-11-04)
- [O19: 通常波形の3次補間をSSE2で評価する](Optimization-12h-O19-simd-cubic-2026-11-04)
- [O20: 実ユニゾン数を設定変更時に保持する](Optimization-12h-O20-cached-unison-count-2026-11-04)
- [O21: Sineの2階原始関数を半周期へ折り畳む](Optimization-12h-O21-sine-fold-2026-11-04)
- [O22: 発振器の定常入力準備とVoice系列生成](Optimization-12h-O22-prepared-series-2026-11-04)
- [O23: 位相3点のソートをSSE2 min/maxへ置き換える](Optimization-12h-O23-simd-phase-sort-2026-11-04)
- [O24: 波形・原始関数テーブルの64バイト整列](Optimization-12h-O24-table-alignment-2026-11-04)
- [O25: 位相変調の一方向の依存関係に沿った区間処理](Optimization-12h-O25-voice-pipeline-2026-11-04)
- [O26: Sineの2階ADAAテーブルをコンパイル時に固定する](Optimization-12h-O26-sine-fixed-table-2026-11-04)
- [O27: 精度と命令列まで確認した小規模候補](Optimization-12h-O27-minor-precision-and-assembly-2026-11-04)
- [O28: 準備済みの非変調経路で位相オフセット計算を省く](Optimization-12h-O28-prepared-zero-offset-2026-11-04)
- [O29: Voice内部のステレオ戻り値をレジスターで渡す](Optimization-12h-O29-voice-register-pair-2026-11-04)
- [O30: 定常入力の反映状態をVoiceで保持する](Optimization-12h-O30-voice-prepared-input-2026-11-04)
- [O31: 変更した発振器だけを再準備する](Optimization-12h-O31-per-oscillator-preparation-2026-11-04)
- [O32: PM系列処理の重複した入力更新を除く](Optimization-12h-O32-pipeline-minimal-review-2026-11-04)
- [O33: 最新統合版でフィルタの段数だけをキャッシュする](Optimization-12h-O33-filter-stage-count-cache-2026-11-04)
- [O34: 無出力のADAA helperを空配列で返す](Optimization-12h-O34-muted-adaa-return-2026-11-04)
- [O35: 無出力の帯域波形helperだけを省く](Optimization-12h-O35-muted-band-direct-2026-11-04)
- [O36: 未使用Voiceに残る停止通知の時刻を回復する](Optimization-12h-O36-unused-voice-reset-2026-11-04)
- [実装規模](Optimization-12h-O37-implementation-size-audit-2026-11-04)
- [配布物の版情報・ビルド由来](Optimization-12h-O38-build-artifact-provenance-2026-11-04)
- [O39: 最終統合版へのSineキャリア近似の移植](Optimization-12h-O39-final-carrier-moments-2026-11-04)
- [O40: MiriのRMS検証失敗の切り分け](Optimization-12h-O40-miri-rms-reference-2026-11-04)
- [発振器・位相変調](Optimization-12h-O41-remaining-costs-2026-11-04)

### Envelope・Filter

- [E1〜E8: Envelope・Filterの計算整理と誤差検証](Optimization-12h-E1-E2-envelope-2026-11-04)
- [Envelope / Filter：対応のある測定の全統計量](Optimization-12h-Envelope-filter-statistics-2026-11-04)

### Distortion

- [D1: Hard積分式とSoft小区間近似](Optimization-12h-D1-distortion-2026-11-04)
- [D2: 差商キャッシュとSoft表範囲の削減](Optimization-12h-D2-distortion-cache-2026-11-04)
- [Distortion: 左右が同じときのADAA2計算共有](Optimization-12h-D3-distortion-mono-2026-11-04)
- [Distortion: 差商・近接点・定数除算の計算経路比較](Optimization-12h-D4-distortion-paths-2026-11-04)
- [HardクリップのADAA2積分式の整理](Optimization-12h-D5-hard-integral-2026-11-04)
- [Distortion: 除算回数とSIMDの比較](Optimization-12h-D6-division-simd-2026-11-04)
- [Distortion: Softテーブルの次数・間隔・飽和範囲](Optimization-12h-D7-soft-tables-2026-11-04)
- [Distortion: 線形表と通分の組合せ](Optimization-12h-D8-soft-combined-2026-11-04)
- [Distortion: 小振幅ADAA2を直接多項式で計算する](Optimization-12h-D9-soft-moments-2026-11-04)
- [Hardクリッパーの状態書込みと処理分岐](Optimization-12h-D10-hard-further-2026-11-04)
- [Softの飽和域における計算省略](Optimization-12h-D11-soft-tail-2026-11-04)
- [Distortionの内部呼出しで配列のスタック往復を省く](Optimization-12h-D12-scalar-pair-2026-11-04)
- [Distortionの系列処理で呼出しと履歴読出しを減らす](Optimization-12h-D13-distortion-series-2026-11-04)
- [Distortion系列化後の履歴保持とinline境界](Optimization-12h-D14-series-followups-2026-11-04)
- [Clipper切り替え先の重複状態を削除](Optimization-12h-D15-requested-state-2026-11-04)
- [Soft ADAA2の条件付き交換をビットマスクへ置換](Optimization-12h-D16-sort-mask-2026-11-04)
- [純Wet・低Gainに限定したSoft小振幅近似](Optimization-12h-D17-wet-only-moments-2026-11-04)
- [初期Distortion候補の補足測定6件](Optimization-12h-D18-early-measurements-2026-11-04)
- [D19: 統合後のSoft小振幅多項式と必要時F2](Optimization-12h-D19-final-soft-moments-2026-11-04)
- [D20: 既存の直接式を使ったF2の遅延生成](Optimization-12h-D20-exact-lazy-2026-11-04)
- [Distortion](Optimization-12h-D21-remaining-costs-2026-11-04)

### VST3・全体処理

- [R1: 未使用Voiceの処理省略](Optimization-12h-R1-unused-voices-2026-11-04)
- [R2: 消音中の発振器は状態だけ更新](Optimization-12h-R2-muted-2026-11-04)
- [R3: Thin LTOとコード生成単位の集約](Optimization-12h-R3-thinlto-2026-11-04)
- [R4: Clipper Noneの早期return](Optimization-12h-R4-bypass-2026-11-04)
- [R5-queues: VST3の変更キューを一度だけ列挙する](Optimization-12h-R5-queues-2026-11-04)
- [R6-conversions: DistortionのMix変更でGainを再換算しない](Optimization-12h-R6-conversions-2026-11-04)
- [R7-block: Voiceごとに短いサンプル系列を処理する](Optimization-12h-R7-block-2026-11-04)
- [R8: Q単独変更の換算省略 — 対象ケース3.07%短縮](Optimization-12h-R8-resonance-2026-11-04)
- [R9-volume-refresh: 音量補正の再計算を変更時だけに限定する](Optimization-12h-R9-volume-refresh-2026-11-04)
- [R10: 完全な無音になったVoiceの休止](Optimization-12h-R10-dormant-2026-11-04)
- [R12-enabled-settings: 設定変更の配送先を有効なPolyphonyへ絞る](Optimization-12h-R12-enabled-settings-2026-11-04)
- [R13-active-cursors: 実際に変化しているVST3カーソルだけを更新する](Optimization-12h-R13-active-cursors-2026-11-04)
- [R14-batched-muted: 消音中の補助発振器の更新を系列へまとめる](Optimization-12h-R14-batched-muted-2026-11-04)
- [R15: x86-64-v3向けのコンパイラー最適化](Optimization-12h-R15-target-v3-2026-11-04)
- [R16-floor-sse41: 位相折返しのfloorをSSE4.1で局所置換する](Optimization-12h-R16-floor-sse41-2026-11-04)
- [R17-cursor-slope: オートメーション区間の傾きをキャッシュする](Optimization-12h-R17-cursor-slope-2026-11-04)
- [R18-sparse-cursors: 変更キューのあるパラメーターをビット集合で走査する](Optimization-12h-R18-sparse-cursors-2026-11-04)
- [R19-stereo-svf: ステレオSVF状態をまとめた場合の統合版での比較](Optimization-12h-R19-stereo-svf-2026-11-04)
- [R20-adaa-sse41: ADAA関数全体をSSE4.1で特殊化する](Optimization-12h-R20-adaa-sse41-2026-11-04)
- [R21-gain-conversions: Gain・Mix換算の差分更新](Optimization-12h-R21-gain-conversions-2026-11-04)
- [R22-primitive-chunk: 原始関数テーブルの4点取得を一度の範囲確認にまとめる](Optimization-12h-R22-primitive-chunk-2026-11-04)
- [R23-primitive-pointers: ADAAのバンド情報を静的テーブル参照にする](Optimization-12h-R23-primitive-pointers-2026-11-04)
- [R24-lazy-bands: 使用する波形テーブルだけを設定する](Optimization-12h-R24-lazy-bands-2026-11-04)
- [R25-envelope-conversions: AHDSR換算を変更項目に限定する](Optimization-12h-R25-envelope-conversions-2026-11-04)
- [R27-primitive-pointers-root: ADAA静的参照を統合候補へ適用した比較](Optimization-12h-R27-primitive-pointers-root-2026-11-04)
- [R28: 実測プロファイルによる最適化](Optimization-12h-R28-pgo-2026-11-04)
- [R29-envelope-reuse: 既存Envelope設定を再利用して指数換算を限定する](Optimization-12h-R29-envelope-reuse-2026-11-04)
- [R30-envelope-events: ノート境界をEnvelopeへ通知する](Optimization-12h-R30-envelope-events-2026-11-04)
- [R31-mono-volume: 単一発振器の音量処理を明示する](Optimization-12h-R31-mono-volume-2026-11-04)
- [R32-active-oscillators: 音量Envelope停止後の発振器呼出しを省く](Optimization-12h-R32-active-oscillators-2026-11-04)
- [R33-frequency-cache-tuple: 計算済み入力の余分な有効フラグを除く](Optimization-12h-R33-frequency-cache-tuple-2026-11-04)
- [R34-exhausted-automation: 変更キューの最終点以降をまとめて処理する](Optimization-12h-R34-exhausted-automation-2026-11-04)
- [R35-output-peaks: 左右ピークから無音フラグをまとめて求める](Optimization-12h-R35-output-peaks-2026-11-04)
- [R36-pgo-bounded: PGOのインライン閾値を制限する](Optimization-12h-R36-pgo-bounded-2026-11-04)
- [R37-constant-automation: パラメーターが一定の区間を検出する](Optimization-12h-R37-constant-automation-2026-11-04)
- [R38-prepared-combined: 定常入力の準備を系列の先頭へまとめる](Optimization-12h-R38-prepared-combined-2026-11-04)
- [R39-tiny-series: 1サンプル区間の系列用作業領域を省く](Optimization-12h-R39-tiny-series-2026-11-04)
- [R40-peak-conversion: 表示用ピークのf32換算を区間末尾へ移す](Optimization-12h-R40-peak-conversion-2026-11-04)
- [R41-cached-automation: パラメーターの一定区間の終端を保持する](Optimization-12h-R41-cached-automation-2026-11-04)
- [R42-automation-segments: 変更点の境界だけで一定区間とランプを分ける](Optimization-12h-R42-automation-segments-2026-11-04)
- [R43-automation-outlined: 一定区間とオートメーションの生成入口を分ける](Optimization-12h-R43-automation-outlined-2026-11-04)
- [R44-local-dry: Dryの前回値を系列ループのローカル変数へ保持する](Optimization-12h-R44-local-dry-2026-11-04)
- [R45-phase-pipeline: 位相変調の系列生成を20ブロックで再確認する](Optimization-12h-R45-phase-pipeline-2026-11-04)
- [R46-constant-series-boundary: 一定区間生成のコードを独立させる](Optimization-12h-R46-constant-series-boundary-2026-11-04)
- [R47-parameter-borrow: 設定更新の変更前配列を借用する](Optimization-12h-R47-parameter-borrow-2026-11-04)
- [R48-output-chunks: VST3出力区間と作業領域の再利用を広げる](Optimization-12h-R48-output-chunks-2026-11-04)
- [R49-cgu1: コード生成単位を1へまとめる](Optimization-12h-R49-cgu1-2026-11-04)
- [R50-opt2: 最適化レベル2を比較する](Optimization-12h-R50-opt2-2026-11-04)
- [R51-parameter-equality: 設定配列の比較を短絡しない形へ変更する](Optimization-12h-R51-parameter-equality-2026-11-04)
- [R52-same-parameters: VST3からの同値設定を入口で省く](Optimization-12h-R52-same-parameters-2026-11-04)
- [R53-prepared-mask: 発振器ごとの再準備を20ブロックで再確認する](Optimization-12h-R53-prepared-mask-2026-11-04)
- [R54-thinlto: 系列化後のThin LTOを再評価する](Optimization-12h-R54-thinlto-2026-11-04)
- [R55-envelope-reuse: 変わらないEnvelope実単位の再利用を20ブロックで確認する](Optimization-12h-R55-envelope-reuse-2026-11-04)
- [R56-oscillator-conversions: 変わらないTune倍率と発振器音量の換算を省く](Optimization-12h-R56-oscillator-conversions-2026-11-04)
- [R57-wet-dry: 純Wet区間のDry加算を最終サンプルへ限定する](Optimization-12h-R57-wet-dry-2026-11-04)
- [R58-parameter-bits: 正規化値の配列比較を整数bit比較へ置き換える](Optimization-12h-R58-parameter-bits-2026-11-04)
- [R59-state-alignment: 音源Stateの先頭をキャッシュライン境界へ揃える](Optimization-12h-R59-state-alignment-2026-11-04)
- [R60: 発音終了後のVoice系列処理](Optimization-12h-R60-post-release-2026-11-04)
- [R61の追加差分](Optimization-12h-R61-post-release-cold-2026-11-04)

### 追加監査

- [同一ソースのビルド対照試験](Optimization-12h-Build-null-control-2026-11-04)
- [R61追加前の独立測定：Polyphony・Unison容量18条件](Optimization-12h-Initial-confirmation-capacity-2026-11-04)
- [R61追加前の独立測定：E-coreでの8条件](Optimization-12h-Initial-confirmation-ecore-2026-11-04)
- [R61追加前の独立測定：事前に固定した新規18条件](Optimization-12h-Initial-confirmation-heldout-2026-11-04)
- [R61追加前の独立測定：Linux VST3・SAMPLE32](Optimization-12h-Initial-confirmation-linux-sample32-2026-11-04)
- [R61追加前の独立測定：Linux VST3・SAMPLE64](Optimization-12h-Initial-confirmation-linux-sample64-2026-11-04)
- [R61追加前の独立測定：サンプルレート・バッファ長32条件](Optimization-12h-Initial-confirmation-robustness-rate-block-2026-11-04)
- [R61追加前の独立測定：標準演奏・連続操作23条件](Optimization-12h-Initial-confirmation-standard-control-2026-11-04)
- [R61追加前の独立測定：Windows VST3・SAMPLE32（Wine 11）](Optimization-12h-Initial-confirmation-windows-sample32-2026-11-04)
- [R61追加前の独立測定：Windows VST3・SAMPLE64（Wine 11）](Optimization-12h-Initial-confirmation-windows-sample64-2026-11-04)
- [Synth / Distortion の Miri 比較](Optimization-12h-Miri-distortion-2026-11-04)
- [Envelope・Filter・Voice](Optimization-12h-Remaining-envelope-filter-2026-11-04)
- [系列化した統合候補の独立レビュー](Optimization-12h-Review-integration-2026-11-04)
- [S1: DSP状態のメモリー量](Optimization-12h-S1-state-size-2026-11-04)
