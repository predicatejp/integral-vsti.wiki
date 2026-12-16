# Integralのビルド・検証・開発

[Integral Wiki](Home) · [README](https://github.com/predicatejp/integral-vsti/blob/main/README.md)

ビルド、検証、配布、開発フローの手順をまとめています。ツールの固定版は[`scripts/ci-versions.sh`](https://github.com/predicatejp/integral-vsti/blob/main/scripts/ci-versions.sh)、起動条件は[ワークフロー](https://github.com/predicatejp/integral-vsti/tree/main/.github/workflows)を参照してください。

バージョン表示・タグ起動のリリース・Node.js 24対応Actionsは、[PR #109](https://github.com/predicatejp/integral-vsti/pull/109)の内容です。利用するリビジョンへの統合状況を確認してください。

- [ビルド](#ビルド)
- [バージョン情報](#バージョン情報)
- [生成物と実験記録の保管](#生成物と実験記録の保管)
- [GUI素材と描画](#gui素材と描画)
- [検証](#検証)
- [PRのテスト用ZIP](#prのテスト用zip)
- [リリース](#リリース)
- [開発フロー](#開発フロー)
- [Rust CI](#rust-ci)
- [構成](#構成)

## ビルド

実行環境はAVX2・FMA3対応のx86_64 CPUと、XMM/YMM状態を保存・復元するOSを必要とします。Linux GNU版・Windows MSVC版とも、`.cargo/config.toml`で`+avx2,+fma`を有効にします。VST3のモジュール開始とFactory取得では、通常のRustコードへ入る前にCPUIDとXGETBVで検証し、非対応環境を拒否します。

Rust 1.95以上が必要です。LinuxではCリンカー、WindowsではVisual Studio Build Toolsの
「C++によるデスクトップ開発」とWindows SDKを導入してください。
GUIの依存クレートはCargoがcrates.ioから取得し、バージョンはCargo.lockで固定します。
LinuxでのGUI実行にはX11、libxkbcommon-x11、OpenGL/EGLのランタイムが必要です。
プラグイン本体のビルドにVST3 SDKは不要です。バンドル・ZIP生成にはPython 3とGitも使用します。

Linux:

```sh
sh scripts/build-vst3.sh
```

Windows（PowerShell）:

```powershell
rustup target add x86_64-pc-windows-msvc
python scripts/build-vst3.py
```

LinuxからWindows版を生成する場合:

LLVMの`clang-cl`と`lld-link`をPATHへ追加し、[cargo-xwin](https://github.com/rust-cross/cargo-xwin)を導入します。
確認した構成はcargo-xwin 0.23.1、LLVM 19.1.7、Windows SDK 10.0.26100、MSVC CRT 14.44.35220です。
cargo-xwinはMIT、LLVMはApache-2.0 WITH LLVM-exceptionで提供されています。
SDK・CRTはcargo-xwinがMicrosoftの配布元から取得・キャッシュし、[Microsoftのライセンス](https://go.microsoft.com/fwlink/?LinkId=2086102)が適用されます。

```sh
cargo install --locked cargo-xwin --version 0.23.1
rustup target add x86_64-pc-windows-msvc
python3 scripts/build-vst3.py --target x86_64-pc-windows-msvc
```

LinuxからWindowsターゲットを指定した場合、スクリプトは`cargo xwin build`でビルドし、
通常のWindowsビルドと同じ配置・バージョン情報・ライセンス通知を持つZIPを生成します。
`--target`を省略すると実行環境向けにビルドします。

生成物（Linux）:

```text
target/vst3/Integral.vst3/
└── Contents/
    ├── x86_64-linux/
    │   └── Integral.so
    └── Resources/
        ├── build-info.json
        └── Licenses/
            ├── LICENSE
            ├── COPYRIGHT
            ├── THIRD_PARTY_NOTICES.txt
            └── dependencies/  # 依存ライブラリ・付属フォントの通知とindex.json
```

Windowsではバイナリの位置が `Contents/x86_64-win/Integral.vst3` になります。
`target/dist/` にもバンドル全体を含むZIPを生成します。Windows版はCRTを静的リンクします。

ビルドスクリプトは最適化ビルドを行い、ホストが読み込めるバンドルを作成します。
開発用の共有ライブラリだけが必要な場合は `cargo build --locked` を使用します。

## バージョン情報

ホストへ返す `PClassInfo2.version` は次の形式です。

- 開発版は Git の HEAD から `dev-<40桁のコミットID>` を生成します。
- 正式版はリリースタグの先頭の `v` を除いた値を使います。たとえば `v1.2.3` なら `1.2.3` です。

Integral の `Cargo.toml` では `[package]` の `version` を省略します。Cargo が `Cargo.lock` に記録する `0.0.0` は内部用です。
タグを指定しないビルドは `cargo build --release` でも開発版になります。
リリースタグで起動した VST3 Build は、タグ名を `INTEGRAL_RELEASE_VERSION` に渡します。
先頭の `v` を除いた値が Semantic Versioning の形式に合わない場合や、Git の作業ツリーに変更がある場合はビルドが失敗します。

GUI のロゴ右側にはタグ名をそのまま表示します。タグ名が未指定または空の場合は `dev` です。
build.rsが`INTEGRAL_DISPLAY_VERSION`へ埋め込み、環境変数の変更時にはCargoが表示文字列を更新します。

`Contents/Resources/build-info.json` にホスト向けの`version`、GUI用の`display_version`、完全なコミットID、変更の有無、ターゲットを記録します。
ローカルの未コミット変更は `dirty: true` で識別し、CIでは変更のないチェックアウトだけを配布します。
Git情報のないソースからビルドする場合は、出典の完全なIDを `INTEGRAL_COMMIT` に指定してください。
Gitチェックアウトでこの値を指定した場合、HEADとの不一致は拒否します。

## 生成物と実験記録の保管

ビルド・検証の生成物は`target/`以下へ出力します。配布ZIPにはライセンス通知とビルド情報を含めます。
公開Wikiの現行資料は`docs/`、過去の実験・障害調査は`logs/`で管理します。[保存構成と再現方法](Logs)を参照してください。
比較記録には対象コミット、環境、条件、測定値、統計量を記載し、現在の製品仕様と区別します。新たな大容量音声や配布バイナリはWikiへ追加せず、適切な成果物保存先から参照します。

## GUI素材と描画

[金属パネルGUIの外観・実装・測定](UI-Metal-Panel)を参照してください。素材の生成プログラムは`scripts/textures/`、生成済みPNGとRGB/RGBAデータは`src/editor/`で管理します。プラグインは生成済みデータを埋め込みます。

リポジトリのルートで次のコマンドを実行すると、金属板・ロゴ・ノブ・LCD・ラバーボタンを再生成します。

```sh
python3 scripts/textures/generate-panel.py
python3 scripts/textures/generate-logo.py
python3 scripts/textures/generate-knob.py
python3 scripts/textures/generate-lcd.py
python3 scripts/textures/generate-button.py
```

生成器はPython標準ライブラリを使い、SVGロゴのラスタライズ時だけImageMagickの`convert`を呼び出します。GUIの描画にはegui・egui_glow・baseviewを使います。LCDとボタンは96×40px、外周12pxを固定した9分割伸縮とし、ノブとロゴは物理ピクセル等倍で表示します。

描画は背景と前景の2枚の固定面へ分けます。背景には金属板・ロゴ・彫り込み線・ノブ本体・目盛り・ラベル、前景にはOff表示の50%合成・LCD・ボタン・メーターの消灯面を保持します。配置・エフェクト種類・Off状態・フォント画像の大きさが変わると固定面を更新します。ノブの針と発光弧は整数tick・位置・表示倍率ごとにメッシュを再利用し、選択値・メーターの点灯・押下表示・操作中のオーバーレイを動的に重ねます。

固定面は同じOpenGLコンテキスト内のFBOでRGBA8画像へ描き、画像を再利用します。FBOを利用できない場合は同じ位置へ固定メッシュを描きます。GL資源の作成・更新・解放はUIスレッドで専用コンテキストを有効にした範囲へ限定し、FBOの描画先を戻してから画面へ描画します。Windowsでは処理後にホストのコンテキストを復元し、画面を閉じる際はFBO、Painterが所有する画像の順に解放します。

Windowsの空矩形更新への対処は[PR #111](https://github.com/predicatejp/integral-vsti/pull/111)で導入しています。Integralの子ウィンドウで既存の`WM_PAINT`処理後も「更新あり・空矩形」が残る場合、`BeginPaint` / `EndPaint`で要求を完了させます。非空の更新領域は次の描画へ残し、subclassはウィンドウ破棄とEditorの解放時に解除します。[原因と検証条件](Windows-Empty-Paint-2026-11-17)はGUIログを参照してください。

## 検証

Rust側のレイアウト・識別子・参照管理のテストと静的解析:

```sh
rustup component add rustfmt clippy
cargo fmt --check
cargo test --locked
cargo clippy --locked --all-targets -- -D warnings
```

ABIを変更した場合は、公式VST3 SDKのヘッダを用いる検証も実施します。
[公式VST3開発ドキュメント](https://steinbergmedia.github.io/vst3_dev_portal/) からSDKの取得方法を確認し、
`pluginterfaces` を含む展開先を指定してください。C++17対応コンパイラーも必要です。

```sh
export VST3_SDK_DIR=/path/to/vst3-sdk
sh scripts/check-abi.sh
```

Windowsでは「x64 Native Tools Command Prompt for VS」から次を実行します。

```bat
set VST3_SDK_DIR=C:\path\to\vst3-sdk
python scripts/check-abi.py
```

LinuxのGUI検証には入力注入用の`libXtst.so.6`とカーソル検証用の`libXfixes.so.3`も必要です。
GUIの表示・クリックも検証する場合は `python scripts/check-abi.py --gui` を使用します。
LinuxではABIテストのコンパイルに `libx11-dev` が必要です。画面のない環境では次のように実行できます。

```sh
sudo apt-get install libx11-dev libxtst6 libxfixes3 libxkbcommon-x11-0 libgl1-mesa-dri libegl1 xvfb xauth
LIBGL_ALWAYS_SOFTWARE=1 xvfb-run -a -s "-screen 0 1920x1080x24" python3 scripts/check-abi.py --gui
```

WindowsのGUI検証にはOpenGL対応ドライバーが必要です。ソフトウェア描画では固定版のMesaをABIテスト実行ファイルの隣に配置します。
GUIテストは表示・クリック・ノブの上下ドラッグ・カーソルの非表示と復帰・UIスレッドでの標準編集通知・保存復元・フォーカス喪失・操作中の終了と再表示を確認します。

GUI全体（1076×768 px）を画面内に収めるため、GUI検証はLinux・Windowsとも1920×1080 pxで実行します。Windowsでは検証前にPowerShellで次を実行します。

```powershell
Set-DisplayResolution -Width 1920 -Height 1080 -Force
Get-DisplayResolution
```

Windowsの色検査に用いる[GetPixel](https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-getpixel)は、クリッピング範囲外で`CLR_INVALID`を返します。[GitHubのWindowsランナーにおける解像度設定](https://github.com/actions/runner-images/issues/2935)と[Set-DisplayResolution](https://learn.microsoft.com/en-us/powershell/module/servercore/set-displayresolution)を参照してください。

GUIテストは描画状態・カーソル復帰・編集通知を確認して次の操作へ進みます。

この検証はSDKのインターフェースで共有ライブラリをロードし、バージョン・ID・戻り値、100回のインスタンス生成・解放、
複数のブロック長、32/64ビットの発音・消音、音程変更・再発音での位相継承、
イベントのサンプル位置とノート照合、バッファ境界、同一バッファを指す出力、停止・再開とフラッシュを確認します。
パラメーターの列挙・表示・値変換、変更時刻と位相を含む実際の出力サンプル、
停止中のパラメーターフラッシュ、IBStreamの部分読み書き・保存復元・不正データの拒否も検査します。
音声テストは44.1 / 48 / 96 kHzとリアルタイム・プリフェッチ・オフラインモードを含みます。
検証用C++コードはプラグインにリンクされません。

公式Validatorのビルド・実行には、完全なVST3 SDKとCMake 3.25以上が必要です。

```sh
cmake -S "$VST3_SDK_DIR" -B target/vst3-sdk \
    -DCMAKE_BUILD_TYPE=Release \
    -DSMTG_ENABLE_VSTGUI_SUPPORT=OFF \
    -DSMTG_ENABLE_VST3_PLUGIN_EXAMPLES=OFF \
    -DSMTG_ENABLE_VST3_HOSTING_EXAMPLES=OFF \
    -DSMTG_CREATE_PLUGIN_LINK=OFF
cmake --build target/vst3-sdk --config Release --target validator --parallel 4
sh scripts/build-vst3.sh
target/vst3-sdk/bin/Release/validator target/vst3/Integral.vst3
```

Linuxでの確認済み環境: Linux x86_64、Rust 1.95.0 / 1.99.1、GCC 12.2、VST3 SDK 3.8.1
（インターフェース定義も3.8.1）。Rustテスト、ABI検証、Validatorが成功しています。
参照した公式SDKヘッダのライセンスはMITです。出典とライセンス全文は [THIRD_PARTY_NOTICES.txt](https://github.com/predicatejp/integral-vsti/blob/main/THIRD_PARTY_NOTICES.txt) を参照してください。
FL Studioで発音とGUI操作の動作報告があります。
GUIの自動検証にはLinuxのXvfbとMesaを使用します。
演奏・オートメーション57ケースとVST3処理5ケースに加え、[4c7a8a3](https://github.com/predicatejp/integral-vsti/commit/4c7a8a3972a3820053412d64dede27660905a35d) ではMaster音量単独とFX・EQ同時操作の連続補間2ケースをVST3処理で測定できます。VST3のイベントと変更キューの処理に絞るには `--case vst3-` を指定します。

[mNRT対応版](https://github.com/predicatejp/integral-vsti/blob/02a1a94b2a971093b8865e0db64f12d75717f9f6/scripts/bench-standard.py)では、ステレオ1サンプル当たりの平均処理時間（秒）にサンプリング周波数（Hz）を掛けた値をNRT（normalized response time）とし、1000倍したmNRTで集計します。変更前後で1回でも1000 mNRTを超えると不合格です。[測定例](Postmix-Automation-2026-12-15#測定結果)では全実行の最大値と各ケースの平均差を確認できます。

検証用Python環境を準備し、`scripts/bench-standard.py --before <変更前worktree> --after <変更後worktree>`で実行します。ビルドは比較する各ツリーのCPU命令設定を使用し、借用型へのAPI差だけを同一ハーネスへ適応します。実際のハーネスと設定は測定情報へ記録します。無作為化ブロックによる対応比較・統計検定とDSP単体の測定手順は[benchmarks/README.md](https://github.com/predicatejp/integral-vsti/blob/main/benchmarks/README.md)、比較実験の結果は[Wiki](https://github.com/predicatejp/integral-vsti/wiki)にまとめています。

## PRのテスト用ZIP

配布バンドルが必要な場合だけ、[VST3 Build](https://github.com/predicatejp/integral-vsti/actions/workflows/vst3.yml)を手動起動し、PRの先頭ブランチとPR番号を指定します。Linux版とWindows版をビルドし、ライセンス通知とビルド情報を含むバンドルをGitHub ActionsのArtifactsへ保存します。実行サマリーのダウンロードリンクまたはArtifactsからZIPを取得してください。保持期間は14日です。

`VST3 Build`は通常の`Rust CI`と独立しています。PR検証からは起動せず、バンドル生成の成否をマージ条件に使用しません。PRのbase・先頭コミット・ブランチは生成前に照合します。

例: `Integral-windows-x86_64-pr2-<40桁のコミットID>.zip`

PRでは先頭コミットを明示的にチェックアウトします。ZIP名・プラグインの開発版バージョン・
`build-info.json` は同じコミットを指します。ZIPを展開すると `Integral.vst3` が得られます。
ダウンロードにはGitHubへのログインとリポジトリの読み取り権限が必要です。

## リリース

リリース対象の `main` のコミットに `v` とバージョン番号を組み合わせたタグを付けて push します。
版を更新するためのコミットは不要です。次の例では `v1.2.3` を公開します。

```sh
git fetch origin main
git tag v1.2.3 origin/main
git push origin refs/tags/v1.2.3
```

[VST3 Build](https://github.com/predicatejp/integral-vsti/actions/workflows/vst3.yml)がタグのコミットをチェックアウトし、
Linux x86_64とWindows x86_64の配布ZIPを生成します。両方のビルドが成功し、ZIPが2つ揃った後にGitHub Releaseを公開します。
ReleaseのタイトルとGUIの表示はタグ名とし、ホスト向けバージョンは先頭の`v`を除いたSemantic Versioningです。
例では`Integral-linux-x86_64-1.2.3.zip`と`Integral-windows-x86_64-1.2.3.zip`が添付されます。

リリースノートは[`gh release create --generate-notes`](https://cli.github.com/manual/gh_release_create)で自動生成します。
`--verify-tag`で既存タグを確認し、公開ジョブだけに`contents: write`と成果物取得用の`actions: read`を付与します。
手動起動の`workflow_dispatch`では配布用Artifactを生成します。Releaseの作成はタグpushで行います。

## 開発フロー

trunk-based developmentを採用し、`main`を唯一のトランク・統合先とします。
最新の`origin/main`から目的ごとに短命な作業ブランチを作り、単独で検証・マージできる小さなPRを
必ず`main`へ送ります。作業中は`main`の変更をこまめに取り込みます。
依存する後続作業は先行PRのマージ後に最新の`origin/main`から開始し、マージ済みブランチは再利用しません。

```sh
git fetch origin
git switch -c feat/change-name origin/main
# 変更・検証・コミット
git push -u origin HEAD
gh pr create --base main
```

PRのマージ先・先頭コミット・先頭ブランチをRust CIの`PR target`で検査します。
プロジェクトのマージ条件として、`main`へのマージにはGitHub Actionsによる`PR target`と`CI result`の成功、および最新の`main`の取り込みが必要です。管理者もこのCI条件を満たす運用とします。
先頭コミットを更新した場合は、更新後のコミットでCIを手動実行してください。
マージ方法はsquashとし、マージ後は作業ブランチを削除します。

## Rust CI

Rust CIは`workflow_dispatch`で手動実行します。

PR画面からの`/check`起動は[PR #113](https://github.com/predicatejp/integral-vsti/pull/113)で追加します。`main`へマージされた後、リポジトリのwrite・maintain・admin権限を持つユーザーが、対象PRのConversationへ次の1行だけを新規コメントしてください。

```text
/check
```

`PR check command`が投稿者の権限と、open・`main`向け・同一リポジトリのPRであることを確認し、先頭ブランチとPR番号を指定してRust CIを起動します。`PR target`と`CI result`の進行・結果はPR画面のチェック欄で確認できます。再実行する場合も新しい`/check`コメントを投稿してください。コメントの編集、差分行へのレビューコメント、Botによる投稿は受付対象外です。

受付ジョブは組み込みの`GITHUB_TOKEN`でdispatchし、PRのコードを取得・実行しません。コマンド文字列は大文字小文字も含めて完全一致とし、引用・追加の引数・通常の会話ではRust CIを起動しません。権限・PR条件・API呼び出しで失敗した場合は[PR check commandの実行ログ](https://github.com/predicatejp/integral-vsti/actions/workflows/check.yml)を確認してください。`issue_comment`はデフォルトブランチのワークフローを実行するため、導入PR自身の初回CIは下記の手動操作で起動します。[GitHub公式のイベント仕様](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#issue_comment)も参照してください。

[ActionsのRust CI](https://github.com/predicatejp/integral-vsti/actions/workflows/rust.yml)を開き、「Run workflow」でPRの先頭ブランチと`pr_number`を指定します。

```sh
# 明示的に実行する場合、PRの先頭ブランチとPR番号を指定する。
gh workflow run rust.yml --ref feat/change-name -f pr_number=123
# バンドル生成は必要な場合だけ別途起動する。
gh workflow run vst3.yml --ref feat/change-name -f pr_number=123
# タグを指定して配布用Artifactだけを生成する場合。
gh workflow run vst3.yml --ref v0.1.0
```

Rust CIの起動は、上記の明示的な手動操作または`/check`に限定します。リリース用タグのpushは、上記のVST3 Buildを起動します。
同じブランチで再度起動すると、進行中の古いRust CIをキャンセルして最新の実行を優先します。

現在の`.github/workflows/rust.yml`では以下を検証します。
Linux x86_64とWindows x86_64のランナーを使用します。

| ジョブ | 内容 |
| --- | --- |
| PR target | open PR・マージ先main・先頭コミット・先頭ブランチを照合 |
| Static analysis | Linux/Windowsで警告をエラーにするClippy。Linuxでビルド情報のPython回帰テスト・rustfmt・ドキュメント生成 |
| Test | MSRV（Rust 1.95.0）/最新stableのtest（debug）でLinux/Windowsの全ケースを実行し、releaseはLinuxで実行する6組（全target・全feature） |
| Coverage | RustテストのLCOVレポートを生成・保存 |
| Dependency audit | cargo-denyで脆弱性・ライセンス・依存元・依存バージョンを監査 |
| CI result | PR対象の照合とすべての検証ジョブの成功を確認 |

PR対象の検査・テスト・静的解析・Coverage・監査は並列に開始します。`CI result`は全ジョブを待ってから結果を集約します。
テスト・解析ジョブは読み取り専用のリポジトリ権限で動作します。`PR target`と`CI result`は結果通知用の`statuses: write`を持ち、対象コミットのstatusへ開始時のpendingと終了結果を通知します。再実行時もpendingへ戻し、前回の成功で実行中の検査を通過させません。全検査の成功時だけ`CI result`を成功とし、失敗・スキップ・キャンセルでは成功にしません。
成果物は14日間保持します。
通常PRのCIからMiri・SDKによるABI検証・GUI検証・Validatorを除外します。必要な変更では、このページのローカル検証手順で実行します。
テストとCIの実行時間は可能な限り短く保ちます。並列実行とキャッシュを使用し、不要な重複処理を避けます。walltimeを合否条件にせず、Rust CI・VST3 Buildともワークフロー独自の経過時間制限や`timeout-minutes`を設定しません。
現時点ではカバレッジ率の最低値は設けていません。

Rust CIとVST3 Buildは、Node.js 24を使用するGitHub公式の`actions/checkout` v7.0.1、`actions/cache` v6.1.0（MIT）、`actions/upload-artifact` v7.0.2をコミットSHAで固定しています。
Rust CIのTestと、独立したVST3 Buildのbundleでは、Cargoの取得済み依存とビルド結果を`actions/cache`で再利用します。
キャッシュはOS・ジョブ・Rustコンパイラー・Cargo.lock・ビルド設定ごとに分け、Testではtest/releaseプロファイルもキーへ含めます。
Linuxの`cargo-deny`と`cargo-llvm-cov`は、公式リリースのビルド済みx86_64 muslバイナリを取得します。バージョンとSHA-256を`scripts/ci-versions.sh`で固定し、検証に成功した実行ファイルだけを`${CARGO_HOME:-$HOME/.cargo}/bin`へ導入します。初回からソースのコンパイルは不要です。
依存変更時も同じコンパイラーのキャッシュから再利用できる分を復元し、Cargoが変更分を再ビルドします。
初回やコンパイラー更新時にはキャッシュ生成が必要です。CIではincrementalを無効にしてキャッシュ容量を抑え、
対象コミットを`INTEGRAL_COMMIT`でも明示して古いバージョン情報の再利用を防ぎます。
独立した`cargo check`はテスト・ビルドと重複するため実行しません。
テストジョブだけで`CARGO_PROFILE_DEV_DEBUG=0`・`CARGO_PROFILE_TEST_DEBUG=0`を指定し、デバッグ情報を生成しません。testプロファイルのdebug assertionsと整数overflow checksは有効です。releaseの製品ビルドは独立したVST3 Buildへ集約します。テストとバンドルのstable導入はminimalプロファイルとし、Clippyは別のStatic analysisジョブで実行します。

CIと同じRust用ツールをローカルへ一括インストールするには、rustup導入済みの環境で次を実行します。
stableの更新、MSRV・nightlyの追加、rustfmt・Clippy・LLVMツール・Miri・cargo-deny・cargo-llvm-covの導入を行います。
Linuxのビルド済みツールの導入には`curl`・`tar`・`sha256sum`・`install`を使用します。ダウンロードは最大60秒、ハッシュ不一致では既存の実行ファイルを置き換えずに停止します。

```sh
sh scripts/install-ci-tools.sh
```

追加ツールとnightlyのバージョン、検証用SDKのリビジョンは `scripts/ci-versions.sh` で管理します。
更新時はCI全体を再検証してください。SDK・CMake・C++コンパイラーは上記のVST3検証手順で別途準備します。

ワークフローの構文は`actionlint`で検証できます。手動起動の仕様は[GitHub Actionsの公式資料](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#workflow_dispatch)、必須チェックの設定は[ルールセットの公式資料](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets#require-status-checks-to-pass-before-merging)を参照してください。手動CIの結果通知には[commit status API](https://docs.github.com/en/rest/commits/statuses#about-commit-statuses)を使用します。

検証のローカル実行例:

```sh
. scripts/ci-versions.sh
bash scripts/check-miri.sh
cargo +stable deny --locked check
mkdir -p target/coverage
cargo +stable llvm-cov --locked --workspace --all-features --lcov --output-path target/coverage/lcov.info
```

Miriでは数学関数へのランダムな追加丸めを無効にし、メモリ安全性の検査を有効にします。
対象はルートのABIテスト、パラメーターの保存・復元と変換、編集通知キュー、および数値変換・SIMDの境界テストです。
ホストイベントのテストはMiriでも実際のバッファを確保して発音・再初期化を検査し、サンプルレートの全組合せは通常のdebug/releaseテストで実行します。
長時間の音声・周波数応答・全設定の数値走査は通常のdebug/releaseテストで検証します。
音声の全組合せ・実効値の照合は通常テストで行い、Miriでは各コンポーネントの境界、
不正入力、状態遷移、ABIと最大設定の系列処理を検証します。

GUI・ウィンドウ・描画・フォントの依存ライセンスは `deny.toml` で監査します。
依存を追加する際は、利用条件と通知ファイルを確認して許可リストも更新してください。本体の配布ライセンスはこの設定では決定しません。

## 構成

ホストから受け取ったノートや設定が出力に反映されるまでの流れを、処理ごとに示します。表のパスは[整理後の `src/` ディレクトリ](https://github.com/predicatejp/integral-vsti/tree/5f9f81586fd7ff0007b79fc62167540f1ea9a5c9/src)からの相対パスです。[音声・画面・処理時間の比較](Code-Organization-2026-12-16)に検証結果をまとめています。

| 追いたい処理 | 入口と呼び出し先 |
| --- | --- |
| ノートの発音・停止 | `plugin/processor.rs` の `process` → `synth.rs` の `note_on` / `note_off` → `voice.rs` |
| オートメーション | `parameters/automation.rs` で変更点を補間 → `parameters/changes.rs` で更新対象を判定 → `synth/controls.rs` で各部に反映 |
| 音声生成 | `synth.rs` から `voice/samples.rs` を呼び、合成した出力をエフェクト3段、EQ、Limiter、Master Volumeの順に処理 |
| GUI操作 | `editor/window.rs` が入力を受け、編集結果を `editor/edits.rs` のキューに入れる。UIスレッドでホストへ通知し、音源にはホストの変更キューから反映する |

### VST3とホスト連携

- `src/lib.rs` にプラグインのファクトリー、`src/abi.rs` にABI型、OS別のIDと戻り値、vtableを定義する。
- `src/cpu.rs` は起動時に AVX2・FMA と OS の状態保存への対応を検査する。
- `src/plugin.rs` はインスタンスの所有と寿命を管理し、各インターフェースを公開する。
- `src/plugin/component.rs` はバス構成、有効化、音色の保存・復元を担当する。
- `src/plugin/processor.rs` は処理設定、ノートとパラメーターの適用順、音声出力を扱う。
- `src/plugin/controller.rs` はパラメーターの照会・編集、ピッチベンドの割り当て、GUIの作成を担当する。
- `src/plugin/programs.rs` はルートユニットと内蔵プログラム一覧を提供する。
- `src/host.rs` は UI スレッドでホストへの参照を管理する。

### 設定と音声生成

- `src/parameters.rs` に全パラメーターのID・表示名・初期値・選択肢、正規化値と実単位や目盛りとの変換、共有値をまとめる。
- `src/parameters/automation.rs` はホストのキューから変更点を読み出し、補間する。
- `src/parameters/changes.rs` は値が変わった項目を記録し、Voiceの入力に影響するかを判定する。
- `src/parameters/dsp.rs` は正規化値から各エフェクト、EQ、エンベロープの設定を組み立てる。
- `src/parameters/state.rs` は音色を固定長形式で IBStream から読み書きする。
- `src/synth.rs` は[音源の初期化](Audio-Initialization-2026-12-16)、ノートの循環割り当て、最大32 Voiceの合成と出力を担当する。
- `src/synth/controls.rs` は設定の差分を各 Voice と合成後の処理に反映する。発音枠を増やすときは追加した枠も同期する。
- `src/voice.rs` は1 Voiceのノート照合、音高の推移、発振器やフィルタの設定を扱う。
- `src/voice/samples.rs` は発振器3基の出力を加算し、音量AHDSRとステレオフィルタを適用する。1サンプルずつ処理する経路と、入力が一定の区間をまとめて処理する経路がある。
- `src/oscillator.rs` は5波形の発振器の入力、位相、乱数の状態を管理する。
- `src/oscillator/generate.rs` は初回の音源作成時に各波形の表を生成する。生成した表を全インスタンスで共有する。[生成時間と演奏中の負荷](Wavetable-Startup-2026-12-16)を参照。
- `src/oscillator/spectrum.rs` は三角波、矩形波、ノコギリ波の各帯域の標本をフーリエ級数から生成する。`reference.rs` は回帰テスト用に同じ級数を直接評価する。
- `src/oscillator/wavetable.rs` は周期波の帯域選択と補間を行う。`adaa.rs` は同じ帯域の原始関数を使って位相変調に2階ADAAを適用する。
- `src/random.rs`: 位相とNoiseで共用するxoshiro256+乱数生成器。
- `src/volume.rs`: 生波形の実効値補正・ユニゾン合成・Vol・定位。
- `src/envelope.rs`: 音量とカットオフで共用する正規化AHDSR計算と経過時間・再トリガー管理。
- `src/filter.rs`: TPT SVFの3出力と、フィルタタイプによる出力選択・多段化。VST3と音源各部の処理設定で使うサンプルレート検査も定義する。
- `src/float_mode.rs`: 音声処理中の非正規化数処理モードの保存・切り替え・復元。

### 全 Voice 合成後の処理

- `src/effects.rs`: 各Effectの設定更新・Dry/Mix・切り替えと、親Effectsによる3スロットの直列処理・全体の固定遅延。
- `src/chorus.rs`: 左右の可変遅延・独立LFO・帰還を持つChorus／Flanger。
- `src/compressor.rs`: 左右ピーク連動のsoft knee・Attack/ReleaseとWet/Dry混合。
- `src/delay.rs`: テンポ同期ステレオディレイと読出し位置のクロスフェード。
- `src/distortion.rs`: プリゲイン・クリップ・2階ADAA。`src/distortion/`はSoft用の原始関数と共有テーブル。
- `src/phaser.rs`: 6段正規化ラティスallpass、共通LFOと帰還によるPhaser。
- `src/reverb.rs`: 8線のHouseholder FDNと帰還LPF。
- `src/eq.rs`: TPT SVFによるLow shelf・Peak・High shelfの3帯域EQ。
- `src/limiter.rs`: 5 ms先読み・100 ms Release・左右連動の固定シーリングと純遅延。

### GUIと編集通知

- `src/gui.rs` は VST3 の画面をホストに接続し、編集を通知する。
- `src/editor.rs` にエディターの初期化と破棄、ノブの表示名・目盛り・吸着位置をまとめる。[GUIの構成](UI-Metal-Panel)も参照。
- `src/editor/window.rs` は再描画、タイマー、入力イベントを扱う。
- `src/editor/panel.rs` は全体とタイトルバーを、`src/editor/group.rs` は各セクションを配置する。
- `src/editor/effects.rs` は全スロットで共通の配置を定義し、種類の切り替えで操作中のノブが隠れるかを判定する。
- `src/editor/knob.rs` はノブの描画、ドラッグと値の表示を担当する。
- `src/editor/fixed.rs` / `surfaces.rs`: 固定面の記録・更新とFBO、固定メッシュへのフォールバック。
- `src/editor/indicator.rs`: ノブの針・発光弧のメッシュ再利用。
- `src/editor/lcd.rs` / `skin.rs`: LCDの選択欄、ラバーボタン、メーター、生成素材の9分割描画。
- `src/editor/edits.rs` / `pointer.rs` / `gl_context.rs`: 編集通知キュー、OS別のカーソル操作、OpenGLコンテキストの保存・復元。
- `scripts/textures/`: 金属板・ロゴ・ノブ・LCD・ボタンの素材生成。SVGロゴの原版は`artwork/`。

### ビルドと検証

- `build.rs` はコミットとリリースタグからバージョン・ビルド情報を生成する。
- `src/tests.rs` でABIレイアウトと参照管理を検証する。各部の長い単体テストは `src/synth/tests.rs` など、対応するモジュールの下に置く。`src/synth/distortion_tests.rs` は音源全体を通して Distortion を検証する。
- `benchmarks/`: 継続利用するDSPの速度測定。
- `tests/gui-smoke.h`: 埋め込み画面とマウス操作の検証専用コード。
- `tests/gui-reentry.h`: Windowsの描画・タイマー再入を再現する回帰試験。
- `scripts/bundle-licenses.py`: 対象OSの依存ライブラリと付属フォントの通知収集。
- `tests/abi-smoke.cpp`: 公式SDKの型を使う独立したABI検証。
- `scripts/build-vst3.py` / `scripts/check-abi.py`: Linux/Windows共通のバンドル・ZIP生成とABI検証。
- `tests/build-metadata.py`: コミット変更時の再ビルド、開発版・正式版の切り替え、出典検証。
- `.github/workflows/rust.yml`: PR対象の照合とRustのテスト・静的解析・依存監査・カバレッジ。
- `.github/workflows/vst3.yml`: 配布バンドルの生成とタグリリース。
- `scripts/install-ci-tools.sh`: CI用Rustツールの一括インストーラー。
- `scripts/ci-versions.sh`: CI用ツールと検証SDKの固定バージョン。
- `deny.toml`: 依存関係の監査ポリシー。



過去のCI障害、待機条件、実行時間の比較は[調査ログ](CI-Investigations-2026-11-13)を参照してください。
