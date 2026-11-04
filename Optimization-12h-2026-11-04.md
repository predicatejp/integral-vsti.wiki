# 12時間の最適化検討（2026-11-04）

開始：2026-11-04 06:55:07 JST。期限：同日18:55:07 JST。
比較元：`27ecc45e105abaab7497e26146ca5a6d0c68dce4`。

## 目標と判定

- CPU処理時間を比較元の50%以下へ削減する。単一ケースの目標達成と全体の改善を区別して報告する。
- 出力ステレオサンプルの最大絶対差を0.001未満（20 log10(max abs error) < −60 dBFS）とする。時間位置・振幅の合わせ直しは行わない。
- 数値差が0の場合は完全一致として記録する。最大差とRMS差を分け、標準19ケース・44.1/48/96 kHzに加えて設定急変や高負荷条件で確認する。
- 通常演奏・保存復元・VST3のイベント時刻・状態遷移を維持する。性能改善を優先しつつ実装の複雑さと変更量も記録する。

## 実験方式

担当を発振器、Envelope/Filter、Distortion、全体処理に分け、同一mainから独立した作業領域で検討する。
性能試験は共通ロックで直列化しCPU 0へ固定。最低10ブロック、ブロック内の変更前後を無作為化、実行ごとにburn-in、ブロック間5秒のクールタイムを置く。対応のある両側t検定とHolm補正を用いる。予備実験と採用判定を分ける。5秒の間隔だけで独立性を証明できるとは扱わず、差のlag-1相関とShapiro–Wilk診断もJSONへ残す。外れ値は削除しない。

CPU 0のSMT siblingはCPU 1。ビルド・数値検証・図の作成はCPU 4/6/8/10等へ分離する。CPU governorはpowersaveのまま測定する。統合候補の正式な再測定では他の重い処理を止め、事前に固定したブロック数を完走する。

## 最終版の確認状況（11月4日14:50 JST）

採用実装を`4b310e3ee7d1452d22c0a61b43b7230290a0f8f2`へ固定した。未使用Voice・消音発振器の不要計算、設定更新とVST3キューの重複を省き、32サンプルの系列生成、左右SVFのSSE2、左右同値ADAAの共有、Hard積分式の整理を適用した。製品コードは差引748行増、SynthesizerStateは19.17%減となる。

- 最終DSPの105条件・90,288,000チャンネルサンプルは、最大絶対差f64=2.13e−14、f32換算=1.42e−14。高ゲイン15条件はbit一致した。[最終波形比較](Optimization-12h-Final-audio-2026-11-04)
- 非整数レートを含むEnvelope576境界と900万sampleのイベント走査は、出力bitと発音状態が一致した。
- stable/MSRVのdebug/releaseは各112テスト成功。Format・Clippy・docs・依存監査、VST3 ABI/GUI、公式Validator47テストが成功した。
- Windows ZIPは169ファイル、PE x86_64、ライセンス通知、CRC、完全commitを埋め込んだversionの一致を検査した。最終実VST3比較には配布物と同じバイナリを使う。[ビルド証明](Optimization-12h-O38-build-artifact-provenance-2026-11-04)
- 64サンプル区間はLinuxで小幅改善したが、Windows確認でSine/Mixの悪化が再現したため採用しない。[W4](Optimization-12h-W4-chunk64-2026-11-04)
- 事前に固定した23条件・新規18条件の各40ブロック、Linux/Windows実VST3のSAMPLE32/64、レート・ブロック長・容量・E-coreの比較で最終性能を評価する。

## 実験一覧

各ページに課題、比較対象、条件、統計量、数値誤差、図と生データを記録する。途中候補間の短縮率を、最終実装とmainの短縮率として扱わない。

### 統合比較・精度・実行環境

- [C1-combined: 第1統合候補：不要な発音処理とテーブル参照の整理](Optimization-12h-C1-combined-2026-11-04)
- [C2: 第2統合候補 — 発音中6.66〜32.05%短縮](Optimization-12h-C2-combined-2026-11-04)
- [C3: 第3統合候補](Optimization-12h-C3-combined-2026-11-04)
- [L1: 30分の連続演奏での差分検証](Optimization-12h-L1-long-run-2026-11-04)
- [C4-combined: 第4統合候補](Optimization-12h-C4-combined-2026-11-04)
- [P1: 実行命令数から残った処理を調べる](Optimization-12h-P1-instructions-2026-11-04)
- [W1: Windows MSVC版の実VST3呼び出し](Optimization-12h-W1-windows-vst-2026-11-04)
- [P2: 命令・メモリー・分岐の削減](Optimization-12h-P2-instructions-2026-11-04)

