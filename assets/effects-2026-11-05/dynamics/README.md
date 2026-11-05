# Compressor / Limiter比較の再現

Rust stdだけで作った独立試作と、合成入力・解析コードを保存する。公開一次文献はreferences/references.json、各方式と結果はmanuscripts以下から参照できる。

## 環境

Rust 1.95以上、Python 3.11。解析にNumPy 2.4.6、SciPy 1.17.1、Matplotlib 3.11.2を使った。Python依存は実験用で、Rustの処理器は外部crateを使わない。

```sh
python3 -m venv .venv
.venv/bin/pip install numpy==2.4.6 scipy==1.17.1 matplotlib==3.11.2
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 snapshots/initial/main.rs -o snapshots/initial/dynamics-bench
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 truepeak/main.rs -o truepeak/dynamics-bench
```

初回のanalyze_initial.pyはprototype/dynamics-benchを参照する。snapshotをそこへビルドする。

```sh
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 snapshots/initial/main.rs -o prototype/dynamics-bench
.venv/bin/python analyze_initial.py
.venv/bin/python analyze_truepeak.py
.venv/bin/python refresh_initial_figures.py
.venv/bin/python summarize_truepeak.py
```

各render呼出しはlittle-endianのstereo f64を入出力する。`render <case> <rate> <input> <output> <gain> [threshold ratio knee attack release ceiling drive makeup [events.csv]]`。eventsは`frame,threshold,ratio,knee,attack,release,ceiling,drive,makeup`のCSVで、処理前に指定フレームの設定を更新する。

## テストと確保検査

```sh
rustc --edition=2024 --test -O snapshots/initial/dynamics.rs -o dynamics-tests
./dynamics-tests
rustc --edition=2024 -C opt-level=3 snapshots/initial/allocation_check.rs -o allocation-check
./allocation-check
```

確保検査は処理・設定変更・reset中のalloc/realloc/deallocを数える。計時のための実装へこのallocatorを混ぜない。

## 性能

親階層のcommon/PROTOCOL.mdとcommon/run_blocks.pyを使い、performance-methods-plan.jsonでケース・比較・seedを固定して実行した。plan内のargvは共通作業rootからの相対パス。CPU0の排他的な計測中はコンパイル・解析を止める。各結果JSONは全ブロックの実行順、値、checksum、環境、sourceとbinaryのSHA-256を持つ。図は次で再生成する。

```sh
.venv/bin/python summarize_performance.py
```

音声秒数4秒は生成する音声の長さであり、計時に4秒間かかるという意味ではない。

## 追加比較の再現

計測時のコンパイラーはRust 1.99.1（LLVM 23.1.1）、CPUはIntel Core i9-14900K。各性能JSONのenvironmentへ実測環境を保存した。

```sh
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 compressor-followup/main.rs -o compressor-followup/dynamics-bench
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 stereo-link/main.rs -o stereo-link/dynamics-bench
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 inverse-limiter/main.rs -o inverse-limiter/dynamics-bench
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 truepeak-matched/main.rs -o truepeak-matched/dynamics-bench
python3 precision-buffer/prepare_sources.py
rustc --edition=2024 -C opt-level=3 -C panic=abort -C codegen-units=16 precision-buffer/main.rs -o precision-buffer/dynamics-bench
```

音響比較はanalyze_compressor_followup.py、analyze_stereo_link.py、analyze_rms_grid.py、analyze_inverse_limiter.py、analyze_precision_buffer.pyを実行する。各ページの「再現資料」から、固定条件・全波形・図生成・検証の入口へ辿れる。

```sh
precision-buffer/dynamics-bench check
precision-buffer/dynamics-bench long-check
python3 validate_truepeak_matched.py
```

precision-bufferの`render`は他の試作CLIと引数を区別する。

```text
render <f64|f32|mixed> <decoupled|rmsafter|box|invbox> <rate> <input> <output> <gain> <threshold,ratio,knee,attack,release,ceiling,drive,makeup> [events.csv]
```

入出力ファイルは同じlittle-endian stereo f64で、処理前に両数値型の入力を共通のf32値へ丸める。mixedはLimiterの移動和だけf64とする。CPU測定の共通bypassは差し引かず、音響効果・数値精度・メモリ転送の費用を分けて読む。
