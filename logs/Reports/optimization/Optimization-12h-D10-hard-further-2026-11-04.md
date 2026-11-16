# Hardクリッパーの状態書込みと処理分岐

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

Hardでは使用しないF2履歴の読書きを省くと、単体4条件で5.92〜9.16%短縮した。Clipper切替を含む12条件の音声はf64/f32とも数値として全サンプル一致した。実シンセ7条件では0.17〜1.77%の有意な短縮を確認し、有意な悪化はなかった。追加の飽和域公式は速度差を検出せず、線形区間を先に処理する案はステレオ・高Gainで遅くなった。

[[logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/performance.png|alt=単体性能]]

比較元は統合途中の固定版`861639c`。ここでは、波形関数への新しい近似を加えず、既存Hardの処理を簡略化した。

## Soft専用のF2履歴を書き込まない

Hardの積分は入力3点から直接求めるため、F2履歴を読まない。しかし共通処理では、HardでもF2履歴のシフト・0の代入・左右コピーを行っていた。これらをコンパイル時の`SOFT`条件で囲み、Hardのコードから除いた。Clipperの変更時はSynthesizerの既存遷移処理がDistortionをresetするため、Softへ戻る際に古い値を使用しない。

変更は`src/distortion.rs`の9行追加・5行削除で、Stateと公開インターフェースは増えない。最適化後のHard関数では、静的命令数が220から212へ、メモリーを宛先とする命令数が17から11へ減った。これらの静的数にはスタックと出力の書込みも含む。実行経路では、ステレオ1サンプルあたり4回のF2書込みが不要になる。

## 飽和域3点の閉形式

ソートした入力を`a≤b≤c`とする。3点全てが線形区間の外にあり、正負が混在する場合だけ、Hardの2階原始関数の二次式から直接ADAA2を求めた。

- `b>0`なら`e=a, w=b−a`
- `b<0`なら`e=c, w=c−b`
- `y=sign(b)·[1−(2e²+2/3)/(w·(c−a))]`

適用条件は`a≤−1, c≥1, |b|≥1, c−a<1e150`。分母は2以上の幅の積となり、非正規化数の除算を避ける。最後の上限は二乗・積のオーバーフローを防ぐ。一般の区間では、既存の正規化CDF積分を使う。

数学上は同じ積分を1回の除算で計算できるが、4条件の実測では有意差が出なかった。追加分岐に見合う改善がないため不採用とする。

## 線形区間をソート前に判定する

3入力が全て±1以内なら、ADAA2は3入力の平均になる。先にこの条件を調べ、ソートを省く案も試した。

線形入力は1.80%短縮した一方、ステレオは3.67%、高Gainは3.52%遅くなった。関数の静的命令数は220から259へ増え、追加のレジスター退避も発生した。改善より大きい悪化があるため不採用とする。

## 数値検証

| 候補 | 単体走査 | 12条件のf64最大差 | 12条件のf32最大差 |
|---|---|---:|---:|
| F2書込み削除 | 演算式を維持 | 0 | 0 |
| 飽和域閉形式 | 200万組×3更新、最大1.11e−15 | 1.77636e−14 | 0 |
| 線形区間の先行処理 | 200万組×3更新、最大2.22e−16 | 1.42109e−14 | 0 |

単体走査は入力のスケール1e−5〜1e154とFTZを含む。音声は44.1/48/96kHz・各6秒で、急速なGain・Filter・Clipper切替、Noise、最大Voiceを含む。F2書込み削除と線形区間案では、最適化ビルドのDSPテスト92件も成功した。

線形区間案については、32同位相Voice・各3Sine +12dB・Master +12dB・LP2/Q10・Mix 1%/50%を含む高振幅63条件も各12秒比較した。f64最大差は3.63798e−12、f32は全条件で数値として全サンプル一致した。

## 単体の処理時間

CPU0、48kHz、4秒分のステレオ音声を生成。10ブロック、各実行10ms以上のburn-in、ブロック間5秒cooldown。ケースと前後をブロック内で無作為化し、対応のある両側t検定と各候補4条件のHolm補正を使った。図の誤差線は個別の対応差の95%信頼区間。

