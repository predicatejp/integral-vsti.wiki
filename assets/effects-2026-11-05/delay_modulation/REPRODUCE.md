# Delay・Chorus・Flanger実験の再現

基準ソースは `snapshots/DM01/`。Rust標準ライブラリだけを使う。結果を得た環境はRust 1.99.1、Python 3、NumPy・Matplotlibで、統計計算だけSciPyを使う。

```sh
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 snapshots/DM01/main.rs -o snapshots/DM01/effects
rustc --edition=2024 --test snapshots/DM01/main.rs -o snapshots/DM01/tests
snapshots/DM01/tests
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 -A dead_code analysis/transition_probe.rs -o analysis/transition-probe
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 -A dead_code analysis/allpass_probe.rs -o analysis/allpass-probe
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 -A dead_code analysis/modulation_probe.rs -o analysis/modulation-probe
python3 analysis/fractional_response.py
python3 analysis/time_varying.py
python3 analysis/time_changes.py
python3 analysis/allpass_state.py
python3 analysis/chorus_stereo.py
python3 analysis/flanger_comb.py
python3 analysis/modulation_alias.py
python3 analysis/delay_feedback.py
python3 analysis/plot_performance.py
```

コマンドはこの資料のルートから実行する。必要なら利用可能な固定CPUへ `taskset -c <CPU>` で割り当てる。`plot_performance.py` は収録したDM01結果から図と表を再生成する。各分析は一時バイナリ音声をtemporary directoryへ書き、終了時に削除する。入力seed・音量・パラメーターは各スクリプトと結果JSONに記録する。

性能測定は調査全体の `common/run_blocks.py` と `results/performance-plan.json` を使用する。planの実行パスは調査ルートからの `delay_modulation/snapshots/DM01/effects` である。10ブロック、ブロック内shuffle、5秒cooldown、burn-in 10 ms以上、2秒分の準備後に4秒分の音声を測る。既存結果との比較ではコンパイラー・CPU・CPU管理設定・MXCSRの条件も揃える。

`results/DM01-source-manifest.json` の `prototype/` は最初に固定したソースと測定バイナリの元パスを示し、その同一内容を `snapshots/DM01/` へ保存した。SHA-256で対応を検証できる。


DM06は `snapshots/DM06/` の実装式比較である。DM01と別の固定ソースとしてビルドし、同じ入力からの誤差と統計図を再生成する。

```sh
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 snapshots/DM06/main.rs -o snapshots/DM06/effects
python3 analysis/realizations_validate.py
python3 analysis/plot_realizations.py
```

DM11はLinear/CubicのDelay/Chorusだけを同じ計算式から抽出し、音声数値型と出力格納を比較する。`mixed32` の音声・履歴・補間はf32、読出し位置・LFOはf64である。両実装ともFTZ/DAZを有効化する。全出力版も再利用版も、準備2秒＋測定4秒の同じ入力ストリームを使う。出力再利用版の測定後checksum・peak・RMSは最終ブロックだけを対象とし、全区間の出力と最終状態の一致は独立した `validate` で確認する。

```sh
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 snapshots/DM11/main.rs -o snapshots/DM11/f64
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 --cfg signal_f32 snapshots/DM11/main.rs -o snapshots/DM11/mixed32
snapshots/DM11/f64 validate
snapshots/DM11/mixed32 validate
python3 analysis/precision_validate.py
```

各性能族のplanとsource manifestは `results/DM06-*.json`、`results/DM11-*.json` に置く。計測は調査ルートから共通runnerで実行する。音響分析の基準と性能比較の基準は各実験のJSONに固定する。


DM12のtailは固定ソースを各音声型でビルドする。音響側はchordから240秒まで減衰を追い、CPU側は初期履歴をbit列で与える別条件である。

```sh
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 snapshots/DM12/main.rs -o snapshots/DM12/f64
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 --cfg signal_f32 snapshots/DM12/main.rs -o snapshots/DM12/mixed32
python3 analysis/tail_audio.py
python3 analysis/tail_compare.py
python3 analysis/plot_tail_performance.py
python3 analysis/plot_precision.py
python3 analysis/modulation_controls.py
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 -A dead_code analysis/crossfade_probe.rs -o analysis/crossfade-probe
python3 analysis/crossfade_feedback.py
```

