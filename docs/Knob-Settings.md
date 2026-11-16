# 全ノブの設定

[音源仕様](Instrument-Reference#gui) · [目盛と換算式](Knob-Scales) · [技術資料](Technical-Guide)

設定の定義元は[`src/parameters.rs`](https://github.com/predicatejp/integral-vsti/blob/main/src/parameters.rs)と[`src/editor.rs`](https://github.com/predicatejp/integral-vsti/blob/main/src/editor.rs)です。全118ノブを、共有する33種類の設定規則と対応付けています。3スロットにある各エフェクトの設定も含みます。

## 共通規則

- 操作値は整数tick。指針と目盛の角度は `135° + 270° × tick / 最大tick`。
- 長い目盛は端点と中立値。中立値は0 cent・0 dB・Pan中央・Detune/Feedbackの0・Sizeの100%。初期値とは区別します。
- 値の円弧は中立値から伸びます。中立値のない軸とVolumeは最小値から伸びます。
- ガイド半径25.584 px、長い目盛の外端31.488 px／線幅1.968 px、短い目盛の外端29.520 px／線幅0.984 px。
- 目盛間の弧長は6 px以上。全725箇所の最小間隔は6.345356 pxです。
- 吸着は全91箇所。80 pxの内部区間へ下側から0、上側から80、吸着点から開始した場合は40で入り、対応する端から抜けます。端点は吸着しません。
- 対数ノブは少数の整数tickと実値の対応点を定義し、区間内を対数補間します。[4種類の対応表と式](Knob-Scales#対数ノブの整数tick換算)を参照してください。

[全設定TSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/docs/assets/integral/knob-settings-current.tsv) · [検証記録](Knob-Validation-2026-11-13)

## 全118ノブの対応

| Index | パラメーター名 | 表示 | 規則 | 初期値 | 初期tick |
| ---: | --- | --- | --- | --- | ---: |
| 1 | Attack | A | [K01](#k01) | 10 ms | 101 |
| 2 | Hold | H | [K01](#k01) | 0 ms | 0 |
| 3 | Decay | D | [K01](#k01) | 100 ms | 201 |
| 4 | Sustain | S | [K02](#k02) | 0.7  | 70 |
| 5 | Release | R | [K01](#k01) | 100 ms | 201 |
| 6 | Unison | Uni | [K03](#k03) | 1  | 0 |
| 7 | Detune | Det | [K04](#k04) | 0 cent | 0 |
| 8 | Polyphony | Poly | [K05](#k05) | 1  | 0 |
| 10 | Cutoff | F | [K06](#k06) | 4800 cent | 720 |
| 11 | Resonance | Res | [K07](#k07) | 1  | 50 |
| 13 | Volume | Vol | [K08](#k08) | 0 dB | 600 |
| 14 | Cutoff Attack | A | [K01](#k01) | 10 ms | 101 |
| 15 | Cutoff Hold | H | [K01](#k01) | 0 ms | 0 |
| 16 | Cutoff Decay | D | [K01](#k01) | 100 ms | 201 |
| 17 | Cutoff Sustain | S | [K02](#k02) | 0.7  | 70 |
| 18 | Cutoff Release | R | [K01](#k01) | 100 ms | 201 |
| 19 | Cutoff Amount | Amt | [K09](#k09) | 0 cent | 480 |
| 20 | Width | Width | [K10](#k10) | 0 % | 0 |
| 21 | Pan | Pan | [K11](#k11) | 0 % | 100 |
| 22 | Osc1 Volume | Vol | [K08](#k08) | 0 dB | 600 |
| 24 | Osc2 Tune | Tune | [K12](#k12) | 0 cent | 240 |
| 25 | Osc2 Volume | Vol | [K08](#k08) | −∞ dB | 0 |
| 27 | Osc3 Tune | Tune | [K12](#k12) | 0 cent | 240 |
| 28 | Osc3 Volume | Vol | [K08](#k08) | −∞ dB | 0 |
| 29 | Osc2 Mod | Mod | [K13](#k13) | 0 % | 0 |
| 30 | Osc3 Mod | Mod | [K13](#k13) | 0 % | 0 |
| 32 | Effect 1 Gain | Gain | [K14](#k14) | 0 dB | 0 |
| 33 | Effect 1 Mix | Mix | [K10](#k10) | 100 % | 100 |
| 35 | EQ Low Frequency | Low F | [K15](#k15) | 250 Hz | 110 |
| 36 | EQ Low Gain | Low G | [K16](#k16) | 0 dB | 180 |
| 37 | EQ Mid Frequency | Mid F | [K15](#k15) | 1000 Hz | 170 |
| 38 | EQ Mid Gain | Mid G | [K16](#k16) | 0 dB | 180 |
| 39 | EQ Mid Q | Mid Q | [K17](#k17) | 1  | 100 |
| 40 | EQ High Frequency | High F | [K15](#k15) | 4000 Hz | 230 |
| 41 | EQ High Gain | High G | [K16](#k16) | 0 dB | 180 |
| 46 | Effect 2 Gain | Gain | [K14](#k14) | 0 dB | 0 |
| 47 | Effect 2 Mix | Mix | [K10](#k10) | 100 % | 100 |
| 49 | Effect 3 Gain | Gain | [K14](#k14) | 0 dB | 0 |
| 50 | Effect 3 Mix | Mix | [K10](#k10) | 100 % | 100 |
| 51 | Effect 1 Delay Time | Time | [K18](#k18) | 5  | 5 |
| 52 | Effect 1 Feedback | Fdbk | [K10](#k10) | 35 % | 35 |
| 53 | Effect 1 Delay Mix | Mix | [K10](#k10) | 25 % | 25 |
| 54 | Effect 2 Delay Time | Time | [K18](#k18) | 5  | 5 |
| 55 | Effect 2 Feedback | Fdbk | [K10](#k10) | 35 % | 35 |
| 56 | Effect 2 Delay Mix | Mix | [K10](#k10) | 25 % | 25 |
| 57 | Effect 3 Delay Time | Time | [K18](#k18) | 5  | 5 |
| 58 | Effect 3 Feedback | Fdbk | [K10](#k10) | 35 % | 35 |
| 59 | Effect 3 Delay Mix | Mix | [K10](#k10) | 25 % | 25 |
| 63 | Effect 1 Reverb Decay | Dec | [K19](#k19) | 2 s | 130 |
| 64 | Effect 1 Reverb Damping | Damp | [K20](#k20) | 6000 Hz | 202 |
| 65 | Effect 1 Reverb Size | Size | [K21](#k21) | 100 % | 50 |
| 66 | Effect 1 Reverb Mix | Mix | [K10](#k10) | 25 % | 25 |
| 67 | Effect 2 Reverb Decay | Dec | [K19](#k19) | 2 s | 130 |
| 68 | Effect 2 Reverb Damping | Damp | [K20](#k20) | 6000 Hz | 202 |
| 69 | Effect 2 Reverb Size | Size | [K21](#k21) | 100 % | 50 |
| 70 | Effect 2 Reverb Mix | Mix | [K10](#k10) | 25 % | 25 |
| 71 | Effect 3 Reverb Decay | Dec | [K19](#k19) | 2 s | 130 |
| 72 | Effect 3 Reverb Damping | Damp | [K20](#k20) | 6000 Hz | 202 |
| 73 | Effect 3 Reverb Size | Size | [K21](#k21) | 100 % | 50 |
| 74 | Effect 3 Reverb Mix | Mix | [K10](#k10) | 25 % | 25 |
| 75 | Effect 1 Chorus Time | Time | [K22](#k22) | 20 ms | 199 |
| 76 | Effect 1 Chorus Depth | Depth | [K23](#k23) | 2 ms | 200 |
| 77 | Effect 1 Chorus Rate | Rate | [K24](#k24) | 0.7 Hz | 65 |
| 78 | Effect 1 Chorus Detune | Det | [K25](#k25) | 0  | 100 |
| 79 | Effect 1 Chorus Feedback | Fdbk | [K26](#k26) | 0 % | 95 |
| 80 | Effect 1 Chorus Mix | Mix | [K10](#k10) | 50 % | 50 |
| 81 | Effect 2 Chorus Time | Time | [K22](#k22) | 20 ms | 199 |
| 82 | Effect 2 Chorus Depth | Depth | [K23](#k23) | 2 ms | 200 |
| 83 | Effect 2 Chorus Rate | Rate | [K24](#k24) | 0.7 Hz | 65 |
| 84 | Effect 2 Chorus Detune | Det | [K25](#k25) | 0  | 100 |
| 85 | Effect 2 Chorus Feedback | Fdbk | [K26](#k26) | 0 % | 95 |
| 86 | Effect 2 Chorus Mix | Mix | [K10](#k10) | 50 % | 50 |
| 87 | Effect 3 Chorus Time | Time | [K22](#k22) | 20 ms | 199 |
| 88 | Effect 3 Chorus Depth | Depth | [K23](#k23) | 2 ms | 200 |
| 89 | Effect 3 Chorus Rate | Rate | [K24](#k24) | 0.7 Hz | 65 |
| 90 | Effect 3 Chorus Detune | Det | [K25](#k25) | 0  | 100 |
| 91 | Effect 3 Chorus Feedback | Fdbk | [K26](#k26) | 0 % | 95 |
| 92 | Effect 3 Chorus Mix | Mix | [K10](#k10) | 50 % | 50 |
| 93 | Effect 1 Phaser Center | Center | [K27](#k27) | 1000 Hz | 250 |
| 94 | Effect 1 Phaser Depth | Depth | [K28](#k28) | 1200 cent | 120 |
| 95 | Effect 1 Phaser Rate | Rate | [K24](#k24) | 0.5 Hz | 45 |
| 96 | Effect 1 Phaser Feedback | Fdbk | [K26](#k26) | 50 % | 145 |
| 97 | Effect 1 Phaser Mix | Mix | [K10](#k10) | 50 % | 50 |
| 98 | Effect 2 Phaser Center | Center | [K27](#k27) | 1000 Hz | 250 |
| 99 | Effect 2 Phaser Depth | Depth | [K28](#k28) | 1200 cent | 120 |
| 100 | Effect 2 Phaser Rate | Rate | [K24](#k24) | 0.5 Hz | 45 |
| 101 | Effect 2 Phaser Feedback | Fdbk | [K26](#k26) | 50 % | 145 |
| 102 | Effect 2 Phaser Mix | Mix | [K10](#k10) | 50 % | 50 |
| 103 | Effect 3 Phaser Center | Center | [K27](#k27) | 1000 Hz | 250 |
| 104 | Effect 3 Phaser Depth | Depth | [K28](#k28) | 1200 cent | 120 |
| 105 | Effect 3 Phaser Rate | Rate | [K24](#k24) | 0.5 Hz | 45 |
| 106 | Effect 3 Phaser Feedback | Fdbk | [K26](#k26) | 50 % | 145 |
| 107 | Effect 3 Phaser Mix | Mix | [K10](#k10) | 50 % | 50 |
| 109 | Effect 1 Compressor Threshold | Thrs | [K29](#k29) | -18 dB | 420 |
| 110 | Effect 1 Compressor Ratio | Ratio | [K30](#k30) | 4  | 30 |
| 111 | Effect 1 Compressor Attack | A | [K01](#k01) | 10 ms | 101 |
| 112 | Effect 1 Compressor Release | R | [K01](#k01) | 100 ms | 201 |
| 113 | Effect 1 Compressor Knee | Knee | [K31](#k31) | 6 dB | 60 |
| 114 | Effect 1 Compressor Makeup | Gain | [K32](#k32) | 0 dB | 0 |
| 115 | Effect 1 Compressor Mix | Mix | [K10](#k10) | 100 % | 100 |
| 116 | Effect 2 Compressor Threshold | Thrs | [K29](#k29) | -18 dB | 420 |
| 117 | Effect 2 Compressor Ratio | Ratio | [K30](#k30) | 4  | 30 |
| 118 | Effect 2 Compressor Attack | A | [K01](#k01) | 10 ms | 101 |
| 119 | Effect 2 Compressor Release | R | [K01](#k01) | 100 ms | 201 |
| 120 | Effect 2 Compressor Knee | Knee | [K31](#k31) | 6 dB | 60 |
| 121 | Effect 2 Compressor Makeup | Gain | [K32](#k32) | 0 dB | 0 |
| 122 | Effect 2 Compressor Mix | Mix | [K10](#k10) | 100 % | 100 |
| 123 | Effect 3 Compressor Threshold | Thrs | [K29](#k29) | -18 dB | 420 |
| 124 | Effect 3 Compressor Ratio | Ratio | [K30](#k30) | 4  | 30 |
| 125 | Effect 3 Compressor Attack | A | [K01](#k01) | 10 ms | 101 |
| 126 | Effect 3 Compressor Release | R | [K01](#k01) | 100 ms | 201 |
| 127 | Effect 3 Compressor Knee | Knee | [K31](#k31) | 6 dB | 60 |
| 128 | Effect 3 Compressor Makeup | Gain | [K32](#k32) | 0 dB | 0 |
| 129 | Effect 3 Compressor Mix | Mix | [K10](#k10) | 100 % | 100 |
| 130 | Amp Sensitivity | Sens | [K10](#k10) | 100 % | 100 |
| 131 | Filter Amount Sensitivity | Sens | [K10](#k10) | 0 % | 0 |
| 132 | Portamento | Porta | [K01](#k01) | 0 ms | 0 |
| 133 | Pitch | Pitch | [K33](#k33) | 200 cent | 20 |

## 33種類の設定規則

### K01

Attackと同じ規則を使うノブ。単位はms。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜10000 |
| 整数tick | 0〜401 |
| 1 tickの操作量 | 3物理px |
| 目盛のtick | 0 / 101 / 201 / 301 / 401 |
| 目盛の実値 | 0 / 10 / 100 / 1000 / 10000 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 30.065 px |

### K02

Sustainと同じ規則を使うノブ。単位は無次元。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜1 |
| 整数tick | 0〜100 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 25 / 50 / 75 / 100 |
| 目盛の実値 | 0 / 0.25 / 0.5 / 0.75 / 1 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 30.140 px |

### K03

Unisonと同じ規則を使うノブ。単位は無次元。

| 設定 | 値 |
| --- | --- |
| 範囲 | 1〜7 |
| 整数tick | 0〜6 |
| 1 tickの操作量 | 32物理px |
| 目盛のtick | 0 / 1 / 2 / 3 / 4 / 5 / 6 |
| 目盛の実値 | 1 / 2 / 3 / 4 / 5 / 6 / 7 |
| 内側の長い目盛 | — |
| 円弧起点 | 1 |
| 吸着の実値 | — |
| 最小目盛間隔 | 20.094 px |

### K04

Detuneと同じ規則を使うノブ。単位はcent。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜100 |
| 整数tick | 0〜100 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 25 / 50 / 75 / 100 |
| 目盛の実値 | 0 / 25 / 50 / 75 / 100 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 30.140 px |

### K05

Polyphonyと同じ規則を使うノブ。単位は無次元。

| 設定 | 値 |
| --- | --- |
| 範囲 | 1〜32 |
| 整数tick | 0〜31 |
| 1 tickの操作量 | 8物理px |
| 目盛のtick | 0 / 7 / 15 / 23 / 31 |
| 目盛の実値 | 1 / 8 / 16 / 24 / 32 |
| 内側の長い目盛 | — |
| 円弧起点 | 1 |
| 吸着の実値 | — |
| 最小目盛間隔 | 27.224 px |

### K06

Cutoffと同じ規則を使うノブ。単位はcent。

| 設定 | 値 |
| --- | --- |
| 範囲 | -2400〜9600 |
| 整数tick | 0〜1200 |
| 1 tickの操作量 | 2物理px |
| 目盛のtick | 0 / 120 / 240 / 360 / 480 / 600 / 720 / 840 / 960 / 1080 / 1200 |
| 目盛の実値 | -2400 / -1200 / 0 / 1200 / 2400 / 3600 / 4800 / 6000 / 7200 / 8400 / 9600 |
| 内側の長い目盛 | 0 |
| 円弧起点 | 0 |
| 吸着の実値 | -1200 / 0 / 1200 / 2400 / 3600 / 4800 / 6000 / 7200 / 8400 |
| 最小目盛間隔 | 12.056 px |

### K07

Resonanceと同じ規則を使うノブ。単位は無次元。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0.5〜10 |
| 整数tick | 0〜950 |
| 1 tickの操作量 | 2物理px |
| 目盛のtick | 0 / 50 / 150 / 450 / 950 |
| 目盛の実値 | 0.5 / 1 / 2 / 5 / 10 |
| 内側の長い目盛 | — |
| 円弧起点 | 0.5 |
| 吸着の実値 | — |
| 最小目盛間隔 | 6.345 px |

### K08

Volumeと同じ規則を使うノブ。単位はdB。

| 設定 | 値 |
| --- | --- |
| 範囲 | −∞〜12 |
| 整数tick | 0〜720 |
| 1 tickの操作量 | 2物理px |
| 目盛のtick | 0 / 60 / 120 / 180 / 240 / 300 / 360 / 420 / 480 / 540 / 600 / 660 / 720 |
| 目盛の実値 | −∞ / -54 / -48 / -42 / -36 / -30 / -24 / -18 / -12 / -6 / 0 / 6 / 12 |
| 内側の長い目盛 | 0 |
| 円弧起点 | −∞ |
| 吸着の実値 | -54 / -48 / -42 / -36 / -30 / -24 / -18 / -12 / -6 / 0 / 6 |
| 最小目盛間隔 | 10.047 px |

### K09

Cutoff Amountと同じ規則を使うノブ。単位はcent。

| 設定 | 値 |
| --- | --- |
| 範囲 | -4800〜4800 |
| 整数tick | 0〜960 |
| 1 tickの操作量 | 2物理px |
| 目盛のtick | 0 / 120 / 240 / 360 / 480 / 600 / 720 / 840 / 960 |
| 目盛の実値 | -4800 / -3600 / -2400 / -1200 / 0 / 1200 / 2400 / 3600 / 4800 |
| 内側の長い目盛 | 0 |
| 円弧起点 | 0 |
| 吸着の実値 | -3600 / -2400 / -1200 / 0 / 1200 / 2400 / 3600 |
| 最小目盛間隔 | 15.070 px |

### K10

Widthと同じ規則を使うノブ。単位は%。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜100 |
| 整数tick | 0〜100 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 25 / 50 / 75 / 100 |
| 目盛の実値 | 0 / 25 / 50 / 75 / 100 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 30.140 px |

### K11

Panと同じ規則を使うノブ。単位は%。

| 設定 | 値 |
| --- | --- |
| 範囲 | -100〜100 |
| 整数tick | 0〜200 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 50 / 100 / 150 / 200 |
| 目盛の実値 | -100 / -50 / 0 / 50 / 100 |
| 内側の長い目盛 | 0 |
| 円弧起点 | 0 |
| 吸着の実値 | 0 |
| 最小目盛間隔 | 30.140 px |

### K12

Osc2 Tuneと同じ規則を使うノブ。単位はcent。

| 設定 | 値 |
| --- | --- |
| 範囲 | -2400〜2400 |
| 整数tick | 0〜480 |
| 1 tickの操作量 | 3物理px |
| 目盛のtick | 0 / 120 / 240 / 360 / 480 |
| 目盛の実値 | -2400 / -1200 / 0 / 1200 / 2400 |
| 内側の長い目盛 | 0 |
| 円弧起点 | 0 |
| 吸着の実値 | -1200 / 0 / 1200 |
| 最小目盛間隔 | 30.140 px |

### K13

Osc2 Modと同じ規則を使うノブ。単位は%。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜200 |
| 整数tick | 0〜200 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 50 / 100 / 150 / 200 |
| 目盛の実値 | 0 / 50 / 100 / 150 / 200 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 30.140 px |

### K14

Effect 1 Gainと同じ規則を使うノブ。単位はdB。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜48 |
| 整数tick | 0〜480 |
| 1 tickの操作量 | 3物理px |
| 目盛のtick | 0 / 60 / 120 / 180 / 240 / 300 / 360 / 420 / 480 |
| 目盛の実値 | 0 / 6 / 12 / 18 / 24 / 30 / 36 / 42 / 48 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 15.070 px |

### K15

EQ Low Frequencyと同じ規則を使うノブ。単位はHz。

| 設定 | 値 |
| --- | --- |
| 範囲 | 20〜20000 |
| 整数tick | 0〜300 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 40 / 70 / 100 / 140 / 170 / 200 / 240 / 270 / 300 |
| 目盛の実値 | 20 / 50 / 100 / 200 / 500 / 1000 / 2000 / 5000 / 10000 / 20000 |
| 内側の長い目盛 | — |
| 円弧起点 | 20 |
| 吸着の実値 | — |
| 最小目盛間隔 | 12.056 px |

### K16

EQ Low Gainと同じ規則を使うノブ。単位はdB。

| 設定 | 値 |
| --- | --- |
| 範囲 | -18〜18 |
| 整数tick | 0〜360 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 60 / 120 / 180 / 240 / 300 / 360 |
| 目盛の実値 | -18 / -12 / -6 / 0 / 6 / 12 / 18 |
| 内側の長い目盛 | 0 |
| 円弧起点 | 0 |
| 吸着の実値 | -12 / -6 / 0 / 6 / 12 |
| 最小目盛間隔 | 20.094 px |

### K17

EQ Mid Qと同じ規則を使うノブ。単位は無次元。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0.1〜10 |
| 整数tick | 0〜200 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 30 / 70 / 100 / 130 / 170 / 200 |
| 目盛の実値 | 0.1 / 0.2 / 0.5 / 1 / 2 / 5 / 10 |
| 内側の長い目盛 | — |
| 円弧起点 | 0.1 |
| 吸着の実値 | — |
| 最小目盛間隔 | 18.084 px |

### K18

Effect 1 Delay Timeと同じ規則を使うノブ。単位は無次元。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜13 |
| 整数tick | 0〜13 |
| 1 tickの操作量 | 32物理px |
| 目盛のtick | 0 / 1 / 2 / 3 / 4 / 5 / 6 / 7 / 8 / 9 / 10 / 11 / 12 / 13 |
| 目盛の実値 | 0 / 1 / 2 / 3 / 4 / 5 / 6 / 7 / 8 / 9 / 10 / 11 / 12 / 13 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 9.274 px |

### K19

Effect 1 Reverb Decayと同じ規則を使うノブ。単位はs。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0.1〜10 |
| 整数tick | 0〜200 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 30 / 70 / 100 / 130 / 170 / 200 |
| 目盛の実値 | 0.1 / 0.2 / 0.5 / 1 / 2 / 5 / 10 |
| 内側の長い目盛 | — |
| 円弧起点 | 0.1 |
| 吸着の実値 | — |
| 最小目盛間隔 | 18.084 px |

### K20

Effect 1 Reverb Dampingと同じ規則を使うノブ。単位はHz。

| 設定 | 値 |
| --- | --- |
| 範囲 | 500〜20000 |
| 整数tick | 0〜300 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 56 / 113 / 187 / 244 / 300 |
| 目盛の実値 | 500 / 1000 / 2000 / 5000 / 10000 / 20000 |
| 内側の長い目盛 | — |
| 円弧起点 | 500 |
| 吸着の実値 | — |
| 最小目盛間隔 | 22.505 px |

### K21

Effect 1 Reverb Sizeと同じ規則を使うノブ。単位は%。

| 設定 | 値 |
| --- | --- |
| 範囲 | 50〜200 |
| 整数tick | 0〜150 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 50 / 100 / 150 |
| 目盛の実値 | 50 / 100 / 150 / 200 |
| 内側の長い目盛 | 100 |
| 円弧起点 | 100 |
| 吸着の実値 | — |
| 最小目盛間隔 | 40.187 px |

### K22

Effect 1 Chorus Timeと同じ規則を使うノブ。単位はms。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0.1〜40 |
| 整数tick | 0〜399 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 49 / 99 / 199 / 399 |
| 目盛の実値 | 0.1 / 5 / 10 / 20 / 40 |
| 内側の長い目盛 | — |
| 円弧起点 | 0.1 |
| 吸着の実値 | — |
| 最小目盛間隔 | 14.806 px |

### K23

Effect 1 Chorus Depthと同じ規則を使うノブ。単位はms。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜10 |
| 整数tick | 0〜1000 |
| 1 tickの操作量 | 2物理px |
| 目盛のtick | 0 / 100 / 200 / 500 / 1000 |
| 目盛の実値 | 0 / 1 / 2 / 5 / 10 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 12.056 px |

### K24

Effect 1 Chorus Rateと同じ規則を使うノブ。単位はHz。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0.05〜5 |
| 整数tick | 0〜495 |
| 1 tickの操作量 | 3物理px |
| 目盛のtick | 0 / 45 / 95 / 195 / 495 |
| 目盛の実値 | 0.05 / 0.5 / 1 / 2 / 5 |
| 内側の長い目盛 | — |
| 円弧起点 | 0.05 |
| 吸着の実値 | — |
| 最小目盛間隔 | 10.960 px |

### K25

Effect 1 Chorus Detuneと同じ規則を使うノブ。単位は無次元。

| 設定 | 値 |
| --- | --- |
| 範囲 | -0.1〜0.1 |
| 整数tick | 0〜200 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 50 / 100 / 150 / 200 |
| 目盛の実値 | -0.1 / -0.05 / 0 / 0.05 / 0.1 |
| 内側の長い目盛 | 0 |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 30.140 px |

### K26

Effect 1 Chorus Feedbackと同じ規則を使うノブ。単位は%。

| 設定 | 値 |
| --- | --- |
| 範囲 | -95〜95 |
| 整数tick | 0〜190 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 45 / 95 / 145 / 190 |
| 目盛の実値 | -95 / -50 / 0 / 50 / 95 |
| 内側の長い目盛 | 0 |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 28.554 px |

### K27

Effect 1 Phaser Centerと同じ規則を使うノブ。単位はHz。

| 設定 | 値 |
| --- | --- |
| 範囲 | 100〜4000 |
| 整数tick | 0〜400 |
| 1 tickの操作量 | 3物理px |
| 目盛のtick | 0 / 75 / 175 / 250 / 325 / 400 |
| 目盛の実値 | 100 / 200 / 500 / 1000 / 2000 / 4000 |
| 内側の長い目盛 | — |
| 円弧起点 | 100 |
| 吸着の実値 | — |
| 最小目盛間隔 | 22.605 px |

### K28

Effect 1 Phaser Depthと同じ規則を使うノブ。単位はcent。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜2400 |
| 整数tick | 0〜240 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 120 / 240 |
| 目盛の実値 | 0 / 1200 / 2400 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 60.281 px |

### K29

Effect 1 Compressor Thresholdと同じ規則を使うノブ。単位はdB。

| 設定 | 値 |
| --- | --- |
| 範囲 | -60〜0 |
| 整数tick | 0〜600 |
| 1 tickの操作量 | 2物理px |
| 目盛のtick | 0 / 60 / 120 / 180 / 240 / 300 / 360 / 420 / 480 / 540 / 600 |
| 目盛の実値 | -60 / -54 / -48 / -42 / -36 / -30 / -24 / -18 / -12 / -6 / 0 |
| 内側の長い目盛 | — |
| 円弧起点 | -60 |
| 吸着の実値 | — |
| 最小目盛間隔 | 12.056 px |

### K30

Effect 1 Compressor Ratioと同じ規則を使うノブ。単位は無次元。

| 設定 | 値 |
| --- | --- |
| 範囲 | 1〜20 |
| 整数tick | 0〜190 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 10 / 30 / 70 / 190 |
| 目盛の実値 | 1 / 2 / 4 / 8 / 20 |
| 内側の長い目盛 | — |
| 円弧起点 | 1 |
| 吸着の実値 | — |
| 最小目盛間隔 | 6.345 px |

### K31

Effect 1 Compressor Kneeと同じ規則を使うノブ。単位はdB。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜24 |
| 整数tick | 0〜240 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 60 / 120 / 180 / 240 |
| 目盛の実値 | 0 / 6 / 12 / 18 / 24 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 30.140 px |

### K32

Effect 1 Compressor Makeupと同じ規則を使うノブ。単位はdB。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜24 |
| 整数tick | 0〜240 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 60 / 120 / 180 / 240 |
| 目盛の実値 | 0 / 6 / 12 / 18 / 24 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | 6 / 12 / 18 |
| 最小目盛間隔 | 30.140 px |

### K33

Pitchと同じ規則を使うノブ。単位はcent。

| 設定 | 値 |
| --- | --- |
| 範囲 | 0〜1200 |
| 整数tick | 0〜120 |
| 1 tickの操作量 | 4物理px |
| 目盛のtick | 0 / 10 / 20 / 30 / 40 / 50 / 60 / 70 / 80 / 90 / 100 / 110 / 120 |
| 目盛の実値 | 0 / 100 / 200 / 300 / 400 / 500 / 600 / 700 / 800 / 900 / 1000 / 1100 / 1200 |
| 内側の長い目盛 | — |
| 円弧起点 | 0 |
| 吸着の実値 | — |
| 最小目盛間隔 | 10.047 px |

Delay Timeの0〜13は順に1/32、1/16T、1/16、1/8T、1/16D、1/8、1/4T、1/8D、1/4、1/2T、1/4D、1/2、1/2D、1/1です。
