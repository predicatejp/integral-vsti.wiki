# CI・GUI検証の調査記録（2026-11-13）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Validation) · [技術資料](Technical-Guide)

## 2026-11-13のCI検証修正

対象は[PR #99](https://github.com/predicatejp/integral-vsti/pull/99)、修正前のコミットは`f61751bf410460bdd7a598c72e8dea29cfc2b38d`、修正版は[`406e77f`](https://github.com/predicatejp/integral-vsti/commit/406e77f64946e2dab1eb61fac6ed8fd3a3c231b0)です。[手動実行43347859307](https://github.com/predicatejp/integral-vsti/actions/runs/43347859307)では次の3点が失敗しました。

| 対象 | ログ・原因 | 修正 |
| --- | --- | --- |
| ビルド情報 | Cargo 1.100.0で生成先の内部階層が変わり、固定globが0件になった | CargoのJSONメッセージ`build-script-executed.out_dir`から保存先を取得 |
| Miri | 35分で終了。Delayの全音価・複数レートの音声走査へ進んだ後に時間切れ | 未定義動作を検査する26ケースを専用スクリプトで選択。音声走査は通常のdebug/releaseで実行 |
| Windows GUI | 25分で終了。保存された画像から1回目の開閉・ノブ検証までの進行を確認 | 画像保存時のGetPixelを853,216回呼ぶ方式を、BitBltによる一括取得へ変更 |

Cargoの内部生成先は安定APIではないため、[CargoのJSONメッセージ](https://doc.rust-lang.org/cargo/reference/external-tools.html#build-script-output)を利用します。[生成先の構造](https://github.com/rust-lang/cargo/blob/master/doc/book/src/reference/build-cache.md)にも1.100.0での変更が記されています。

画像は`CreateDIBSection`で32 bit・上から下のDIBを確保し、`BitBlt`・`GdiFlush`後にRGBへ変換します。ビットマップの選択を元へ戻してからbitmap/DCを解放します。[Microsoftの画像取得手順](https://learn.microsoft.com/en-us/windows/win32/gdi/capturing-an-image)、[CreateDIBSectionの同期要件](https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-createdibsection)を参照してください。

### ローカル検証

Linux x86_64、Cargo 1.95.0 / 1.99.1 / nightly-2026-10-18（1.101.0-nightly）でビルド情報テストを実行し、すべて成功しました。コミット変更、キャッシュ、正式版・開発版の切替、dirty判定、Gitのないソースからの出典指定を検査しています。

Miriの負荷切り分けでは、Delayを1つ準備して不正テンポとバッファ上限を確認する単独テストを実行しました。Miriのテストハーネスが表示する時間は仮想時計の値なので、実時間と区別します。下表の実時間はログの作成から最終書き込みまでで、コンパイルも含みます。

| 単独テストの設定 | Miriの表示時間 | 実時間 |
| --- | ---: | ---: |
| debug | 91.88 s | 31.14 s |
| release | 91.89 s | 31.04 s |
| `-Zmir-opt-level=4` | 91.91 s | 21.80 s |

最後の実行はコンパイル済みの状態です。Miriは最適化指定を無視する旨を出力するため、この表を最適化の効果とは扱いません。サンプル処理だけでなく、大容量バッファの要素ごとの初期化も時間を消費します。テスト範囲の分担を明示し、Miriのメモリ検査オプションは維持しました。

Windowsの画像保存は、LLVM 19.1.7・Windows SDK 10.0.26100でABIテスト全体をクロスコンパイルしました。変更した画面保存関数はWine 8.0と1920×1080のXvfbで実行し、1172×728の4色画像の全853,216画素がGetPixelの値と一致しました。10回保存後のGDIオブジェクト数も保存前と一致しました。Wine上の10回の平均保存時間は旧方式58.4694 ms、一括取得32.9064 msでした。これはWineのGDIウィンドウでの測定であり、Windowsランナー上のOpenGL画面の時間を表すものではありません。

通常のdebug/releaseテストはそれぞれ156件成功、rustfmt・Clippy・ドキュメントの警告検査・actionlint・差分検査とLinuxのABI/GUI検証も成功しました。

修正後のMiriは26件すべて成功しました。ログ作成〜終了の実時間は460.89秒（約7分41秒）、Miriのテストハーネスの仮想時計による表示は1332.92秒です。

### Windows GUIの再入回数

コミット`406e77f`の[手動実行43355830737](https://github.com/predicatejp/integral-vsti/actions/runs/43355830737)では、Windows GUI検証の最後に`GuiReentry::injections == 228`が失敗しました。ノブ追加後の対象は116個で、2回の表示を通した再入検査は232回です。期待値が114個×2回のまま残っていました。Linux/Windowsのビルド・テスト、静的解析、Miri、LinuxのABI・GUI・Validator、カバレッジ、依存関係監査は成功しました。

[`9a81437`](https://github.com/predicatejp/integral-vsti/commit/9a81437d5dba7914cffa55063e48e2611aed61fa)では固定総数を廃止し、各ノブの押下前後で再入回数がちょうど1増えたことを検査します。ノブ数の変更に追従しつつ、再入の欠落・重複を操作単位で検出します。描画中にホストの編集通知を呼ばない既存の検査も継続します。

最終差分に対してLinuxのABI・GUI検証とWindows MSVC向けABIテストのクロスコンパイルに成功しました。Windows実行を試したWine 8.0環境は`bcryptprimitives.dll`を提供せず、プラグインのロード時にエラー126となりました。Windowsでの実行結果は上記のGitHub Actionsログ、ローカルのWindows確認はコンパイル結果として区別します。


### PR検証の3分制限とドロップダウン待機

以下の調査記録は各コミット当時の設定と測定結果です。現在の実行時間の方針は[Rust CI](Development#rust-ci)を参照してください。

修正: [`a2e3508`](https://github.com/predicatejp/integral-vsti/commit/a2e3508)。

[実行43360075459](https://github.com/predicatejp/integral-vsti/actions/runs/43360075459)のWindows ABI・GUI検証は成功しました。Linux GUIはドロップダウンの選択通知待ちで停止しました。メニューを開く入力から選択までの待機が固定100 msだったため、描画を180 ms遅らせた一時的な検証用ビルドで、同じ通知待ちの失敗を再現しました。修正では開状態の描画、項目のホバー表示、選択通知、閉状態の描画を順に待ちます。失敗ログには選択欄の番号・項目・待機段階を記録します。

同実行の実時間は次の通りです。

| 検査 | ジョブ全体 | 主な処理 |
| --- | ---: | ---: |
| Miri | 18分05秒 | Miri検証17分23秒 |
| Windows ABI・GUI・Validator | 11分21秒 | ABI・GUI等のステップ8分35秒 |
| 通常Rustテスト（最長のWindows MSRV） | 2分15秒 | debug/releaseのテストとビルド |
| Format・Clippy・docs | 1分23秒 | Clippy60秒 |
| Coverage | 2分42秒 | ツール導入62秒、計測78秒 |
| Dependency audit | 2分23秒 | ツール導入125秒、監査2秒 |

MiriとABI・GUI・Validatorは通常CIから除外し、VST3ジョブはバンドル生成へ縮小します。通常のRustテスト・静的解析・監査・カバレッジを維持し、検証ツールをキャッシュします。各ジョブの3分上限に加え、全体の180秒超過も合格にしません。上表は変更前の実測であり、短縮後のCI実測値とは区別します。

ローカルでは結果集約の実際のシェル処理を、GitHub APIだけ代替した環境で実行しました。全件成功・179秒は成功、181秒・失敗・キャンセル・スキップは失敗になることを確認しました。actionlint、差分検査、Linuxのバンドル生成、Windows用ABIテストのコンパイルも成功しました。

最終実装のLinux ABI・GUI全体検証は約160秒で成功しました（実行ログの作成から最終出力までの実時間）。通常速度の選択欄専用試験では、上向きに開くリストを含む全選択欄を2回の表示にわたって検査しました。

描画を毎回180 ms遅らせた最終試験は、全選択欄を1回表示分ずつ検証する構成で約95秒で成功しました。2回表示をまとめた同条件の試験は175秒の実行上限に達したため、1回表示分へ分割しています。一時的な遅延挿入と選択欄専用の実験プログラムは恒久コードへ追加しません。


### CIツールの初回コンパイルを廃止

修正: [`2cfbd17`](https://github.com/predicatejp/integral-vsti/commit/2cfbd17)。

[実行43371582742](https://github.com/predicatejp/integral-vsti/actions/runs/43371582742)では、監査・カバレッジのツールキャッシュがない状態でコンパイルが発生しました。`cargo-deny`の導入は167秒、`cargo-llvm-cov`の導入は65秒でした。Coverageの計測自体は95秒で成功しましたが、ジョブ全体が3分へ達し、監査・カバレッジとも時間切れになりました。

Linuxでは公式リリースのビルド済みバイナリを導入します。同じ固定バージョンを使い、アーカイブのSHA-256を照合してから単一の実行ファイルを取り出します。短いダウンロードで毎回再現できるため、この2ツールのActionsキャッシュを不要にしました。

| ツール | 公式配布元 | 固定SHA-256 |
| --- | --- | --- |
| cargo-deny 0.20.2 / Linux x86_64 musl | [リリース](https://github.com/EmbarkStudios/cargo-deny/releases/tag/0.20.2) | `9f12ed4c49936e09b48bf862b595cde2fe64fcbd9d74dfacac6131ca824c8d5f` |
| cargo-llvm-cov 0.9.1 / Linux x86_64 musl | [リリース](https://github.com/taiki-e/cargo-llvm-cov/releases/tag/v0.9.1) | `3fca950394a3c49457657c158b1619cec8dfd2647ae5b48746734c0ab969a522` |

ローカルLinuxの空のインストール先で、実際のダウンロード・SHA-256検証・導入・バージョン表示を確認しました。LLVMツールは導入済みです。

| 処理 | 実時間 | 結果 |
| --- | ---: | --- |
| cargo-denyの導入 | 0.607秒 | 0.20.2 |
| cargo-llvm-covの導入 | 0.370秒 | 0.9.1 |
| 導入したcargo-denyで依存監査 | 0.965秒 | advisories / bans / licenses / sourcesの全項目が成功 |
| 導入したcargo-llvm-covで計測 | 17.660秒 | 156テスト成功、LCOV生成 |

監査・計測では取得済みCargo依存を利用し、計測先のビルド出力は空から作成しました。この表はローカル実測であり、GitHubランナーの実行時間とは区別します。SHA-256を不正な値へ差し替えた検査では、導入が失敗し、既存の実行ファイルが保持され、一時ファイルが削除されることを確認しました。`sh -n`、actionlint、差分検査も成功しました。


## 2026-11-13: キャッシュがないPRのCI時間切れ

対象はmain `585d225ef969e28dc03517d299d23630f8b15c48` のワークフローと、URL変更PR #98の先頭 `b79fd7d874b16b1267af5266a9c1c7665910da7e`。
[GitHub Actions実行43379621411](https://github.com/predicatejp/integral-vsti/actions/runs/43379621411)では、テスト4ジョブとWindowsバンドルが3分制限でキャンセルされた。静的解析・監査・Coverage・Linuxバンドルは成功した。

改善対象は、キャッシュがない状態で複数のコンパイルを直列に実行する時間である。全テスト／バンドルジョブでキャッシュが見つからなかった。GitHubのキャッシュはブランチ単位でアクセスが制限されるため、別PRで作ったキャッシュが新しいPRでも利用できるとは限らない。

| CIログの観測 | 時間／結果 |
| --- | --- |
| Linux stableのdebugビルド | 約63秒 |
| 同debugテスト | 156件成功、30.63秒 |
| 同releaseテスト | debug完了後に開始し、実行中にジョブの3分制限へ到達 |
| WindowsバンドルのClippy | 約75秒。その後にreleaseビルドを開始して時間切れ |
| Windows stableテストの依存ダウンロード | 最初から最後の取得ログまで約56秒。debugビルド途中で時間切れ |
| Linuxバンドル | releaseビルド約130秒、ジョブ全体約167秒で成功 |

[修正PR #100](https://github.com/predicatejp/integral-vsti/pull/100)（`f68752a5b787cabbf249cc73b1f778576dfbef67`）はtest/releaseの並列化、Windows Clippyの独立、テスト用デバッグ情報の省略、製品releaseビルドのバンドルジョブへの集約とする。テストのプロファイルごとにキャッシュキーを分ける。3分の各ジョブ上限と、全体180秒を超えた場合の不合格判定を維持する。

### ローカル検証

Linux x86_64、Intel Core i9-14900K。各実行を`taskset`で2論理CPUへ制限し、`CARGO_BUILD_JOBS=2`・`CARGO_INCREMENTAL=0`を指定した。実行ごとに空のtargetディレクトリを使用し、依存ライブラリも再コンパイルした。取得済みCargoレジストリと導入済みRustを使用する。各行の独立ジョブを同時実行し、以下は各コマンド開始から完了までの実時間である。

| ローカル検証 | Rust | 実時間 | 結果 |
| --- | --- | ---: | --- |
| Linux test | 1.100.0 | 33.648秒 | 156件成功 |
| Linux release | 1.100.0 | 76.176秒 | 156件成功 |
| Linux test | 1.95.0（MSRV） | 36.563秒 | 156件成功 |
| Linux release | 1.95.0（MSRV） | 86.280秒 | 156件成功 |
| Windows MSVC testのクロスビルド | 1.100.0 | 22.920秒 | `cargo test --no-run`成功 |
| Windows MSVC releaseのクロスビルド | 1.100.0 | 63.760秒 | `cargo test --no-run`成功 |
| Linux静的解析一式 | 1.100.0 | 27.143秒 | build-metadata.py・fmt・Clippy・doc成功 |
| WindowsターゲットのClippy | 1.100.0 | 25.267秒 | 警告をエラー扱いとして成功 |
| Linuxバンドル | 1.100.0 | 79.038秒 | releaseビルド・ライセンス同梱・ZIP生成成功 |

初期調査に使用したRust 1.99.1でも、Linux test/releaseは31.906／72.795秒で各156件成功、Windows向けtest/releaseクロスビルドは21.664／61.054秒で成功した。CIが1.100.0へ更新されていたため、上表はCIと同じRust版で測定し直した値を示す。

ローカル値はコンパイル処理の所要時間であり、GitHubランナーの割当・チェックアウト・ツール導入・ネットワーク転送・成果物保存・結果集約を含むCI全体の時間とは区別する。Windowsの値はLinux上でLLVM lld-linkを使ったクロスビルド時間であり、Windowsでのテスト実行時間ではない。ワークフローの構文はactionlintと`git diff --check`で検証した。

出典: [Cargoのprofile設定](https://doc.rust-lang.org/cargo/reference/profiles.html)、[GitHub Actionsのキャッシュアクセス範囲](https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching#restrictions-for-accessing-a-cache)。


## 2026-11-13: 通常検証とバンドル生成の分離

[PR #100](https://github.com/predicatejp/integral-vsti/pull/100)の修正版: `60fbfbad1a2d41f89c3a268cd2987e0a96427ca9`。

対象はPR #100の`f68752a5b787cabbf249cc73b1f778576dfbef67`。[CI実行43386597477](https://github.com/predicatejp/integral-vsti/actions/runs/43386597477)では、Windowsのreleaseテスト2組と配布バンドルが時間切れになった。他の検証ジョブは成功した。

| GitHub上のジョブ | 結果 | ジョブ所要時間 |
| --- | --- | ---: |
| Windows stable test | 156件成功 | 156秒 |
| Windows MSRV test | 156件成功 | 158秒 |
| Linux stable release | 156件成功 | 167秒 |
| Linux MSRV release | 156件成功 | 152秒 |
| Linuxバンドル | 成功 | 109秒 |
| Windows releaseテスト2組・バンドル | 3分制限でキャンセル | 約191〜192秒（終了処理込み） |

Windowsではreleaseの依存コンパイルだけで大半の時間を消費した。バンドルはepaint／windowsクレートのコンパイル段階、MSRV releaseテストはepaintの段階、stable releaseテストはIntegralを含む最終コンパイル段階で停止している。Linux上でのWindowsクロスコンパイル時間は、Windowsランナーの時間の見積もりには不足していた。

通常CIはLinux・Windowsのtestプロファイルで全156ケースをMSRV／stableそれぞれ実行し、最適化時の追加検査をLinuxへ集約する。PR対象の確認と検証を同時に開始し、直列の開始待ちを除く。最終判定は全検証とPR対象の確認を必須とし、180秒上限を維持する。

配布バンドルは独立した手動ワークフロー`VST3 Build`へ移す。必要なときだけ実行し、通常CIから呼び出さず、マージ条件の`CI result`へ結果を混ぜない。生成ジョブには各10分を確保する。生成対象の照合、コミットID・版情報・ライセンス同梱、Windows CRT依存の検査、ZIPの配布形式を引き継ぐ。

ローカル検証では、両ワークフローのactionlint、ビルド情報テスト、起動条件・依存関係・バンドル側の読み取り権限を確認した。両ワークフローの対象照合について、正常なPR・main・タグを受理し、終了済みPR・別base・古いhead・別ブランチ・fork・不正PR番号・PR番号なしの作業ブランチを拒否する10条件が成功した。

Rust 1.99.1のLinuxローカル検証でも、`CARGO_PROFILE_DEV_DEBUG=0`・`CARGO_PROFILE_TEST_DEBUG=0`を指定したtestプロファイルの156ケースがすべて成功した。


## 2026-11-13: walltime制限の撤廃

[PR #100](https://github.com/predicatejp/integral-vsti/pull/100)、`d379114822d7a2ac68be105c94c4689ff56e4edb`。

実行時間の短縮を継続しつつ、合否は検証結果で判定する。CI全体の180秒超過による失敗判定、Rust CIとVST3 Buildの明示的なジョブタイムアウトを削除する。経過時間取得のAPI呼出しと、そのための`actions: read`権限も削除する。

ローカルでは両ワークフローのactionlint、合否集約・status通知の11条件が成功した。検証失敗・キャンセル・スキップと通知失敗を不合格とし、全成功を経過時間に依存せず合格とすることを確認した。


## Note操作の検証

[ソース `2154aad`](https://github.com/predicatejp/integral-vsti/tree/2154aad)で、Portamentoとピッチベンド幅の追加を検証しました（2026-11-13）。

- LinuxのRust stable 1.99.1とMSRV 1.95.0で各160テスト成功。Clippy、Windows x86_64 MSVCターゲットのコンパイル検査も成功。
- 44.1／48／96 kHzで移行時間とcent上の音高推移を確認。移行中の再発音、release中と無音からの発音、Polyphony切替、ベンド幅0、3発振器のTuneとベンドの組合せを検証。
- Unison=7、Detune=25cent、位相変調・LPFを使い、1／3／32／65／512サンプルの系列処理を単サンプル処理と比較。参照RMSに対する誤差RMSが−80 dB以下となる条件を通過。
- SDKのC++インターフェースから100インスタンスを検証。IMidiMappingの識別子・参照カウント・バスとチャンネル・割当を照合し、float32/64でベンドの変更時刻、補間、末尾値の保持、停止中の0サンプル入力を実音と照合。音色を保存しても受信ベンド位置が混入しないことを確認。
- 実GUIの134コントロールを操作し、VST3編集通知、整数tick、保存、フォーカス、再表示を確認。描画画像は[音源資料](Instrument-Reference#gui)に掲載。
- 標準性能スイートの22ケースを48 kHz・256サンプル・音声4秒分で実行し、有限値と発音／無音の検査を通過。

配置・描画は[ソース `213ac97`](https://github.com/predicatejp/integral-vsti/tree/213ac97)で確認しました。中央列を422.4px幅へ広げ、Note・Amp・Filterを縦に配置し、AmpのA/H/D/S/R/Sensを横一列に揃えています。上部バーはVol → Pan → Limiter → Resetの順とし、LimiterをOn／OffのプッシュスイッチとしてResetの隣に配置しました。LimiterとResetは76.8×38.4px、両メーターは14.4px高とし、VolとPanの名前をノブの左へ表示しています。ラベルの基準は実際のガイド・目盛りの左端とし、両ノブの操作領域とLimiterの間に19.2pxの間隔を取ります。画面は1076×768pxです。

ローカルのRust 163テスト・fmt・Clippy、公式SDKによる100インスタンスのABI検証が成功しました。実ウィンドウでは全134コントロールの操作、Limiterの短いクリック・1 px移動・1秒長押し・16 px移動・外側でのキャンセル・ホスト更新・標準編集通知、Reset、上部で下側へ切り替わる全ノブのオーバーレイ境界、保存復元、画面の再表示を確認しました。通常画面・選択状態・操作中の描画は[音源資料](Instrument-Reference#gui)に掲載しています。

目盛りは全118ノブで実単位との往復換算・端点・順序・中立値・6 px以上の間隔を検証しました。全ノブの整数tickの単調増加と初期値の再現、対数ノブの対応点の一致と連続値からの最近傍tick表示も検査しました。[現在の全設定](Knob-Settings)を参照してください。吸着位置は描画と共通の定義を参照し、既定の吸着対象、全tickの双方向操作、80 px区間への進入・反転・脱出を検査しています。

## カーソル復帰待機の再現試験

ノブの移動テストは、プラグインがカーソルを元の位置へ戻したことを確認してから次の移動を送ります。固定時間の待機だけでは、処理が遅れた際に次の移動が先行し、31 px＋1 pxの操作が1 pxとして読まれて編集通知を待ち続ける場合があります。

ローカルの再現試験では、Delay Timeの初期位置でマウス移動の処理に200 msの遅延を加えて確認しました。

| テスト側の待機条件 | 結果 |
| --- | --- |
| 100 msの固定待機 | 最初の1段で編集通知が届かず、CIと同じ`time knob step`のタイムアウト |
| カーソルの復帰を確認 | 全14音価の上下操作を含むGUI・ABI検証に成功 |