DM13の通常操作は既存の`modulation-probe`を使う。DM14の共通帰還は`crossfade-probe`と独立ブロック漸化式を同じスクリプトで照合する。DM11のアセンブリ抜粋は、測定に使った実バイナリへ`objdump -d -C`を適用した結果で、対応するSHAとループアドレスを`results/precision/assembly-observations.json`に保存した。別のcodegen設定で再コンパイルした命令列を測定物の根拠には使わない。

## 公開archive

`reproduction/delay-modulation-reproduction.tar.gz`を展開すると、`delay_modulation/`と共通計測用の`common/`が同じ階層へ復元される。上のコマンドは`delay_modulation/`から実行する。全入力はコード内の固定seed・数式から生成できる。NPZ/WAVはWikiの個別assetとして保存し、`reproduction/raw-data-manifest.json`に元ファイルのSHA-256を記録する。archive内の固定ソース・数値記録・図・分析コードの指紋は`reproduction/archive-members.json`に保存する。

archiveだけから独立した一時ディレクトリへ展開し、全Rustカーネルとprobeをビルドする確認は次のコマンドで行う。

```sh
python3 analysis/verify_archive.py reproduction/delay-modulation-reproduction.tar.gz results/reproduction/extracted-build.json
```

統計結果を再集計する場合は調査ルートから、次のように別名へコピーしてから共通runnerを呼ぶ。`--analyze-only`は性能測定を実行しない。

```sh
cp delay_modulation/results/DM12-performance.json delay_modulation/results/DM12-reanalysis.json
python3 common/run_blocks.py delay_modulation/results/DM12-plan.json delay_modulation/results/DM12-reanalysis.json --analyze-only
```

性能を再測定する場合は、planの`cpu`を利用可能な固定CPUへ合わせ、`common/environment.json`を実際のCPU・OS・コンパイラー・周波数管理設定に更新する。収録したenvironmentは元測定の情報である。`--analyze-only`を付けず新しい出力名で実行する。元の結果JSONを上書きせず、同一ブロック内で全方式を測り直す。

DM15のmono化と固定tapの照合は`python3 analysis/mono_compatibility.py`で再生成する。

DM16の共通フレーズとPCM24音源は`python3 analysis/listening_examples.py`で生成する。

DM17の140条件と独立した全履歴参照は`python3 analysis/time_varying_feedback.py`、`python3 analysis/feedback_reference.py`の順に生成する。図だけの更新は`python3 analysis/plot_feedback_tails.py`を使う。

## DM01 3秒burn-in確認

初回の固定snapshotと同じ実行ファイルを使う。確認planと全runは`results/confirmation/`。図と統計表は次で再生成する。

```sh
python analysis/plot_performance.py --input results/confirmation/DM01-performance.json --output results/confirmation/DM01 --label "DM01 confirmation"
```

## DM06 3秒burn-in確認

初回と同じ固定バイナリ・18条件、確認planと全runは`results/confirmation/`に保存する。

```sh
python analysis/plot_realizations.py --input results/confirmation/DM06-performance.json --output results/confirmation/DM06 --label "DM06 confirmation"
```

## DM11／DM12 3秒burn-in確認

確認用の全runとplanは`results/confirmation/`、初回は`results/DM11-performance.json`と`results/DM12-performance.json`へ分けて保存する。次のコマンドは確認記録から図・統計表・本文を生成し、CPUを再測定しない。

```sh
python analysis/update_dm11_dm12_confirmation.py
python analysis/plot_precision.py --input results/confirmation/DM11-performance.json --output results/confirmation/DM11 --label "DM11 confirmation 3 s burn-in"
python analysis/plot_tail_performance.py --input results/confirmation/DM12-performance.json --output results/confirmation/DM12 --label "DM12 confirmation 3 s burn-in"
```
