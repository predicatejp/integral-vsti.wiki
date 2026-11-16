# Distortionの内部呼出しで配列のスタック往復を省く

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

Distortion内部の左右入力を2個の`f64`引数にし、出力を`(f64, f64)`で返すと、標準スイートでHard leadは7.76%、Soft bassは3.19%、Gain/Mixオートメーションは1.68〜2.11%短縮した。一方、Clipper=NoneのSineは7.24%、Pan/Volumeオートメーションは0.47〜0.77%悪化した。音声69条件はf64/f32とも数値として全サンプル一致した。悪化する条件があるため、全体への採用は保留する。

[[logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/performance.png|alt=性能]]

## 課題と変更

比較元は系列処理を含む統合途中の固定版`0699d82`。HardのF2書込み削除とは独立した比較である。

非inlineの`process_adaa_sample`に`[f64;2]`を引数・戻り値として渡すと、測定に使用するRustコンパイラは入力と出力にスタック領域を用意した。この境界だけを入力2個の`f64`、戻り値`(f64,f64)`に変えると、XMMレジスターで受け渡せる。外側の`process_sample`は引き続き`[f64;2]`を受け取り、同じ型を返す。数式、計算順序、状態更新は同じで、追加のunsafeはない。変更は1ファイル20行追加・8行削除。

## LinuxとWindowsの機械語

公開関数の左右結果を加算する小さなプローブを、同じ`-C opt-level=3`でコンパイルした。HardとSoftは同じ呼出し形式になる。

| 項目 | 変更前 | 変更後 |
|---|---:|---:|
| Linux呼出し側スタック確保 | 40 B | 8 B（整列用） |
| Windows MSVC呼出し側スタック確保 | 72 B | 40 B（shadow space・整列） |
| 入力を渡すための明示的なstore | 2 | 0 |
| 出力を受け取るための明示的なload | 2 | 0 |

[Linux変更前](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/before-x86_64-unknown-linux-gnu.s)、[変更後](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/after-x86_64-unknown-linux-gnu.s)、[Windows変更前](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/before-x86_64-pc-windows-msvc.s)、[変更後](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/after-x86_64-pc-windows-msvc.s)。`probe-template.rs`の`DISTORTION_PATH`を対象`src/distortion.rs`へ置き換え、`rustc --edition 2024 --crate-type lib -C opt-level=3 --emit asm --target TARGET`で再現できる。

実測バイナリのVoice.generate_sample、Voice.generate_samplesは、アドレスを正規化した命令列が前後で完全一致した。Synthesizer.generate_samplesは676命令から636命令へ、スタック確保は1720 Bから1672 Bへ減った。None側の演算数増加は見られず、レジスターとスタック配置が変わった。Noneで測定した悪化がコード配置の影響かどうかは、追加の切り分けが必要である。

## 呼出し形式の切り分け

外側のmatchを変更前と同じ形に戻した案もコンパイルしたが、VoiceとSynthesizerの命令列・配置は最初のScalarPair案と同じになったため、重複する性能測定は行わなかった。

入力だけscalarにする案と、戻り値だけtupleにする案も機械語で比較した。Synthesizer.generate_samplesの命令数はそれぞれ636・666、両方ともスタック確保1672 Bで、None側のレジスターとスタック配置も変わった。片側変更だけでNoneへの影響を防げる根拠は得られなかった。これらは機械語の切り分け実験で、実測の採用候補には加えていない。

## 数値検証

44.1/48/96kHz、各6秒の標準57条件とstress12条件で、f64出力・f32変換後出力の最大絶対差は全て0。stressはNoise、32Voice、3発振器、急速なGain/Clipper/Filter変更、停止後の再発音を含む。最適化ビルドのDSPテスト95件も成功した。

## 処理時間

CPU0、48kHz、1回4秒分の音声生成、10ブロック。各実行10ms以上のburn-in、ブロック間5秒cooldown。各ブロックで実装前後とケースを無作為化し、対応のある両側t検定と19条件のHolm補正を行った。誤差線は個別の対応差の95%信頼区間。通常音色は比較元の`Synthesizer.generate_samples`を使い、連続オートメーションは1サンプル処理を使う。図と表はmsではなくステレオ1サンプルあたりnsの実測値を基にしている。

| ケース | 前 ns/sample | 後 ns/sample | 時間差 | Holm p |
|---|---:|---:|---:|---:|
| sine-mono | 16.2471 | 17.4230 | +7.238% | 6.146e-06 |
| saw-bass | 35.3501 | 35.4126 | +0.177% | 0.5607 |
| triangle-pluck | 55.9241 | 56.0479 | +0.221% | 0.1826 |
| square-lead | 33.9194 | 33.8116 | -0.318% | 1 |
| saw-chords | 188.3887 | 188.3278 | -0.032% | 1 |
| slow-pad | 282.3365 | 282.4734 | +0.048% | 1 |
| three-osc-keys | 185.9160 | 185.1525 | -0.411% | 0.5607 |
| phase-mod-bell | 113.2182 | 112.4594 | -0.670% | 0.02828 |
| soft-bass | 44.7879 | 43.3609 | -3.186% | 1.125e-06 |
| hard-lead | 39.5665 | 36.4961 | -7.760% | 8.054e-10 |
| idle-pad | 0.9669 | 0.9704 | +0.362% | 1 |
| auto-cutoff | 243.8668 | 245.0476 | +0.484% | 0.2577 |
| auto-resonance | 262.6481 | 263.3833 | +0.280% | 1 |
| auto-drive | 485.0668 | 474.8183 | -2.113% | 2.053e-06 |
| auto-mix | 482.5797 | 474.4913 | -1.676% | 0.004718 |
| auto-pan | 272.2298 | 274.3305 | +0.772% | 0.003953 |
| auto-volume | 259.2897 | 260.4956 | +0.465% | 0.002705 |
| auto-width | 265.7872 | 266.6373 | +0.320% | 0.4116 |
| auto-phase-mod | 161.5946 | 161.2580 | -0.208% | 1 |

標準ケースにはNoneの条件も含めたため、Distortion有効時の短縮だけで採用を判断していない。差を検出しなかったケースは同等性を証明するものではない。

## 再現資料

- [全測定・統計量・固定ソースとバイナリSHA](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/performance.json)
- [測定ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/standard.rs)、[候補単独差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/candidate.patch)
- [比較前ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/before-from-27ecc45.patch)、[比較後ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/after-from-27ecc45.patch)は`27ecc45`へ適用する。
- [標準音声57条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/standard-audio.json)、[stress音声12条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/stress-audio.json)、[DSPテスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/dsp-tests.log)
- [機械語プローブ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D12-scalar-pair/assets/distortion-scalar-pair/probe-template.rs)。実測バイナリのVoice/Synthesizer命令列も同ディレクトリへ保存した。
