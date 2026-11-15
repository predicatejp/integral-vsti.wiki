# O39再現資料

Sine最終キャリアだけへ7次局所モーメント近似を適用した補足実験を再現する。元のcampaignディレクトリ、worktree、bench-cacheは使用しない。

- `baseline/src/`: 固定main `27ecc45e105abaab7497e26146ca5a6d0c68dce4`の小さいソース29ファイル。
- `patches/`: mainから実測前5548・実測後5548＋近似への完全なsrc差分。`candidate.patch`は近似だけの差分。片側条件の比較前だけ4f5のテスト構成を使うため、その追加src差分も保存した。
- `harnesses/accuracy.rs`: 実際に455条件へ使った9fixtureを含むビルド入力。`side-accuracy.rs`は片側18条件、`standard.rs`は性能23ケースの実際のビルド入力。
- `harnesses/fixtures/`: 各fixtureの元の`main`10ファイル。すべて測定前metadataのSHA256と一致する。ビルドは元ファイルの再連結ではなく、保存した完全なビルド入力を使う。
- `manifest.json`: 基点・各ソースのhash・共有表のhash・seed置換の正確な文字列・コンパイラー。
- `expected/`: 実測物のsource/binary hash、事前固定条件、精度・性能の要約。
- `tools/`: ソース復元、ビルド、全波形差比較、対応のある検定、図の生成。

## 共有表

`f2.bin`と`wavetable.bin`は同じリポジトリの固定mainに追跡されている。これだけはローカルcloneから`git show <固定commit>:<path>`で取得し、バイト数とSHA256を必ず照合する。内容は前後で同一である。Gitの現在のHEAD・作業ツリーからは取得しない。archiveへ約47 MiBの同一データを重複収録せず、`manifest.json`にGit blob IDも残す。

## 環境とビルド

実測はLinux x86_64、Rust 1.99.1。コンパイラーの完全なバージョンは`manifest.json`にある。Git、Python、NumPy、SciPy、Matplotlibを使用する。

```sh
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
.venv/bin/python tools/build.py --repository REPOSITORY --output build --cpu 4
```

`REPOSITORY`はこのリポジトリのローカルcloneであり、上記固定commitを含む必要がある。CPU番号は利用できる論理CPUを指定する。

buildは前後×性能・精度・片側の6バイナリを生成する。ソースは一時ディレクトリへ復元し、差分を適用してからSHA256を実測時metadataと照合する。精度用だけRandomの初期化1か所を固定seedへ置換する。`rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16`を使い、性能用は`-D warnings`、精度用は`-A warnings`。入力ファイル名も実測時と同じ`benchmarks/standard.rs`または`benchmarks/dump.rs`とする。

`build/build.json`へ再ビルドした実ファイルのhashと、元の実測バイナリとの一致を記録する。ソースhashの不一致では処理を中止する。`--no-compile`を加えると、全6構成の復元とsource hashの検査まで実行する。

## 精度473条件

```sh
.venv/bin/python tools/run.py accuracy --build build --output result --cpu 4
```

9fixtureは455条件、片側は18条件。レート・秒数は`expected/prepared.json`と`side-prepared.json`の固定計画を用いる。片側条件は同じ最終製品DSPで、テストだけ異なる4f5を比較前に使った事実も保持する。

乱数は精度用の両側で、プロセス開始時に1から始まる同じAtomicU64カウンターをseed生成に使う。置換対象と置換後の完全なRustコードは`manifest.json`の`seed_replacement`に保存した。各fixture・各レート・各sideは独立したプロセスで起動するため、初期カウンターの順序も一致する。位相・Noiseの乱数アルゴリズムは変更しない。性能バイナリは元のRandomState初期化を使う。

DSP出力をfloat64で保存して、時間合わせ・倍率合わせ・クリップなしで比較する。float32へ変換した差も別に集計する。各条件の最大誤差・該当frame/channel・RMS差・基準peak・目標超過数を記録し、生波形は比較後に消去する。最悪箇所の短い波形窓はJSONへ残す。

出力は`result/audio/`、`result/side-audio/`、`accuracy-summary.json`、2つのPNG。再現対象は473条件・239,914,800 channel-samples、float64最大差8.722130246496818e-6、float32最大差0.015625、float32で30条件2662サンプルが0.001を超過した結果である。

## 性能23条件

他のCPU負荷を止めたうえで実行する。

```sh
.venv/bin/python tools/run.py timing --build build --output result --cpu 0 --setup-cpu 4
```

20ブロック、seed=703639、48 kHz、256 frame、4秒分生成、各試行10 ms以上のburn-in、ブロック間3秒。各ブロックで23ケース×前後の46試行を無作為化する。CPU0で測定し、準備・集計はCPU4。`result/measurement.lock`は測定中だけ取得する。条件は`expected/timing-plan.json`から読み、結果を見て変更しない。

`bench-standard.py`は当時の固定mainから保存した統計・測定実装。対応のある両側t検定と23ケース全体へのHolm補正を行い、全試行・順序・各統計量を`result/paired.json`へ記録する。図の95%信頼区間はケース単体、色はHolm補正後の判定である。要約値だけの一致を波形一致の証明として扱わず、精度試験の結果を併読する。

当時の結果はPMベル−9.913%、Mod自動化−7.068%、通常Sine+8.148%、他20ケースは差未検出。精度超過と通常Sineの有意悪化により不採用とした。これらは最終統合版への追加候補の比較であり、mainから最終版への改善率ではない。

## 再構築監査

配布資料のbuild.pyを`--no-compile`で実行し、静的2表を固定commitから取得してSHA256を検証した。差分とseed置換を適用した6構成すべてで、全srcと実測前metadataのsource SHA256が一致した。結果は`portable-source-verification.json`に保存した。
