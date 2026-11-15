# Integralのビルド・検証・開発

[Integral Wiki](Home) · [README](https://github.com/predicatejp/integral-vsti/blob/main/README.md)

このページは最適化候補[`4736ce6`](https://github.com/predicatejp/integral-vsti/tree/4736ce6233de8d27d269f9c83d611aadffd61627)のソース構成・コマンドを説明します。採否は[最終測定結果](AVX2-FMA-Final-Results-2026-11-14)を参照してください。CI用ツールの固定値は[`scripts/ci-versions.sh`](https://github.com/predicatejp/integral-vsti/blob/4736ce6233de8d27d269f9c83d611aadffd61627/scripts/ci-versions.sh)、手動起動・マージ条件は[`.github/workflows/rust.yml`](https://github.com/predicatejp/integral-vsti/blob/4736ce6233de8d27d269f9c83d611aadffd61627/.github/workflows/rust.yml)を参照してください。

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

- 開発版: `dev-<40桁のコミットID>`。GitのHEADを使用します。
- 正式リリース版: `Cargo.toml` の `version` に指定したSemantic Versioning（例: `0.1.0`）。

`cargo build --release` の最適化指定だけでは正式リリース版になりません。
正式版は `INTEGRAL_RELEASE_VERSION=v0.1.0` のようにタグ名を指定してビルドします。
先頭の`v`を除いた値がCargo.tomlと異なる場合、またはGitの作業ツリーに変更がある場合は失敗します。
`v[0-9]*`タグのpushでVST3 Buildを起動し、タグ名をこの環境変数へ渡します。

GUIのロゴ右側には指定文字列をそのまま表示します（例: `v0.1.0`）。未指定・空文字なら`dev`です。
build.rsが`INTEGRAL_DISPLAY_VERSION`へ埋め込み、環境変数の変更時にはCargoが表示文字列を更新します。

`Contents/Resources/build-info.json` にホスト向けの`version`、GUI用の`display_version`、完全なコミットID、変更の有無、ターゲットを記録します。
ローカルの未コミット変更は `dirty: true` で識別し、CIでは変更のないチェックアウトだけを配布します。
Git情報のないソースからビルドする場合は、出典の完全なIDを `INTEGRAL_COMMIT` に指定してください。
Gitチェックアウトでこの値を指定した場合、HEADとの不一致は拒否します。

## 生成物と実験記録の保管

実験の条件・比較コミット・測定環境・測定値・統計量・軽量な図はWikiへ保存します。配布ZIP・実行バイナリ・大容量の音声や生測定データはWikiへ追加しません。
Wikiへのpushと保存内容の確認後、一時プログラム、比較用コピー、中間波形、ログ、PPM、梱包作業ファイルを削除します。
リポジトリ外に作成した一時ディレクトリも、作業完了時に片付けます。

`target/`は作業中の生成先です。作業完了時には、ユーザーへ渡す最新の配布ZIP（`target/dist/`）と最新のGUI描画PNGだけを残します。
旧版ZIP、展開済みバンドル、実験データ、ビルド・検証の中間生成物とキャッシュは削除します。次回の検証では必要なものを再生成します。
削除前に残す成果物を特定し、他の進行中作業のファイルを保護します。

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

生成器はPython標準ライブラリを使い、SVGロゴのラスタライズ時だけImageMagickの`convert`を呼び出します。GUI素材とキャッシュの実装には既存のegui・egui_glow・baseviewを使い、本体の依存クレートを追加しません。LCDとボタンは96×40px、外周12pxを固定した9分割伸縮とし、ノブとロゴは物理ピクセル等倍で表示します。

描画は背景と前景の2枚の固定面へ分けます。背景には金属板・ロゴ・彫り込み線・ノブ本体・目盛り・ラベル、前景にはOff表示の50%合成・LCD・ボタン・メーターの消灯面を保持します。配置・エフェクト種類・Off状態・フォント画像の大きさが変わると固定面を更新します。ノブの針と発光弧は整数tick・位置・表示倍率ごとにメッシュを再利用し、選択値・メーターの点灯・押下表示・操作中のオーバーレイを動的に重ねます。

固定面は同じOpenGLコンテキスト内のFBOでRGBA8画像へ描き、画像を再利用します。FBOを利用できない場合は同じ位置へ固定メッシュを描きます。GL資源の作成・更新・解放はUIスレッドで専用コンテキストを有効にした範囲へ限定し、FBOの描画先を戻してから画面へ描画します。Windowsでは処理後にホストのコンテキストを復元し、画面を閉じる際はFBO、Painterが所有する画像の順に解放します。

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

ノブの移動テストは、プラグインがカーソルを元の位置へ戻したことを確認してから次の移動を送ります。固定時間の待機だけでは、処理が遅れた際に次の移動が先行し、31 px＋1 pxの操作が1 pxとして読まれて編集通知を待ち続ける場合があります。

ローカルの再現試験では、Delay Timeの初期位置でマウス移動の処理に200 msの遅延を加えて確認しました。

| テスト側の待機条件 | 結果 |
| --- | --- |
| 100 msの固定待機 | 最初の1段で編集通知が届かず、CIと同じ`time knob step`のタイムアウト |
| カーソルの復帰を確認 | 全14音価の上下操作を含むGUI・ABI検証に成功 |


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
通常演奏・連続操作41ケースの[標準性能回帰スイート](Standard-performance-suite-2026-11-13)は、検証用Python環境を準備し、`scripts/bench-standard.py --before <変更前worktree> --after <変更後worktree>`で実行します。ビルドは比較する各ツリーのCPU命令設定を使用し、借用型へのAPI差だけを同一ハーネスへ適応します。実際のハーネスと設定は測定情報へ記録します。無作為化ブロックによる対応比較・統計検定とDSP単体の測定手順は[benchmarks/README.md](https://github.com/predicatejp/integral-vsti/blob/main/benchmarks/README.md)、比較実験の結果は[Wiki](https://github.com/predicatejp/integral-vsti/wiki)にまとめています。

## PRのテスト用ZIP

配布バンドルが必要な場合だけ、[VST3 Build](https://github.com/predicatejp/integral-vsti/actions/workflows/vst3.yml)を手動起動し、PRの先頭ブランチとPR番号を指定します。Linux版とWindows版をビルドし、ライセンス通知とビルド情報を含むバンドルをGitHub ActionsのArtifactsへ保存します。実行サマリーのダウンロードリンクまたはArtifactsからZIPを取得してください。保持期間は14日です。

`VST3 Build`は通常の`Rust CI`と独立しています。PR検証からは起動せず、バンドル生成の成否をマージ条件に使用しません。PRのbase・先頭コミット・ブランチは生成前に照合します。

例: `Integral-windows-x86_64-pr2-<40桁のコミットID>.zip`

PRでは先頭コミットを明示的にチェックアウトします。ZIP名・プラグインの開発版バージョン・
`build-info.json` は同じコミットを指します。ZIPを展開すると `Integral.vst3` が得られます。
ダウンロードにはGitHubへのログインとリポジトリの読み取り権限が必要です。

## リリース

Cargo.tomlのバージョンを更新して`main`へ統合したコミットに、対応する`v[0-9]*`タグを付けてpushします。
たとえばCargo.tomlが`0.1.0`なら、次のタグを使います。

```sh
git tag v0.1.0
git push origin v0.1.0
```

[VST3 Build](https://github.com/predicatejp/integral-vsti/actions/workflows/vst3.yml)がタグのコミットをチェックアウトし、
Linux x86_64とWindows x86_64の配布ZIPを生成します。両方のビルドが成功し、ZIPが2つ揃った後にGitHub Releaseを公開します。
ReleaseのタイトルとGUIの表示はタグ名とし、ホスト向けバージョンは先頭の`v`を除いたSemantic Versioningです。
例では`Integral-linux-x86_64-0.1.0.zip`と`Integral-windows-x86_64-0.1.0.zip`が添付されます。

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
[Required CIルール](https://github.com/predicatejp/integral-vsti/rules/27124577)により、`main`へのマージにはGitHub Actionsによる`PR target`と`CI result`の成功、および最新の`main`の取り込みが必要です。管理者もこのCI条件を迂回できません。
先頭コミットを更新した場合は、更新後のコミットでCIを手動実行してください。
マージ方法はsquashとし、マージ後は作業ブランチを削除します。

## Rust CI

Rust CIはユーザーの明示的な操作・実行指示で起動します。エージェントが検証目的で独自に起動・再実行することは禁止します。Rust CIの起動経路は`workflow_dispatch`だけです。

[ActionsのRust CI](https://github.com/predicatejp/integral-vsti/actions/workflows/rust.yml)を開き、「Run workflow」でPRの先頭ブランチと`pr_number`を指定します。PR本文にもこの手動実行画面へのリンクを置けます。

```sh
# 明示的に実行する場合、PRの先頭ブランチとPR番号を指定する。
gh workflow run rust.yml --ref feat/change-name -f pr_number=123
# バンドル生成は必要な場合だけ別途起動する。
gh workflow run vst3.yml --ref feat/change-name -f pr_number=123
# タグを指定して配布用Artifactだけを生成する場合。
gh workflow run vst3.yml --ref v0.1.0
```

Rust CIはpush・PR作成／更新・コメント・タグ作成・定期実行では起動しません。リリース用タグのpushは、上記のVST3 Buildを起動します。
同じブランチで再度起動すると、進行中の古いRust CIをキャンセルして最新の実行を優先します。

[通常検証とバンドル生成を分離するPR #100](https://github.com/predicatejp/integral-vsti/pull/100)の`.github/workflows/rust.yml`では以下を検証します。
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

- `build.rs`: Gitコミットと正式版指定からバージョン・ビルド情報を生成。
- `src/abi.rs`: 必要なABI型、OS別のID表現・戻り値、vtable定義。
- `src/lib.rs`: モジュールの公開関数とファクトリー。
- `src/cpu.rs`: AVX2・FMAとOSの状態保存対応を検証する起動入口。
- `src/plugin/programs.rs`: VST3のルートユニットと内蔵プログラム一覧。
- `src/plugin.rs`: インスタンス、バス、イベント・パラメーター処理、音声出力、Controller。
- `src/gui.rs`: VST3画面の直接実装とホストへの編集通知。
- `src/editor.rs`: カテゴリ別ノブ・ドロップダウンの入力とegui/OpenGL描画。[GUIの構成](UI-Metal-Panel)も参照。
- `src/editor/fixed.rs` / `surfaces.rs`: 固定面の記録・更新とFBO、固定メッシュへのフォールバック。
- `src/editor/indicator.rs`: ノブの針・発光弧のメッシュ再利用。
- `src/editor/lcd.rs` / `skin.rs`: LCDの選択欄、ラバーボタン、メーター、生成素材の9分割描画。
- `src/editor/edits.rs` / `pointer.rs` / `gl_context.rs`: 編集通知キュー、OS別のカーソル操作、OpenGLコンテキストの保存・復元。
- `scripts/textures/`: 金属板・ロゴ・ノブ・LCD・ボタンの素材生成。SVGロゴの原版は`artwork/`。
- `src/host.rs`: UIスレッドに限定したホスト参照管理。
- `src/parameters.rs`: 全パラメーターの選択肢・単位・値変換、VST3変更キューとIBStreamの読み書き。
- `src/volume.rs`: 生波形の実効値補正・ユニゾン合成・Vol・定位。
- `src/oscillator.rs`: 定常入力 `OscillatorInput` と内部状態 `OscillatorState` を分離した5波形オシレータ。
- `src/envelope.rs`: 音量とカットオフで共用する正規化AHDSR計算と経過時間・再トリガー管理。
- `src/filter.rs`: TPT SVFの3出力と、フィルタタイプによる出力選択・多段化。
- `src/chorus.rs`: 左右の可変遅延・独立LFO・帰還を持つChorus／Flanger。
- `src/reverb.rs`: 8線のHouseholder FDNと帰還LPF。
- `src/delay.rs`: テンポ同期ステレオディレイと読出し位置のクロスフェード。
- `src/compressor.rs`: 左右ピーク連動のsoft knee・Attack/ReleaseとWet/Dry混合。
- `src/phaser.rs`: 6段正規化ラティスallpass、共通LFOと帰還によるPhaser。
- `src/effects.rs`: 3スロットの直列処理、個別のDry/Mix・切り替え、全体の固定遅延。
- `src/distortion.rs`: プリゲイン・クリップ・2階ADAA。`src/distortion/`はSoft用の原始関数と共有テーブル。
- `src/eq.rs`: TPT SVFによるLow shelf・Peak・High shelfの3帯域EQ。
- `src/limiter.rs`: 5 ms先読み・100 ms Release・左右連動の固定シーリングと純遅延。
- `src/synth.rs`: Voiceの循環割り当て・共通の定位係数と、全Voice加算 → Effector 1 → 2 → 3 → EQ → Limiter → Master Volumeの処理パイプライン。
- `src/voice.rs`: Voiceごとのノート照合と3発振器加算 → 共通音量AHDSR → ステレオFilterの処理パイプライン。
- `src/float_mode.rs`: 音声処理中の非正規化数処理モードの保存・切り替え・復元。
- `src/random.rs`: 位相とNoiseで共用するxoshiro256+乱数生成器。
- `src/oscillator_tables.rs`: Detune倍率と四半周期正弦波の固定テーブル。
- `src/oscillator/adaa.rs`: 位相変調の2階ADAA。`adaa_data.rs`と`f2.bin`は共有の原始関数データ。
- `src/oscillator/wavetable.rs`: 周期波の帯域選択と補間。`wavetable.bin`・`wavetable_data.rs`は生成済みの係数と帯域情報、`reference.rs`は回帰試験用のFourier級数。
- `src/tests.rs`: Rust側のABIレイアウトと参照管理のテスト。各コンポーネントの回帰テストは各モジュール内に配置。
- `benchmarks/`: 継続利用するDSPの速度測定。
- `tests/gui-smoke.h`: 埋め込み画面とマウス操作の検証専用コード。
- `tests/gui-reentry.h`: Windowsの描画・タイマー再入を再現する回帰試験。
- `scripts/bundle-licenses.py`: 対象OSの依存ライブラリと付属フォントの通知収集。
- `tests/abi-smoke.cpp`: 公式SDKの型を使う独立したABI検証。
- `scripts/build-vst3.py` / `scripts/check-abi.py`: Linux/Windows共通のバンドル・ZIP生成とABI検証。
- `tests/build-metadata.py`: コミット変更時の再ビルド、開発版・正式版の切り替え、出典検証。
- `.github/workflows/rust.yml`: PR対象の照合とRust・VST3のCI。
- `scripts/install-ci-tools.sh`: CI用Rustツールの一括インストーラー。
- `scripts/ci-versions.sh`: CI用ツールと検証SDKの固定バージョン。
- `deny.toml`: 依存関係の監査ポリシー。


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

以下の調査記録は各コミット当時の設定と測定結果です。現在の実行時間の方針は[Rust CI](#rust-ci)を参照してください。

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
