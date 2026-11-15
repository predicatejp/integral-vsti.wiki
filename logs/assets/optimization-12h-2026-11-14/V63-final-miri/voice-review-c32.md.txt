# Oscillator / Voice の最終差分レビュー

対象: C32 `b6398c2377c4296eb0aa045a7efee425f1efe51b`、比較元 `d937f28ad00e755a1aefd7c0c01dd967464a630a`。

## 前提と境界

- SSE2による2ユニゾン評価は対象のx86_64で必須の命令だけを使用する。16バイトの入力セルを安全なスライスとして取得した後にunaligned loadし、2要素配列へunaligned storeする。indexの整数変換は折返し位相とテーブル長から0〜65536。各レーンのHorner演算順、mixが0のレーンの選択、位相の符号を維持する。
- `SINGLE=true` はVoiceのOsc2/3にのみ配送する。両者のUnisonは常に1であり、inactiveは入口で先に終了する。prepared入口には同じ定常入力・note generationを使い、周波数やModの変更時に準備ビットを失効させる。
- 直接出力するscratchは返されたcountの範囲だけを読む。OUTPUT=falseの呼出し後にscratchを使わず、Noiseの乱数・ADAA履歴・保持位相は従来と同じ回数だけ更新する。Osc3→Osc2→Osc1の順と加算順は保たれる。
- 変調無効時の通常波形は保持位相を直接読む。VSTから到達するVoiceの全3呼出しでは、無効時の変調量が±0であることをdebug assertで確認する。変調を有効にしたときはfrequency cacheのu8も比較するので、無効中に変化した周波数のADAA Bankを準備する。
- ADAAの新しい係数取得は48バイトの安全なスライスであり、新しいunchecked取得を追加しない。終端セルを含む全テーブルを追加試験で確認する。indexのu32経由の拡張は既存の非負範囲だけを使用する。
- FilterのNonZeroU64は、検証済みの有限かつ44.1kHz以上のレートのbitを保存する。ゼロのbit列は到達せず、数値比較からbit比較へ変えても受理範囲内のキャッシュ同一性は変わらない。
- Windowsの共有cutoff cacheはcentと既存powfの結果だけを持つ。単サンプルのキャッシュと32要素の系列キャッシュは独立した所有値であり、他Voiceとの共有は同じ時刻の計算結果だけ。系列の先頭を除いたSome sliceは最大31要素なので、pipelineの32サンプルchunkのnとキャッシュindexは一致する。
- 状態は専用Stateに保持し、更新は所有コンポーネントのメソッドで行う。音声処理に確保、同期ロック、I/Oは追加されない。

上記の差分から、修正が必要な問題は検出しなかった。

## Miriの重点項目

1. `oscillator::wavetable::tests::paired_unison_matches_scalar_cells_and_crossfades`
   - SSE2のload/store、全帯域・異なるmix・0/1を含む位相端点。通常1025点、Miriでは5点。
2. `oscillator::tests::single_voice_path_preserves_samples_and_state_at_changes`
   - SINGLEの新契約、全波形、active切替、rate/周波数/位相モード/世代変更、OUTPUT=false。
3. `oscillator::adaa::tests::all_primitive_tables_include_the_endpoint_cell`
   および `oscillator::adaa::tests::folded_lookup_covers_valid_phase_endpoints`
   - 安全な48Bセルと、既存unchecked整数変換に対応する折返し端点。
4. `voice::tests::shared_cutoff_series_preserves_prepared_and_modulated_audio`
   - キャッシュの長さ0/1/7/31/32、準備済み/Glide/PM経路、rate変更とNote Off。
   - `cfg(test)`によりLinuxのMiriでもWindowsで使用する共有入口を通る。

出力誤差・性能の判定は親の最終統合版に対する両OS比較を使用する。
