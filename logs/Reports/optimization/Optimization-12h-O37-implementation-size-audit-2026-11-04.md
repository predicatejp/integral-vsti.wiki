# O37: 実装規模と責務の監査

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

固定main `27ecc45e105abaab7497e26146ca5a6d0c68dce4` と `4aa7f97eb39324644ef9dd13d0eba16ff00f8f51` の製品差分を監査した。製品コードは差引759行増え、32 Voiceを含むSynthesizerStateは27,128 bytes（19.17%）減った。主な追加は、定常区間をまとめる系列入口、設定変更時の準備、Envelopeの現在段の計算である。

[[logs/assets/optimization-12h-2026-11-04/O37-implementation-size-audit/implementation-size-audit.png|alt=最終4aa版の変更行とVoiceのState内訳]]

## 変更行数

行数はコメント・空行を含むGit差分の物理行数。`cfg(test)`の項目全体、`cfg_attr(test)`の属性行、`src/tests.rs`を回帰テストとして分離した。READMEは所在ディレクトリによらずREADMEへ分類した。

| 区分 | 追加 | 削除 | 差引 |
|---|---:|---:|---:|
| 製品コード | 1,075 | 316 | +759 |
| 回帰テスト | 711 | 52 | +659 |
| 標準ベンチマーク | 53 | 15 | +38 |
| README | 11 | 3 | +8 |
| 検証設定 | 2 | 2 | 0 |

| 製品の担当範囲 | 本体追加 | 本体削除 | 主な理由 |
|---|---:|---:|---|
| Voice | 286 | 56 | 設定ごとの準備失効、定常区間とPM系列の生成、完了後の無音区間の省略 |
| Synthesizer | 197 | 44 | 有効枠への設定配送、未使用枠の省略、系列加算 |
| Envelope | 172 | 38 | ノート通知、設定変更時の検証、絶対時刻から現在段だけを評価 |
| Oscillatorと波形表 | 119 | 60 | 準備と生成の分離、消音時の状態更新、表の参照保持 |
| Filter | 93 | 7 | 左右SSE2と出力種類の選択 |
| Distortion | 89 | 33 | Hard積分式、同一左右の共有、系列処理 |
| VSTパラメーターと処理 | 119 | 78 | キューの1回列挙、変更対象のbitmask、系列入口の利用 |

## Stateの増減

Rust 1.99.1、`x86_64-unknown-linux-gnu`で`size_of`と`align_of`を測った。下位コンポーネントを所有するStateには、その子のサイズが含まれるため、表全体を単純加算しない。

| State | main bytes | 変更後 bytes | 差引 | 内容 |
|---|---:|---:|---:|---|
| Oscillator | 1,144 | 856 | −288 | ADAA表の定義をコピーせず静的参照。通常表は番号から参照へ変更。設定キャッシュのOptionを有効範囲外の初期値へ変更 |
| Envelope | 128 | 136 | +8 | 2つの世代番号を通知bitへ置換。現在段・開始値・残りサンプル数を保持 |
| SVF単体 | 72 | 72 | 0 | 積分器2値と係数キャッシュ |
| Filter | 288 | 288 | 0 | 左右×2段。SSE2専用Stateを追加しない |
| Distortion | 64 | 64 | 0 | 過去2点とSoft原始関数の履歴 |
| Voice | 4,408 | 3,560 | −848 | 3発振器の縮小−864、2 Envelopeの増加+16。準備maskとレートは既存領域と置換・整列で収まる |
| Synthesizer | 141,536 | 114,408 | −27,128 | 32 Voiceで−27,136、未使用枠の上端で+8。要求Clipperの重複保持を削除 |

ADAAの`Bank`は80→32 bytes（−48）、通常波形の`Selection`は24→32 bytes（+8）。1発振器の7ユニゾンで合計−280 bytes、設定キャッシュの−8 bytesを合わせて−288 bytesとなる。表の内容は静的データを共有する。

削除した重複状態は、ADAAのテーブル記述の各ユニゾンへのコピー、Envelopeごとのノート・停止世代、Voiceの停止世代、`requested_processing`と`distortion.clipper`の二重保持である。`history_count`はADAAだけでなく通常生成にも使う`rendered_count`へまとめた。

`oscillators_prepared`は、各Voiceが設定変更を子へ反映したかを表す3bit。Oscillator内部の周波数・ユニゾンキャッシュは、再準備の際にどの計算と履歴を更新するかを判断する。両者の担当範囲は異なる。`used_voices`は発音数ではなく、一度でも割当を受けた範囲の上端であり、release後のフィルタ残響を省略しない。

## 呼出し境界と計算式

