# 最終DSP差分の独立レビュー

対象は基準コミット `27ecc45` と最終DSPコミット `4b310e3` の差分。ソースを変更せず、実装と呼出し側の条件を読み合わせた。追加修正を必要とする新たな不具合は、このレビューでは見つからなかった。

## 確認した範囲

| 範囲 | 確認事項 |
|---|---|
| Envelope | 設定準備とノート通知をサンプル生成時に反映する順序、停止と同時刻のOn/Off、絶対時刻によるAHDSR、0msと非整数レートの段境界、無効設定の保持 |
| Synthesizer | 使用済みVoiceの上限、Polyphony縮小・再拡大、未使用枠に残る遅延停止の消化、初期Envelope値の換算、設定配送、Voiceの加算順、Clipper切替とDryの1サンプル遅延 |
| Voice | 発振器ごとの準備済みビットの失効条件、通常生成と系列生成、Osc3→Osc2→Osc1の同時刻依存、リリース完了時の発振停止、消音した発振器の位相・乱数の更新、Filter=Noneへの切替と残響 |
| Oscillator | 検証付き入口と準備済み入口の条件、固定長配列の有効範囲、有限値からの整数変換、ユニゾン数と帯域表のキャッシュ、ADAA履歴の更新、静的テーブル参照の寿命 |
| Filter | Svfが積分器を更新し外側Filterが段数と出力を選ぶ責務、SSE2の2要素アクセス、左右別の非有限値処理、None時のキャッシュと履歴の消去 |
| Distortion | モノラル入力時の左右履歴の同期、ステレオへの復帰、Hardの区分積分式、Soft専用の原始関数履歴、同一設定の系列処理 |
| VST3・Parameters | キューの一括列挙、同一IDの先頭優先、Program→個別設定→ノートの順序、ゼロサンプルフラッシュ、イベント位置での系列分割、float32/64出力と無音フラグ、借用ポインターの寿命 |
| ドキュメント・測定入口 | READMEのEnvelope説明と32サンプル系列の説明、旧版を単発生成へ戻すベンチマークtrait、同じノート境界・演算順序による比較 |

各コンポーネントのStateはデータを保持し、処理は所有コンポーネントのメソッドに置かれている。新しい系列経路の作業領域は固定長スタック配列で、音声処理中の動的確保は追加されていない。準備済みOscillator入口の前提は、ホスト入力の検証・Synthesizerの正規化設定・Voiceのノート検証と変更通知を通じて満たされる。

本レビューの精度根拠は、別ページの最終音声差分105条件、Envelope境界576条件、イベント900万サンプル、96kHz・60分相当の連続差分結果と併せて扱う。内部キャッシュの配置や未使用履歴が旧版と同一であるとはせず、出力・有効な履歴・再開時の動作を確認対象とした。

## Miriの試行長についての提案

全パラメーターと端点の配送を調べる `individual_parameter_updates_reach_current_and_future_voices` は、Miri時のみ96サンプルから8サンプルに短縮しても、ノート反映、ADAAの過去2点の充填後、通常の履歴更新を通せる。パラメーターとPolyphonyの組合せは維持する。

`increasing_polyphony_synchronizes_settings_changed_while_disabled` の初期生成はMiri時に128から8へ、比較区間は4096から512へ短縮する案。48kHzでは音量A/H/Dの終了が480サンプル、Cutoff A/H/Dが384サンプル、Clipper遷移が66サンプルなので、512サンプルあれば各境界後まで確認できる。通常のCPUテストの試行長は維持する。

### 追加のMiri試行長候補

全体の実測時間を見て、必要なものだけを選ぶ。変更対象はMiri時の反復回数に限る。

| テスト | 通常→Miriの候補 | 残す検証範囲 |
|---|---:|---|
| `advancing_without_output_preserves_phase_noise_and_adaa_history` | 5000→1024 | 5波形・Unison 1〜7・3位相モードの各選択肢、ADAA有無、inactive 24回、出力再開照合54回。直積は105組から37組となるため全組合せ維持とは扱わない。 |
| `smoothing_tracks_unwrapped_phase_and_resets_new_unison_slots` | 4096→512 | 876Hz/48kHzで約9周期の折返し、後半のUnison 7/2/6/1、Detune変更、ADAA無効化・再有効化。 |
| `matching_channels_preserve_history_when_stereo_returns` | 2000→384 | 97サンプル単位のSoft/Hard/None/Softの一巡、mono↔stereo、Gain 3値。 |
| `clipper_switches_do_not_fade_or_reset_dry` | 3000→1200 | 各300サンプルでNone→Soft→Hard→Noneを完走し、66サンプルの各遷移とDryの一致を検証。 |

`interpolation_preserves_integer_boundaries_and_fractional_positions` の表全域・整数変換の端点検証、入力不正値・最高音・各波形、SVFの左右独立性は縮小しない。Envelopeの12000サンプル試験はNote Offが6789、releaseが最大約4160サンプル後に完了するため、単純な512/1024への置換は境界検証を失う。今回の最小案ではそのままとする。
