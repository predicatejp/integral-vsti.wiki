# 最終DSP差分の重点Miri検証

[調査全体](Optimization-12h-2026-11-14)

対象コミットは [`b6398c2377c4`](https://github.com/predicatejp/integral-vsti/commit/b6398c2377c4296eb0aa045a7efee425f1efe51b)。追加されたSSE2の読出し・直接出力・1発振器専用入口・ADAAセル・Voice間のカットオフ共有を、実際のソースを読み込む依存なしの外部crateで検査した。**5テストすべて成功**した。

![Miri検証時間](assets/miri-c32-times.svg)

| 検証 | 実行時間（秒） | Miri追加丸め誤差 |
|---|---:|---|
| SSE2 pairs | 19.66 | 既定 |
| Single oscillator | 48.20 | 既定 |
| ADAA cells | 2.18 | 既定 |
| Phase endpoints | 2.69 | 既定 |
| Shared cutoff | 806.48 | 無効（既存project設定） |

時間は`cargo miri test`の実時間であり、測定ロックの待機時間を除く。テスト間でロックを解放し、CPU16〜31へ固定した。toolchainは`nightly-2026-10-18`（rustc 1.101.0-nightly、コミット8006091eb71ae7d9e9bccb66c6122c9d68af4466、LLVM23.1.4）。

## 再現

対象コミットのcheckoutを`integral-vsti`、その隣の検証ディレクトリを`miri-check`とし、次のmanifestを用意する。検証用のDSP実装は複製せず、checkout内の固定スイートが参照する製品モジュールを使う。

```toml
[package]
name = "integral-dsp-safety-validation"
version = "0.0.0"
edition = "2024"

[lib]
path = "../integral-vsti/benchmarks/standard.rs"
```

以下の各テスト名を`TEST`に指定する。

```sh
MIRIFLAGS=-Zmiri-no-extra-rounding-error cargo +nightly-2026-10-18 miri test --manifest-path miri-check/Cargo.toml "$TEST" -- --exact --test-threads=1
```

- `oscillator::wavetable::tests::paired_unison_matches_scalar_cells_and_crossfades`
- `oscillator::tests::single_voice_path_preserves_samples_and_state_at_changes`
- `oscillator::adaa::tests::all_primitive_tables_include_the_endpoint_cell`
- `oscillator::adaa::tests::folded_lookup_covers_valid_phase_endpoints`
- `voice::tests::shared_cutoff_series_preserves_prepared_and_modulated_audio`

SSE2テストは全帯域とクロスフェードを対象に、Miriでは0・1と対称性の折返しを含む5位相点を調べる。通常のCPUテストでは1025点を維持する。SINGLEテストは全波形、レート・周波数・ノート・位相モードの切替、消音中の状態更新を調べる。共有cutoffテストは長さ0/1/7/31/32、準備済み・Glide・位相変調経路を通り、`cfg(test)`でLinux上でもWindowsに使う共有入口を実行する。

## 数学関数の非決定的丸めと検証条件

共有cutoffの初回検査では、既存`check-miri.sh`の`-Zmiri-no-extra-rounding-error`を外部検証コマンドへ指定し忘れ、波形のビット一致assertが失敗した。初回のコマンド・失敗ログ・実行時刻を保存し、同じテストを既存のflag付きで再実行した。ソースとassertは変更していない。

Miriは、精度が保証されない浮動小数点演算に追加の丸め誤差を与える。このflagはその追加分を止める設定である。[Miri公式説明](https://github.com/rust-lang/miri#miri--z-flags-and-environment-variables)

独立した小プログラムで同じ入力を64回評価すると、既定設定の`powf`・`tan`は各9種類・8 ULP幅の結果になり、flag付きではそれぞれ1種類・0 ULP幅になった。基本乗算は両設定とも1種類だった。共有前後で数学関数を呼び出す回数が変わるため、追加される誤差を有効にしたまま独立した呼び出し結果のビット一致を要求することは、この検証の目的に適合しない。メモリ安全性の検査と実機での音声比較は個別に記録する。

記録は`miri-float-probe.json`、`miri-float-probe-default.txt`、`miri-float-probe-no-extra-rounding-error.txt`、初回の`miri-c32-shared_cutoff_series_preserves_prepared_and_modulated_audio.json/.txt`、再実行の同名`-no-extra-rounding-error.json/.txt`へ保存した。

C35（`d9a43bad546ce28eff1138ef6ef7cf1f037e5469`）のOscillator・Voice・Filter・Envelope・Volumeと本検証対象の差分はない。重点Miriスクリプトは古いテスト名を修正し、SSE2の2ユニゾン・SINGLE専用経路・ADAAセルの3項目を追加した。

## 再現資料

- [検証条件・全結果](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/measurements.json)。
- [run-miri-c32.py](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/run-miri-c32.py)。
- [report-miri-c32.py](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/report-miri-c32.py)。
- [lib.rs](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/lib.rs)。
- [run-miri-float-probe.py](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/run-miri-float-probe.py)。
- [miri-float-probe.json](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/miri-float-probe.json)。
- [miri-float-probe-default.txt](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/miri-float-probe-default.txt)。
- [miri-float-probe-no-extra-rounding-error.txt](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/miri-float-probe-no-extra-rounding-error.txt)。
- [voice-review-c32.md](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/voice-review-c32.md)。
- [review-c32-voice.diff](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/review-c32-voice.diff)。
- [miri-c32-single_voice_path_preserves_samples_and_state_at_changes.txt](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/miri-c32-single_voice_path_preserves_samples_and_state_at_changes.txt)。
- [miri-c32-all_primitive_tables_include_the_endpoint_cell.txt](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/miri-c32-all_primitive_tables_include_the_endpoint_cell.txt)。
- [miri-c32-paired_unison_matches_scalar_cells_and_crossfades.txt](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/miri-c32-paired_unison_matches_scalar_cells_and_crossfades.txt)。
- [miri-c32-folded_lookup_covers_valid_phase_endpoints.txt](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/miri-c32-folded_lookup_covers_valid_phase_endpoints.txt)。
- [miri-c32-shared_cutoff_series_preserves_prepared_and_modulated_audio.txt](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/miri-c32-shared_cutoff_series_preserves_prepared_and_modulated_audio.txt)。
- [miri-c32-shared_cutoff_series_preserves_prepared_and_modulated_audio-no-extra-rounding-error.txt](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/miri-c32-shared_cutoff_series_preserves_prepared_and_modulated_audio-no-extra-rounding-error.txt)。
- [公開用ソースhash](https://github.com/predicatejp/integral-vsti/wiki/assets/optimization-12h-2026-11-14/V63-final-miri/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。