| 場所 | 監査結果 |
|---|---|
| [Oscillatorの帯域入口](https://github.com/predicatejp/integral-vsti/blob/4aa7f97eb39324644ef9dd13d0eba16ff00f8f51/src/oscillator.rs#L338) | 転送だけの形だが、Sine/Noiseの生成本体へ帯域ループを展開しないための`inline(never)`境界。消音時だけ迂回したO35もSineなどで悪化したため維持する |
| [Voiceの単発入口](https://github.com/predicatejp/integral-vsti/blob/4aa7f97eb39324644ef9dd13d0eba16ff00f8f51/src/voice.rs#L321) | 単発生成の大きい本体をSynthesizerへ重複展開しない。系列側は同じ`generate_one_sample`を準備済みとして使う。通常の単発／系列経路の数式を別実装へコピーしていない |
| [DistortionのADAA入口](https://github.com/predicatejp/integral-vsti/blob/4aa7f97eb39324644ef9dd13d0eba16ff00f8f51/src/distortion.rs#L85) | 単発は非inlineの境界、系列は型選択後に共通innerをinlineする。両方で同じADAA式と履歴更新を共有する |
| [Filterの出力選択](https://github.com/predicatejp/integral-vsti/blob/4aa7f97eb39324644ef9dd13d0eba16ff00f8f51/src/filter.rs#L308) | Low/High/Bandを段の外で選び、不要な出力計算を削除できるようconst値を渡す。SVFの式・Stateの所有はSVFに残る |
| [VoiceのPM系列](https://github.com/predicatejp/integral-vsti/blob/4aa7f97eb39324644ef9dd13d0eba16ff00f8f51/src/voice.rs#L357) | scalarと系列でCutoffのcent→Hz式とFilter接続が重複する。定常区間のEnvelope先行処理とOsc3→2→1の依存順を保つため、ループ構成は異なる。将来の式変更時は両入口の同期が必要 |
| [SVFの左右処理](https://github.com/predicatejp/integral-vsti/blob/4aa7f97eb39324644ef9dd13d0eba16ff00f8f51/src/filter.rs#L179) | scalar式とSSE2式の二つが存在する。既存の単体SVF入口と、左右の独立履歴を同時処理する実装として必要。新しい係数式は増やしていない |

既存の単体Oscillator/SVF入口はコンポーネント検証とベンチマークが使う。消音更新のテスト用入口は`cfg(test)`で限定されている。系列処理の作業配列は32要素の固定長で、Stateへ二重保持しない。標準ベンチマークのfallback traitは比較元に系列入口がない場合の測定用に置かれている。

Filterは4つのSVFそれぞれに係数キャッシュを持つが、Filter経由では先頭SVFだけが係数を準備する。そのため3枠分168 bytes/Voiceは未使用であり、将来の縮小候補になる。この構造はmainにもあり、今回の追加ではない。単体SVFの責務とバイパス時のリセット判定も関係するため、現在の統合差分へ単純なfield移動として追加しない。

## 契約とコメント

Stateはデータ保持のみで、処理は所有コンポーネントのメソッドにある。発振器の`prepare_sample`は検証済み入力と正の有限レート、`generate_prepared_sample`は準備した定常入力の維持と有限な位相変調を契約にする。VoiceはNote On・stop・レート・Phaseで全準備を、Waveform・Tune・Unison・Detuneで対象発振器を、Modの0跨ぎで受信側を失効させる。無効入力を扱う単体入口は検証後にこの内部入口へ進む。

新しいSSE2処理はx86_64の対応命令を使い、読書き先は左右の独立した2要素配列。VSTキューの借用は`process`内に限り、音声出力はホストが左右へ同じ領域を渡す場合も従来の逐次書込みを維持する。新しい系列入口にも動的確保・ロック・I/Oを加えていない。[O36の独立境界試験とMiri](Optimization-12h-O36-unused-voice-reset-2026-11-04)で、準備失効、停止消化、低水準読書きを確認している。

Voiceの系列入口は「区間先頭で必要な準備を済ませる」と説明されている。準備maskが有効なら区間先頭でも再準備を省く実装と一致する。

## 再生成

[集計・描画スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O37-implementation-size-audit/implementation-size-audit.py)へリポジトリ、比較元commit、対象commit、出力先を渡す。Gitに保存されたソースを一時ディレクトリへ展開し、終了時に消去する。Python・NumPy・Matplotlib・Git・Rustを使用する。

```sh
python implementation-size-audit.py REPOSITORY 27ecc45 4aa7f97 OUTPUT_DIRECTORY
```

[再現JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O37-implementation-size-audit/implementation-size-audit.json)に完全なcommit ID、コンパイラー、ファイル別の行数、Stateの各フィールドと変更、サイズ・整列を保存した。[生成表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O37-implementation-size-audit/implementation-size-tables.md.txt)も同時に更新する。最終commitを指定し直せば、行数・State・図を再生成できる。

構造体のサイズは4b版で実測した。最終4aa版にはR61の無音区間省略が加わるが、同じRust 1.99.1で全7 StateとBank・Selectionの宣言が一致することを[宣言の照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O37-implementation-size-audit/final4aa-build/layout-equivalence.json)で確認したため、サイズの実測値を引き継いだ。変更行数は4aa版で再集計した。