`tail`は飽和域閉形式、`state`はF2書込み削除、`direct`は線形区間の先行処理。単位はステレオ1サンプルあたりns。

| 候補 | ケース | 前 | 後 | 時間差 | Holm p |
|---|---|---:|---:|---:|---:|
| tail | hard-linear | 6.5317 | 6.5337 | +0.030% | 1 |
| tail | hard-mono | 6.5869 | 6.5429 | -0.668% | 1 |
| tail | hard-stereo | 6.5298 | 6.5834 | +0.820% | 1 |
| tail | hard-fast-drive | 6.7208 | 6.7054 | -0.230% | 1 |
| state | hard-linear | 6.5588 | 6.0664 | -7.507% | 7.453e-08 |
| state | hard-mono | 6.5627 | 5.9618 | -9.156% | 3.03e-06 |
| state | hard-stereo | 6.6117 | 6.1783 | -6.556% | 1.09e-05 |
| state | hard-fast-drive | 6.7819 | 6.3802 | -5.924% | 3.877e-06 |
| direct | hard-linear | 6.5390 | 6.4211 | -1.802% | 0.01429 |
| direct | hard-mono | 6.5678 | 6.5854 | +0.268% | 0.7133 |
| direct | hard-stereo | 6.5572 | 6.7978 | +3.669% | 0.0001541 |
| direct | hard-fast-drive | 6.8070 | 7.0464 | +3.518% | 0.001008 |

## F2書込み削除の実シンセ比較

Hard lead、Noise Gain 0/9dB、通常・高Gainのステレオ、8/32Voice高Gainの7条件を追加した。乱数は各Playbackの作成時に固定し、10ブロック・10ms以上burn-in・5秒cooldownで比較した。Holm補正は7条件に適用した。

[[logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/synth-performance.png|alt=実シンセ性能]]

| ケース | 前 ns/sample | 後 ns/sample | 時間差 | Holm p |
|---|---:|---:|---:|---:|
| hard-lead | 57.9403 | 57.5170 | -0.731% | 2.22e-05 |
| hard-noise0 | 128.4060 | 126.1364 | -1.768% | 1.415e-05 |
| hard-noise9 | 137.7822 | 135.4232 | -1.712% | 7.328e-07 |
| hard-stereo-normal | 245.2011 | 244.7202 | -0.196% | 0.08239 |
| hard-stereo-drive | 269.0772 | 268.6740 | -0.150% | 0.2285 |
| hard-drive-8voices | 559.5697 | 558.6274 | -0.168% | 0.015 |
| hard-drive-32voices | 2046.2827 | 2041.2888 | -0.244% | 0.01534 |

Hard lead、Noise 2条件、8/32Voiceの高Gainに有意な短縮が出た。通常・高Gainの4Voiceステレオでは差を検出せず、有意な悪化はなかった。演算式を維持し、使わない書込みだけを除く変更を採用候補とする。候補コミットは`62f4cd2`。

[全測定・統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/state-synth-performance.json)、[測定ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/synth-harness.rs)、[比較前ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/state-synth-before.patch)、[比較後ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/state-synth-after.patch)。パッチは`27ecc45`へ適用する。

## 再現資料

- 全測定: [飽和域](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/hard-tail-component-paired.json)、[状態書込み](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/hard-state-component-paired.json)、[線形区間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/hard-direct-component-paired.json)
- 各候補の`-before-source-from-27ecc45.patch`と`-after-source-from-27ecc45.patch`は、比較元`27ecc45`からの実測ソース差分。`-candidate.patch`は`861639c`からの候補単独の差分。
- 音声: [状態書込み](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/state-stress-audio.json)、[飽和域](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/tail-stress-audio.json)、[線形区間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/direct-stress-audio.json)、[線形区間の高振幅](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/direct-high-output-audio.json)
- [アセンブリ集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/hard-assembly.json)、[変更前Hard関数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/hard-state-before-function.s)、[書込み削除後](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/hard-state-after-function.s)、[線形区間案](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/hard-direct-after-function.s)
- [飽和域の数値検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/hard-tail-accuracy.rs)、[線形区間の数値検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/hard-direct-accuracy.rs)、[高振幅試験](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D10-hard-further/assets/distortion-hard-further/high-output-hard-main.rs)
