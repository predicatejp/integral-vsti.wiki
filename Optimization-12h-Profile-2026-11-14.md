# 実行命令数から残った処理を確認する

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

重いReverb Mixオートメーションで、音声演算と設定配送のどちらが多くの処理を占めるかを分離する。

## 条件

固定main d937f28とC02 96b67a9。標準auto-reverb-mix、48 kHz、256 samples/block、準備2秒の後の4秒（192,000 stereo samples）を共通wrapperで囲み、Callgrind 3.19.0のIrを集計した。Rust 1.99.1、opt-level=3、codegen-units=16、panic=abort。ソース行の帰属用にdebuginfo=2・DWARF4を付けた。実時間の速度比較とは別に実行した。

命令数はCPU時間ではない。分岐予測、依存鎖、cache miss、命令の実行時間を同じ重みで扱うため、採否は別の対応時間測定で判断する。C02でEnvelope更新がVoiceへinlineされたため、両者を合算して比較する。

## 結果

![実行命令数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/assets/optimization-12h-2026-11-14/profile/instructions.svg)

| 処理 | main 命令/sample | C02 命令/sample |
| --- | ---: | ---: |
| voice::Voice::generate_sample | 3817.00 | 3681.81 |
| oscillator::Oscillator::generate_bandlimited_sample | 2027.27 | 2027.27 |
| effects::Effects::set_parameters | 1145.00 | 520.00 |
| synth::Synthesizer::set_parameters | 756.00 | 500.00 |
| libm | 509.59 | 509.59 |
| libc / other | 372.00 | 272.00 |
| reverb::Reverb::process_sample | 293.00 | 293.00 |
| Playback::generate_samples | 171.90 | 171.90 |
| limiter::Limiter::process_sample | 106.55 | 106.55 |
| parameters::control_kind | 94.00 | 94.00 |

全体は1,831,009,605→1,616,704,977命令（約11.7%減）。Effects設定更新は約1,145→520命令/sample、Synthesizer設定更新は756→500命令/sampleへ減った。帯域波形読出しの命令数は変わらず、Voiceと発振器の配列・係数読出しが次の調査対象となる。

[関数別の全集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/assets/optimization-12h-2026-11-14/profile/instructions.json)。
