# Synth / Distortion の Miri 比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

調べた課題は、最終候補 `4b310e3` の Miri 実行で4件の数値比較が失敗する理由である。比較元 `27ecc45` でも同じ4件が失敗した。失敗の種類は出力を比較する assertion で、両実装を別々に初期化・設定したときの超越関数の追加丸め差が原因だった。最終候補は追加丸めだけを無効にすると、許容差を変えずに4件とも成功した。

| テスト | 最終候補・既定の Miri | 比較元・既定の Miri | 最終候補・追加丸めなし |
|---|---|---|---|
| adaa2_keeps_dry_exact_and_mixes_at_the_output_time | assertion 失敗 | assertion 失敗 | 成功 |
| clipper_switches_do_not_fade_or_reset_dry | assertion 失敗 | assertion 失敗 | 成功 |
| distortion_is_applied_per_voice_before_summing | assertion 失敗 | assertion 失敗 | 成功 |
| native_output_has_fixed_latency_and_stop_clears_history | assertion 失敗 | assertion 失敗 | 成功 |

最終候補の最初の比較は `−4.500923674710231e−5` 対 `−4.5009236747102326e−5` だった。Clipper 切替の Dry 比較も約 `1.08e−19` の差である。単独の probe は同一の引数で `powf` と `tan` を2回ずつ呼び、Miri が別の bit 値を返すことを再現した。例えば `2.powf(1)` は `2.00000000000000133` と `1.99999999999999956` になった。

対象テストは独立した Synth / Voice を初期化する。Note On の基本周波数、カットオフ倍率、SVF の初回プリワープ、Gain の設定換算でそれぞれ `powf` / `tan` を計算する。これらの個別評価の差が、厳密な比較へ入る。

[Miri の公式フラグ説明](https://github.com/rust-lang/miri#miri--z-flags-and-environment-variables)によると、`-Zmiri-no-extra-rounding-error` は精度保証のない浮動小数点演算へ Miri が加える追加丸め誤差を止める。これは比較の許容差を変更する操作ではない。

再現条件は `nightly-2026-10-18`、CPU 6、各ソースに専用の Cargo target である。

```sh
CARGO_TARGET_DIR=target/miri-review cargo +nightly-2026-10-18 miri test --locked --lib synth::distortion_tests -- --nocapture --skip live_switch
MIRIFLAGS=-Zmiri-no-extra-rounding-error CARGO_TARGET_DIR=target/miri-review cargo +nightly-2026-10-18 miri test --locked --lib synth::distortion_tests -- --nocapture --skip live_switch
```

生ログと assertion の数値は `final-default.log`、`baseline-default.log`、`final-no-extra-rounding-correct.log`、[assertion-diagnostics.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Miri-distortion/assertion-diagnostics.json) に保存した。追加丸めの probe は `rounding-probe/` と `rounding-probe.log` に保存した。

[再現ソース・全ログ・SHA256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Miri-distortion/miri-review-reproduction.tar.gz)
