# R61: 発音終了後の分岐をcold pathとして配置する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

発音終了後のCPU時間を66.40〜84.91%、標準のPhase Mod Bellを5.58%削減した。Saw Bassに0.138%の増加が残ったが、絶対時間では+0.048824 ns/frameと小さく、PM Bellの−4.613863 ns/frame、停止後の−2.736〜87.307 ns/frameに対して十分小さい。音声と状態のビット一致、製品11行の追加規模も考慮し、この候補を採用した。

R60は発音終了後の定常負荷を66.56〜86.23%削減したが、標準3条件で0.34〜2.09%の悪化が残った。R61では同じ休止分岐に`std::hint::cold_path()`を1行追加し、発音中の経路を優先するコード配置へ変えた場合の追加費用を調べる。

比較元は `4f5df638c64e63d05e01129f7aa13f573cca38cb`、候補はVoiceの11行追加である。新しいState・helper・依存はない。休止する条件、次サンプルの状態、Distortion履歴の処理はR60と同じである。R60の全測定結果は独立した実験として保持する。

## MSRVと意味

`cold_path`はRust 1.95.0で安定化された。これはコンパイラへの実行頻度のヒントであり、生成コードや性能改善を保証しない。[公式API](https://doc.rust-lang.org/std/hint/fn.cold_path.html)、[Rust 1.95の実装](https://github.com/rust-lang/rust/blob/1.95.0/library/core/src/hint.rs#L768-L772)で仕様を確認し、MSRVの `cargo +1.95.0 build --locked --lib` でライブラリをビルドした。通常のnativeテスト112件も成功した。

## 精度

| 比較 | 条件数 | チャンネルサンプル数 | f64最大絶対差 | f32最大絶対差 | ビット差 |
|---|---:|---:|---:|---:|---:|
| 標準演奏・オートメーション | 69 | 51,915,600 | 0 | 0 | 0 |
| 高負荷・急速な設定変更 | 12 | 9,028,800 | 0 | 0 | 0 |
| 可変長・系列境界 | 9 | 6,771,600 | 0 | 0 | 0 |

各条件は44.1/48/96 kHz・6秒。符号付きゼロまで一致した。時刻や振幅を補正せず、そのまま比較している。

[[logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/audio-standard/absolute-error.png|alt=標準条件の絶対誤差]]

全状態の比較は44.1/44.1005/48/96 kHz、3位相モード、5波形、4種類の独立release設定を組み合わせた240設定、122,880区間・10,068,720frameで行った。Voice以下の全フィールドを再帰的に記録し、f64は`to_bits()`、共有テーブルは参照先の数値metadataを比較した。Envelopeの時計・pending、3発振器の位相・Noise乱数、FilterとDistortion履歴まで一致した。構造体paddingは読んでいない。

さらにPolyphonyの32→1→32変更、停止後の未使用枠RESET、後続の同時刻Note On→Offを含む12設定、12,288区間・1,011,492frameで、全32Voiceを含むSynthesizerの全状態・出力がビット一致した。

## 性能の事前固定条件

標準23条件と発音終了後6条件を独立familyとして、各20ブロック、ブロック間5秒、各実行burn-in最低10ms、変更前後・ケースをブロック内で無作為順にする。48kHz、ホスト256sample、準備2秒後の4秒分を生成する。対応のあるt検定とfamily内Holm補正を用いる。固定seedは標準62062、停止後62063。外れ値や不利な条件を除かず、全測定を保存する。

発音終了後の6条件はSine/1Voice、Saw/1Voice、Saw/8Voice、Noise/8Voice、Noise/32Voice、Sine/32Voice。Unison=1、Detune=0、Filter=None、Clipper=None、Osc1のみ0dB、Master=-6dB、両release=100ms。全Voiceを準備区間で発音させ、0.1秒にNote Offする。測定区間の出力はゼロであり、発音履歴を持つ停止済みVoiceの処理時間を測る。

固定した候補・測定条件は [pre-registration.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/pre-registration.json)、精度結果は [precision-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/precision-summary.json)、測定用source/binary hashは [prepared-benchmarks.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/prepared-benchmarks.json) に保存した。

## 性能結果と判断

| Family | 有意改善 | 有意悪化 | 差未検出 |
|---|---:|---:|---:|
| 標準23条件 | 1 | 1 | 21 |
| 発音終了後6条件 | 6 | 0 | 0 |

| 条件 | Before ns/frame | After ns/frame | 差 ns/frame | 相対差 |
|---|---:|---:|---:|---:|
| 標準・Saw Bass | 35.281567 | 35.330391 | +0.048824 | +0.138% |
| 標準・Phase Mod Bell | 82.648609 | 78.034746 | −4.613863 | −5.583% |
| 停止後・Sine 1Voice | 4.141883 | 1.387684 | −2.754199 | −66.50% |
| 停止後・Saw 1Voice | 4.121263 | 1.384840 | −2.736423 | −66.40% |
| 停止後・Saw 8Voice | 26.884789 | 4.643425 | −22.241364 | −82.73% |
| 停止後・Noise 8Voice | 26.643636 | 4.657717 | −21.985919 | −82.52% |
| 停止後・Noise 32Voice | 102.491020 | 15.470676 | −87.020344 | −84.91% |
| 停止後・Sine 32Voice | 102.824176 | 15.517525 | −87.306651 | −84.91% |

Saw Bassの対応差95%区間は+0.021127〜+0.076520 ns/frame、Holm補正p=0.034239。微小でも検出された増加として扱う。Phase Mod Bellの対応差95%区間は−4.870397〜−4.357328 ns/frame、Holm補正p=5.97×10⁻¹⁸。停止後の6条件も全てfamily内Holm補正後に有意となった。

[[logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/standard-performance.png|alt=標準23条件の処理時間差]]

[[logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/post-release-performance.png|alt=発音終了後6条件の処理時間差]]

R60で有意悪化したSine Mono・Saw Chords・Hard Leadは、R61では有意差を検出しなかった。これは同等性の証明ではなく、異なる試験間の差そのものに有意性を主張するものでもない。R61と固定比較元の測定を基に、発音中の微小な増加を受け入れて大きい停止後の削減を得る判断とした。停止後の削減率を発音中の通常負荷の改善率として扱わない。

全29条件の統計量は [統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/statistics.md.txt)、ブロックごとの全値・実行順・コンパイラ・source/binary hashは [standard-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/standard-paired.json) と [post-release-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/post-release-paired.json) に保存した。

## 採用コミットとの対応

採用コミットは `4aa7f97eb39324644ef9dd13d0eba16ff00f8f51`。測定候補と採用コミットの `src/voice.rs` はバイト単位で一致し、追加されたSynthesizerの差分はテストモジュール内だけである。測定ソースとコミットの対応、差分のhash、回帰確認は [採用記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/adoption.json) に記録した。

## 持続する回帰試験

既存のサンプル単位対系列単位の比較を40から50stepsへ延長した。Filter=None、両Release=0の条件でNote On→Off→複数の無音系列→再Note Onを追加し、途中でModを0へ切り替えてPMと通常の両経路を通す。出力の`to_bits()`と発音数の比較を継続し、無音区間の出力0・発音数0も明示的に確認する。テスト差分は+12/−1行、通常コンパイラとMSRV1.95で成功した。

## 添付資料

- [再現スクリプト・測定時ソース・固定条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/reproduction.tar.gz)
- [製品の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/candidate.patch)
- [持続回帰テストの差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/regression-test.patch)
- [Voice全状態の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/state-precision.json)
- [Synthesizer全状態の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/synth-state-precision.json)
- [標準69条件の全精度結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/audio-standard/audio.json)
- [急変12条件の全精度結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/audio-stress/audio.json)
- [可変長9条件の全精度結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/R61-post-release-cold/audio-batch/audio.json)