### 発振器・位相変調

- [O1: ADAAテーブルの参照渡し — 有意な速度差を検出せず。](Optimization-12h-O1-borrow-2026-11-04)
- [O3: floorの整数変換への置換 — 1.31%悪化、採用せず。](Optimization-12h-O3-floor-2026-11-04)
- [O5-magic-floor: 浮動小数点格子による周期除去 — 0.93%悪化。](Optimization-12h-O5-magic-floor-2026-11-04)
- [O8-f32-wavetable: 波形補間をf32へ変更 — 最大絶対誤差0.0425。](Optimization-12h-O8-f32-wavetable-2026-11-04)
- [O9-linear-wavetable: 通常波形の2点補間 — 既存表密度では精度条件を超過。](Optimization-12h-O9-linear-wavetable-2026-11-04)
- [O4-table-pointers: テーブルの直接参照 — 約1〜3%短縮、69音声条件で完全一致。](Optimization-12h-O4-table-pointers-2026-11-04)
- [O7-validated-input: 重複入力検証の省略 — 発音中約2.3〜7.1%短縮。](Optimization-12h-O7-validated-input-2026-11-04)
- [O10: 通常波形係数のf64保存](Optimization-12h-O10-f64-wavetable-2026-11-04)
- [O11: Sine象限の整数変換](Optimization-12h-O11-sine-cast-2026-11-04)
- [O13: 補助発振器の単音特殊化](Optimization-12h-O13-mono-2026-11-04)
- [O6: 位相変調ADAAのF2履歴再利用](Optimization-12h-O6-primitive-cache-2026-11-04)
- [O14: 位相変調履歴と保持位相の同時更新](Optimization-12h-O14-pm-phase-update-2026-11-04)
- [O16: 保持位相更新のSSE2並列化](Optimization-12h-O16-simd-phase-2026-11-04)
- [O17: 通常Sine読出しのSSE2並列化](Optimization-12h-O17-simd-sine-2026-11-04)
- [O18: 64bit固定小数点位相と整数LUT索引](Optimization-12h-O18-fixed-phase-2026-11-04)
- [O21: Sineの2階原始関数を半周期へ折り畳む](Optimization-12h-O21-sine-fold-2026-11-04)
- [O12: 位相ADAAのテーブル記述を共有参照にする](Optimization-12h-O12-bank-layout-2026-11-04)
- [O15: SineのADAA2を局所モーメントで求める](Optimization-12h-O15-sine-moments-2026-11-04)
- [O19: 通常波形の3次補間をSSE2で評価する](Optimization-12h-O19-simd-cubic-2026-11-04)
- [O22: 発振器の定常入力準備とVoice系列生成](Optimization-12h-O22-prepared-series-2026-11-04)
- [O20: 実ユニゾン数を設定変更時に保持する](Optimization-12h-O20-cached-unison-count-2026-11-04)
- [O23: 位相3点のソートをSSE2 min/maxへ置き換える](Optimization-12h-O23-simd-phase-sort-2026-11-04)
- [O24: 波形・原始関数テーブルの64バイト整列](Optimization-12h-O24-table-alignment-2026-11-04)
- [O25: 位相変調の一方向の依存関係に沿った区間処理](Optimization-12h-O25-voice-pipeline-2026-11-04)
- [O26: Sineの2階ADAAテーブルをコンパイル時に固定する](Optimization-12h-O26-sine-fixed-table-2026-11-04)
- [O27: 精度と命令列まで確認した小規模候補](Optimization-12h-O27-minor-precision-and-assembly-2026-11-04)

### Envelope・Filter

- [E1〜E8: Envelope・Filterの計算整理と誤差検証](Optimization-12h-E1-E2-envelope-2026-11-04)
- [Envelope / Filter：対応のある測定の全統計量](Optimization-12h-Envelope-filter-statistics-2026-11-04)

### Distortion

