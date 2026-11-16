# C03の残存処理を命令数で確認する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

[調査の索引](AVX2-FMA-2026-11-14)

改善対象は、パラメーター配送と発振器の短縮後に残る処理の内訳である。

固定mainとC03を、標準スイートのauto-reverb-mixとslow-padで比較した。48 kHz、256 samples/block、準備2秒の後の4秒（192,000 stereo samples）を共通の`counted_region`で囲む。標準ハーネスの音色・ノート・オートメーションは同じで、引数の型と既知の変更indexだけをAPIへ適応する。mainはgeneric x86_64、C03はAVX2/FMA。Rust 1.99.1、opt-level=3、codegen-units=16、panic=abort、行の帰属用にdebuginfo=2とDWARF4を使用した。

Callgrind 3.19.0のIrのみ集計する。Irは命令の種類や依存関係、cache missの時間を同じ重みで扱うため、実時間の速度比較ではない。calls欄は再利用したcall siteの準備区間も含むため、ここでは本測定区間の呼出し回数に換算しない。この注意は[前回の独立再現](Optimization-12h-Profile-2026-11-14)と同じである。

| ケース | main 命令/sample | C03 命令/sample | 変化 |
| --- | ---: | ---: | ---: |
| auto-reverb-mix | 6,121.84 | 5,051.96 | -17.48% |
| slow-pad | 4,824.86 | 4,248.70 | -11.94% |

![関数群別の命令数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/instructions.svg)

同じ関数に帰属する複数のinline元ファイルのIrを合算した。Voiceの値には内部へ展開されたFilter・Volume・Oscillatorの処理も含まれるため、部品単体の原価とは区別する。

| C03 auto-reverb-mixの関数 | 命令/sample |
| --- | ---: |
| `<standard::voice::Voice>::generate_sample` | 2467.51 |
| `<standard::oscillator::Oscillator>::generate_bandlimited_sample::<true, false>` | 1137.31 |
| `<standard::envelope::Envelope>::update_sample` | 314.99 |
| `<standard::reverb::Reverb>::process_sample` | 283.00 |
| `<standard::Playback>::generate_samples` | 206.90 |
| `tan` | 161.19 |
| `<standard::effects::Effects>::set_parameters` | 134.00 |
| `<standard::limiter::Limiter>::process_sample` | 99.53 |
| `exp2` | 98.40 |
| `<standard::synth::Synthesizer>::apply_parameters` | 77.00 |
| `<standard::effects::Effects>::process_sample` | 65.00 |
| `<standard::eq::Eq>::process_sample` | 7.00 |

[関数ごとの全数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/functions.json)、[図の分類値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/groups.json)、[SHAとビルド条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/metadata.json)、[再現用wrapperとコマンド](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/reproduce.py.txt)。

設定配送を省いた後はVoice生成と帯域波形の読出しが大きい。Envelopeの更新とカットオフの元の数学関数も残っている。次の検討はこれらの重複計算・データ移動に向け、式の変更による精度と実測時間を別々に確認する。


## C03のVoice内部を元モジュールへ分ける

C03の同じ2条件を`--dump-instr=yes`で再収集し、各命令アドレスのDWARF inline chainを`addr2line -a -f -C -i`で復元した。stdarchや標準ライブラリーに帰属する命令も、chain内で最初に現れる音源側のソースへ集める。元のVoice自己Irと、ここで分類したIrの合計は一致する。アドレス付き収集でも全体のIrは先の収集と完全に一致した。

![C03 Voice内部の内訳](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/voice-inline.svg)

| inline元 | auto-reverb-mix 命令/sample | slow-pad 命令/sample |
| --- | ---: | ---: |
| `filter.rs` | 1005.80 | 1137.72 |
| `voice.rs` | 691.90 | 557.54 |
| `oscillator.rs` | 443.70 | 453.62 |
| `envelope.rs` | 168.00 | 129.12 |
| `volume.rs` | 158.10 | 153.14 |
| `unresolved` | 0.00 | 1.34 |

`oscillator.rs`のうち位相更新は、両条件で260.10命令/sampleだった。別関数として呼ばれるEnvelope更新314.99命令/sampleはこの表の外側にあり、Voice内のEnvelope生成・状態照会と区別する。

auto-reverb-mixのFilter内訳は、SVFのステレオ演算472.00、外側のFilter処理266.40、係数の準備151.20、設定同値比較46.40、設定値の妥当性検査32.00命令/sampleなどである。単なるIIR算術だけでなく、毎サンプルの検証・係数cache判定・段数配送が残る。Voice自身では入口関数の行に168.00、3発振器の配送に合計234.60命令/sampleが帰属した。コンパイラーが共通化・移動した命令もあるため、行別数値は最適化の箇所を探す根拠として使い、所要時間へ直接換算しない。

Filterの検証省略・段数特殊化・2Voice並列化は既存のA09/A10・AFX11・AFX13と対象が重なる。今回の結果だけで再採用せず、各案の実時間比較と照合する。次の比較対象は既に準備されたFilter配置とEnvelope更新の候補になる。

[全モジュール・行別の数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/voice-inline.json)、[inline関数別の集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/voice-inline-functions.json)、[帰属処理](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/inline-attribution.py.txt)。

## 再現するための入力

[固定mainからC03への音源差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/c03-source.patch)、[両側共通のハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/standard.rs.txt)、[再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/reproduce.txt)を保存した。標準ハーネスのburn-inと最終音源の準備2秒は収集外である。

## 数学関数と音声の照合

同じCallgrind環境の`dlsym`検証でlibmの0x71ac0が`tan`、0x393d0が`exp2`と一致した。C03の両条件にはtan 161.19、exp2 98.40命令/sampleが残る。libcの0x152a80はmemcpy/memmoveの共通入口であり、main auto-reverb-mixに134命令/sample、C03では0となった。

4実行についてmain/C03の音声fingerprint・peak・RMSも一致した。[照合結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/audio-fingerprints.json)、[アドレス確認結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/libm-address.json)、[小さい確認コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/profile/libm-address.c)。

[記録中のパス表記](AVX2-FMA-Reproduction-Paths-2026-11-14)。
