# DM12：残響末尾のsubnormalとFTZ/DAZ

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

## 3秒burn-inによる独立確認

同じ固定バイナリ・12条件を、wall-clock burn-in 3秒以上、10ブロック、5秒cooldownで事前登録どおり再測定した。準備2秒／測定4秒分・48 kHzと全パラメーターを維持した。全120 runのchecksum・peak・RMS・状態量・遅延が初回と一致した。seedは202611056117。

[[logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM12/tail-arithmetic-cost.png|alt=DM12 3秒確認]]

同じ初期履歴bit列のFTZ/DAZ on/off比較。各型のsubnormalは異なる物理振幅を使う診断条件である。

| 音声型 | 履歴 | FTZ/DAZ off | FTZ/DAZ on |
| --- | --- | ---: | ---: |
| f64 | normal | 1.026503 | 1.047160 |
| f64 | subnormal | 46.421738 | 1.032717 |
| f64 | zero | 1.025436 | 1.028834 |
| mixed32 | normal | 1.543466 | 1.543024 |
| mixed32 | subnormal | 91.436928 | 1.556715 |
| mixed32 | zero | 1.545905 | 1.543679 |

単位はns/stereo frame。図は10試行の平均と個別95%CIを示す。全10比較の対応差・SD・個別95%CI・t値・両側p・Holm補正pは[統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM12/statistics.md.txt)へ保存した。初回との分類変更は0/10件。


- f64のsubnormal履歴 off→on: 46.421738→1.032717 ns/frame、-97.775%（短縮）。
- mixed32のsubnormal履歴 off→on: 91.436928→1.556715 ns/frame、-98.297%（短縮）。

この効果は極小残留値による負荷増大の対照である。FTZ/DAZを既に有効にしている音源の通常処理を同じ割合で短縮する、という意味ではない。

初回と確認は別の無作為化ブロックであり、結果の変化をburn-in長だけの因果効果とは解釈しない。全試行を保持し、外れ値を除去していない。有意差なしは同等性を意味しない。

[全run](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM12-performance.json) · [事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM12-plan.json) · [初回との照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/confirmation/DM12-integrity.json)

## 初回10ms以上の測定と音響条件

通常の音声から十分に減衰したtailは、音声型のsubnormal領域へ入る。今回のCPUでは、その履歴を保持したまま計算すると処理時間が数十倍になった。FTZ/DAZを有効にすると、この退化時のコストは通常値・ゼロ履歴と同程度になった。

[[logs/assets/effects-2026-11-05/delay_modulation/results/tail/long-tail.png|alt=tailの減衰と数値型]]

## 実入力からの減衰

48 kHz、Delay 125 ms＋0.37 sample、feedback 0.6、Mix 50%。chordを1秒入力し、240秒までゼロ入力を続けた。Linear／Lagrange3、f64／音声f32・位置f64の混合精度、FTZ/DAZ on/offの8条件を比較した。グラフは125 ms区間の最大絶対値である。

| 音声型 | 補間 | off：最後の非ゼロ区間の開始 | on：最後の非ゼロ区間の開始 |
|---|---|---:|---:|
| f64 | Linear | 182.375 s | 173.500 s |
| f64 | Lagrange3 | 182.500 s | 173.625 s |
| f32混合 | Linear | 25.625 s | 21.625 s |
| f32混合 | Lagrange3 | 25.625 s | 21.625 s |

FTZ/DAZ on/offを全サンプルでも比較した。最大絶対差はf64が3.479×10⁻³⁰⁸、混合精度が1.827×10⁻³⁸だった。これは通常音量での色付けではなく、極端に小さな数値の扱いによる差である。今回のfeedback 0.6の全条件は最後に厳密なゼロへ到達した。

FTZは演算結果のsubnormalを、DAZは入力operandのsubnormalをゼロとして扱う。この2つを組にして比較した。[IntelのMXCSR説明](https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/set-the-ftz-and-daz-flags.html)。統計計算では一時的に両方をoffへ戻し、実際に格納されたsubnormalと非ゼロ数を数える。RMSも最大値でscaleしてから求め、二乗自体のunderflowで誤ってゼロと表示しないようにした。

## CPU：既に微小な履歴が残った状態を分離（初回10ms以上）

実入力の長い減衰過程を計測時間へ混ぜず、Linear Delayの履歴を次の3種類に設定した。準備2秒、測定4秒、feedback 0.999、入力はゼロ、出力は256フレーム領域を再利用した。

- Normal：全履歴の絶対値を1×10⁻²⁰にする。
- Subnormal：f32は2⁻¹³⁰、f64は2⁻¹⁰³⁰を型のbit列から設定する。
- Zero：厳密なゼロ。

左右は同じ絶対値・反対符号。on/offへ同じbit列を渡す。異なる型のSubnormalはそれぞれの数値領域を検証する対照であり、同じ物理振幅同士の精度比較ではない。

[[logs/assets/effects-2026-11-05/delay_modulation/results/tail/tail-arithmetic-cost.png|alt=履歴の数値領域とCPU]]

| 音声型 | 履歴 | FTZ/DAZ off | FTZ/DAZ on |
|---|---|---:|---:|
| f64 | Normal | 1.023 | 1.009 |
| f64 | Subnormal | 46.481 | 1.015 |
| f64 | Zero | 1.019 | 1.020 |
| f32混合 | Normal | 1.541 | 1.540 |
| f32混合 | Subnormal | 91.440 | 1.547 |
| f32混合 | Zero | 1.543 | 1.547 |

単位ns/stereo frame。12条件、10ブロック、5秒cooldown、seed 2026110512。10比較へ対応t検定とHolm補正を適用した。Subnormalのoff→onはf64で97.82%、混合精度で98.31%短縮した。Normal・Zeroのon/off差は検出しなかった。

offのSubnormal条件では最後の256フレーム・左右512sampleが全てsubnormal、onでは全てゼロだった。これは同じtailを通常音量で維持した比較ではなく、浮動小数点環境を有効に使うことで極小残留値を打ち切った結果である。現行音源のaudio callbackはFTZ/DAZを有効にするため、offの値はその設定を失ったときの実装条件の対照として読む。

再現：[固定Rustソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/snapshots/DM12/main.rs)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/DM12-plan.json)、[全CPU測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/DM12-performance.json)、[統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/tail/statistics.md.txt)、[減衰の指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/tail/audio-metrics.json)、[全サンプルのon/off比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/tail/ftz-difference.json)、[source manifest](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/DM12-source-manifest.json)。

[Delay](Effects-Delay-2026-11-05) · [混合精度と出力格納](Effects-Delay-Precision-2026-11-05)