- [D1: Hard積分式とSoft小区間近似](Optimization-12h-D1-distortion-2026-11-04) — 誤差と速度を比較し、最大約1.6%の短縮。
- [D2: 差商キャッシュとSoft表範囲の削減](Optimization-12h-D2-distortion-cache-2026-11-04) — 差商再利用には速度回帰、表容量半減は速度差を検出せず。
- [Distortion: 左右が同じときのADAA2計算共有](Optimization-12h-D3-distortion-mono-2026-11-04)
- [Distortion: 差商・近接点・定数除算の計算経路比較](Optimization-12h-D4-distortion-paths-2026-11-04)
- [HardクリップのADAA2積分式の整理](Optimization-12h-D5-hard-integral-2026-11-04)
- [Distortion: 除算回数とSIMDの比較](Optimization-12h-D6-division-simd-2026-11-04)
- [Distortion: Softテーブルの次数・間隔・飽和範囲](Optimization-12h-D7-soft-tables-2026-11-04)
- [Distortion: 線形表と通分の組合せ](Optimization-12h-D8-soft-combined-2026-11-04)
- [Distortion: 小振幅ADAA2を直接多項式で計算する](Optimization-12h-D9-soft-moments-2026-11-04)
- [Hardクリッパーの状態書込みと処理分岐](Optimization-12h-D10-hard-further-2026-11-04)

### VST3・全体処理

- [R1: 未使用Voiceの処理省略](Optimization-12h-R1-unused-voices-2026-11-04) — 初期無音時97.57%短縮、出力完全一致。
- [R2: 消音中の発振器は状態だけ更新](Optimization-12h-R2-muted-2026-11-04) — 16ケースで2.73〜11.40%短縮、69条件で出力完全一致。
- [R3: Thin LTOとコード生成単位の集約](Optimization-12h-R3-thinlto-2026-11-04) — 最大7.47%短縮、位相変調では11.68%悪化。
- [R4: Clipper Noneの早期return](Optimization-12h-R4-bypass-2026-11-04) — 2ケースで約0.45%短縮、採用保留。
- [R5-queues: VST3の変更キューを一度だけ列挙する](Optimization-12h-R5-queues-2026-11-04)
- [R6-conversions: DistortionのMix変更でGainを再換算しない](Optimization-12h-R6-conversions-2026-11-04)
- [R7-block: Voiceごとに短いサンプル系列を処理する](Optimization-12h-R7-block-2026-11-04)
- [R8: Q単独変更の換算省略 — 対象ケース3.07%短縮](Optimization-12h-R8-resonance-2026-11-04)
- [R9-volume-refresh: 音量補正の再計算を変更時だけに限定する](Optimization-12h-R9-volume-refresh-2026-11-04)
- [R12-enabled-settings: 設定変更の配送先を有効なPolyphonyへ絞る](Optimization-12h-R12-enabled-settings-2026-11-04)
- [R13-active-cursors: 実際に変化しているVST3カーソルだけを更新する](Optimization-12h-R13-active-cursors-2026-11-04)
- [R14-batched-muted: 消音中の補助発振器の更新を系列へまとめる](Optimization-12h-R14-batched-muted-2026-11-04)
- [R10: 完全な無音になったVoiceの休止](Optimization-12h-R10-dormant-2026-11-04)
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
- [R29-envelope-reuse: 既存Envelope設定を再利用して指数換算を限定する](Optimization-12h-R29-envelope-reuse-2026-11-04)
- [R30-envelope-events: ノート境界をEnvelopeへ通知する](Optimization-12h-R30-envelope-events-2026-11-04)
- [R31-mono-volume: 単一発振器の音量処理を明示する](Optimization-12h-R31-mono-volume-2026-11-04)
- [R32-active-oscillators: 音量Envelope停止後の発振器呼出しを省く](Optimization-12h-R32-active-oscillators-2026-11-04)
- [R28: 実測プロファイルによる最適化](Optimization-12h-R28-pgo-2026-11-04)
- [R33-frequency-cache-tuple: 計算済み入力の余分な有効フラグを除く](Optimization-12h-R33-frequency-cache-tuple-2026-11-04)
- [R34-exhausted-automation: 変更キューの最終点以降をまとめて処理する](Optimization-12h-R34-exhausted-automation-2026-11-04)
- [R35-output-peaks: 左右ピークから無音フラグをまとめて求める](Optimization-12h-R35-output-peaks-2026-11-04)
- [R36-pgo-bounded: PGOのインライン閾値を制限する](Optimization-12h-R36-pgo-bounded-2026-11-04)
- [R37-constant-automation: パラメーターが一定の区間を検出する](Optimization-12h-R37-constant-automation-2026-11-04)

