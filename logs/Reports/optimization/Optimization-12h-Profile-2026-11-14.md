# 実行命令数から残った処理を確認する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

重いReverb Mixオートメーションで、音声演算と設定配送のどちらが多くの処理を占めるかを分離する。

## 条件

固定main `d937f28`、C02 `96b67a9`、C14 `53b54d4`。標準auto-reverb-mix、48 kHz、256 samples/block、準備2秒の後の4秒（192,000 stereo samples）を共通wrapperで囲み、Callgrind 3.19.0のIrを集計した。Rust 1.99.1、opt-level=3、codegen-units=16、panic=abort。ソース行の帰属用にdebuginfo=2・DWARF4を付けた。実時間の速度比較とは別に実行した。

命令数はCPU時間ではない。分岐予測、依存鎖、cache miss、命令の実行時間を同じ重みで扱うため、採否は別の対応時間測定で判断する。C02でEnvelope更新がVoiceへinlineされたため、両者を合算して比較する。アドレスだけの行は関数名を解決できていない共有ライブラリーの処理を示す。

## 結果

![実行命令数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/profile/instructions.svg)

| 処理 | main 命令/sample | C02 命令/sample | C14 命令/sample |
| --- | ---: | ---: | ---: | ---: |
| voice::Voice::generate_sample | 3817.00 | 3681.81 | 3600.50 |
| oscillator::Oscillator::generate_bandlimited_sample | 2027.27 | 2027.27 | 1452.87 |
| effects::Effects::set_parameters | 1145.00 | 520.00 | 130.00 |
| synth::Synthesizer::set_parameters | 756.00 | 500.00 | 372.00 |
| Unresolved library symbol 0x0000000000152a80 | 372.00 | 272.00 | 272.00 |
| reverb::Reverb::process_sample | 293.00 | 293.00 | 293.00 |
| Unresolved library symbol 0x000000000006f250 | 210.00 | 210.00 | 0.00 |
| Playback::generate_samples | 171.90 | 171.90 | 171.90 |
| Unresolved library symbol 0x0000000000071ac0 | 161.19 | 161.19 | 161.19 |
| limiter::Limiter::process_sample | 106.55 | 106.55 | 106.55 |

全体は1,831,009,605→1,616,704,977→1,292,086,052命令。C14はmainから29.4%減った。Effects設定更新は約1,145→130命令/sample、Synthesizer設定更新は756→372命令/sampleへ減った。

設定配送を削減した後も、発振器・Voiceの生成と変調カットオフの計算が大きく残る。実験B9の独立counterでは、本区間192,000 sample中のカットオフ倍率計算は460,800回（2.4回/sample）だった。共通化による計算回数の削減と実測時間の双方を比較する。同じcall siteを収集の前後で使うと、Callgrindのcalls欄は準備区間も含むことを小さな再現プログラムで確認した。命令数Irとは収集範囲が異なるため、calls欄を本区間のsample数では割らない。

[関数別の全集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/profile/instructions.json)、[C14呼出し回数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/profile/c14-calls.json)、[C14のソース・バイナリーhashとビルド条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/profile/c14-metadata.json)。

## 呼出し回数の収集範囲

[小さな再現プログラム](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/profile/call-count-probe.rs.txt)では、同じcall siteから収集開始前に100回、対象関数の中で200回呼び出す。Callgrind 3.19.0の`--collect-atstart=no --toggle-collect=counted_region`でcalls欄は300となった。`--zero-before=counted_region`を加えても同じだった。命令数Irは収集区間に限定されるため、calls欄の値をIrと同じ区間の呼出し回数として扱わない。

[通常の記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/profile/call-count-shared.txt)、[zero-beforeを加えた記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/profile/call-count-zeroed.txt)。ビルドは`rustc --edition=2024 -C opt-level=3 -C panic=abort call-count-probe.rs`。収集とinstrumentationの区別は[公式マニュアル](https://valgrind.org/docs/manual/cl-manual.html#cl-manual.limits)も参照。
