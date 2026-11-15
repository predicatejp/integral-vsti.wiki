| 区分 | 追加 | 削除 | 差引 |
|---|---:|---:|---:|
| 製品コード | 1075 | 316 | +759 |
| 回帰テスト | 711 | 52 | +659 |
| 標準ベンチマーク | 53 | 15 | +38 |
| README | 11 | 3 | +8 |
| その他 | 2 | 2 | +0 |

| State／読出し設定 | main bytes | 変更後 bytes | 差引 |
|---|---:|---:|---:|
| OscillatorState | 1144 | 856 | -288 |
| EnvelopeState | 128 | 136 | +8 |
| SvfState | 72 | 72 | +0 |
| FilterState | 288 | 288 | +0 |
| DistortionState | 64 | 64 | +0 |
| VoiceState | 4408 | 3560 | -848 |
| SynthesizerState | 141536 | 114408 | -27128 |
| Bank | 80 | 32 | -48 |
| Selection | 24 | 32 | +8 |

| 製品ファイル | 本体追加 | 本体削除 | テスト追加 | テスト削除 |
|---|---:|---:|---:|---:|
| `src/distortion.rs` | 89 | 33 | 57 | 0 |
| `src/envelope.rs` | 172 | 38 | 142 | 24 |
| `src/filter.rs` | 93 | 7 | 4 | 0 |
| `src/oscillator.rs` | 100 | 47 | 47 | 1 |
| `src/oscillator/adaa.rs` | 6 | 6 | 0 | 0 |
| `src/oscillator/wavetable.rs` | 13 | 7 | 2 | 3 |
| `src/parameters.rs` | 43 | 32 | 1 | 5 |
| `src/plugin.rs` | 76 | 46 | 0 | 0 |
| `src/synth.rs` | 197 | 44 | 303 | 11 |
| `src/tests.rs` | 0 | 0 | 96 | 0 |
| `src/voice.rs` | 286 | 56 | 30 | 0 |