### 再現資料

- [共通の再現ツール・比較基点・最終検証計画](Optimization-12h-Reproduction-2026-11-04)

- [R38-prepared-combined: 定常入力の準備を系列の先頭へまとめる](Optimization-12h-R38-prepared-combined-2026-11-04)

- [Softの飽和域における計算省略](Optimization-12h-D11-soft-tail-2026-11-04)

- [R39-tiny-series: 1サンプル区間の系列用作業領域を省く](Optimization-12h-R39-tiny-series-2026-11-04)

- [R40-peak-conversion: 表示用ピークのf32換算を区間末尾へ移す](Optimization-12h-R40-peak-conversion-2026-11-04)

- [C9-combined: 系列生成を含む統合候補と固定基準の比較](Optimization-12h-C9-combined-2026-11-04)

- [R41-cached-automation: パラメーターの一定区間の終端を保持する](Optimization-12h-R41-cached-automation-2026-11-04)

- [R42-automation-segments: 変更点の境界だけで一定区間とランプを分ける](Optimization-12h-R42-automation-segments-2026-11-04)

- [O28: 準備済みの非変調経路で位相オフセット計算を省く](Optimization-12h-O28-prepared-zero-offset-2026-11-04)

- [Distortionの内部呼出しで配列のスタック往復を省く](Optimization-12h-D12-scalar-pair-2026-11-04)

- [R43-automation-outlined: 一定区間とオートメーションの生成入口を分ける](Optimization-12h-R43-automation-outlined-2026-11-04)

- [R44-local-dry: Dryの前回値を系列ループのローカル変数へ保持する](Optimization-12h-R44-local-dry-2026-11-04)

- [O29: Voice内部のステレオ戻り値をレジスターで渡す](Optimization-12h-O29-voice-register-pair-2026-11-04)

- [同一ソースのビルド対照試験](Optimization-12h-Build-null-control-2026-11-04)

- [R45-phase-pipeline: 位相変調の系列生成を20ブロックで再確認する](Optimization-12h-R45-phase-pipeline-2026-11-04)

- [R46-constant-series-boundary: 一定区間生成のコードを独立させる](Optimization-12h-R46-constant-series-boundary-2026-11-04)

- [R47-parameter-borrow: 設定更新の変更前配列を借用する](Optimization-12h-R47-parameter-borrow-2026-11-04)

- [Distortionの系列処理で呼出しと履歴読出しを減らす](Optimization-12h-D13-distortion-series-2026-11-04)

- [C12-combined: 絶対時刻Envelope・位相変調・クリッパー系列化の統合比較](Optimization-12h-C12-combined-2026-11-04)

- [O30: 定常入力の反映状態をVoiceで保持する](Optimization-12h-O30-voice-prepared-input-2026-11-04)

- [Distortion系列化後の履歴保持とinline境界](Optimization-12h-D14-series-followups-2026-11-04)

- [R48-output-chunks: VST3出力区間と作業領域の再利用を広げる](Optimization-12h-R48-output-chunks-2026-11-04)

- [R49-cgu1: コード生成単位を1へまとめる](Optimization-12h-R49-cgu1-2026-11-04)

- [R50-opt2: 最適化レベル2を比較する](Optimization-12h-R50-opt2-2026-11-04)

- [系列化した統合候補の独立レビュー](Optimization-12h-Review-integration-2026-11-04)

- [O31: 変更した発振器だけを再準備する](Optimization-12h-O31-per-oscillator-preparation-2026-11-04)

- [R51-parameter-equality: 設定配列の比較を短絡しない形へ変更する](Optimization-12h-R51-parameter-equality-2026-11-04)

- [R52-same-parameters: VST3からの同値設定を入口で省く](Optimization-12h-R52-same-parameters-2026-11-04)

- [R53-prepared-mask: 発振器ごとの再準備を20ブロックで再確認する](Optimization-12h-R53-prepared-mask-2026-11-04)

- [W2-linux-vst: 実際のLinux VST3呼出しで統合版を比較する](Optimization-12h-W2-linux-vst-2026-11-04)

- [R54-thinlto: 系列化後のThin LTOを再評価する](Optimization-12h-R54-thinlto-2026-11-04)

- [O32: PM系列処理の重複した入力更新を除く](Optimization-12h-O32-pipeline-minimal-review-2026-11-04)

- [L2: 系列生成を含む30分の連続演奏](Optimization-12h-L2-long-series-2026-11-04)

- [O33: 最新統合版でフィルタの段数だけをキャッシュする](Optimization-12h-O33-filter-stage-count-cache-2026-11-04)

- [Clipper切り替え先の重複状態を削除](Optimization-12h-D15-requested-state-2026-11-04)

- [R55-envelope-reuse: 変わらないEnvelope実単位の再利用を20ブロックで確認する](Optimization-12h-R55-envelope-reuse-2026-11-04)

- [S1: DSP状態のメモリー量](Optimization-12h-S1-state-size-2026-11-04)

- [O34: 無出力のADAA helperを空配列で返す](Optimization-12h-O34-muted-adaa-return-2026-11-04)

- [Soft ADAA2の条件付き交換をビットマスクへ置換](Optimization-12h-D16-sort-mask-2026-11-04)

- [統合後の残存処理：6条件のCallgrind比較](Optimization-12h-P3-residual-profile-2026-11-04)

### 13:47 JST: 残存負荷と実行環境の確認

統合版のDSP状態は141,536から114,408バイトへ19.17%縮小した。残存負荷のCallgrind計測と、ADAA並べ替え・未使用テーブル準備・剰余計算の省略をWikiへ追記した。省略案には別ケースの有意な悪化があり、命令削減だけでは採用していない。現在はWindows用DLLの20ブロック比較と、エンベロープ・発振器設定の再換算削減を検証している。

- [O35: 無出力の帯域波形helperだけを省く](Optimization-12h-O35-muted-band-direct-2026-11-04)

- [W3-current-windows: 統合版をWindows用DLLで比較する](Optimization-12h-W3-current-windows-2026-11-04)

- [R56-oscillator-conversions: 変わらないTune倍率と発振器音量の換算を省く](Optimization-12h-R56-oscillator-conversions-2026-11-04)

- [純Wet・低Gainに限定したSoft小振幅近似](Optimization-12h-D17-wet-only-moments-2026-11-04)

- [R57-wet-dry: 純Wet区間のDry加算を最終サンプルへ限定する](Optimization-12h-R57-wet-dry-2026-11-04)

- [O36: 未使用Voiceに残る停止通知の時刻を回復する](Optimization-12h-O36-unused-voice-reset-2026-11-04)

- [初期Distortion候補の補足測定6件](Optimization-12h-D18-early-measurements-2026-11-04)

- [R58-parameter-bits: 正規化値の配列比較を整数bit比較へ置き換える](Optimization-12h-R58-parameter-bits-2026-11-04)

- [R59-state-alignment: 音源Stateの先頭をキャッシュライン境界へ揃える](Optimization-12h-R59-state-alignment-2026-11-04)

- [O37: 実装規模と責務の監査](Optimization-12h-O37-implementation-size-audit-2026-11-04)

- [C14: 同位相32音・最大音量での長いAttack比較](Optimization-12h-C14-coherent-attack-2026-11-04)

- [W4-chunk64: 64サンプル区間をWindows実DLLで確認する](Optimization-12h-W4-chunk64-2026-11-04)

- [O38: 測定用バイナリの由来と独立ビルドの確認](Optimization-12h-O38-build-artifact-provenance-2026-11-04)

- [最終実装の音声精度検証](Optimization-12h-Final-audio-2026-11-04)

- [O40: MiriのRMS検証失敗の切り分け](Optimization-12h-O40-miri-rms-reference-2026-11-04)

- [最終実装の96 kHz・60分連続差分検証](Optimization-12h-Final-long-audio-2026-11-04)

- [最終DSP差分の独立レビュー](Optimization-12h-Final-review-2026-11-04)

- [Synth / Distortion の Miri 比較](Optimization-12h-Miri-distortion-2026-11-04)
