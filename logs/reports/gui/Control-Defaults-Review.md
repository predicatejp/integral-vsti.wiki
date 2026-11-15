# 初期値とノブの基準目盛

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-GUI) · [技術資料](Technical-Guide)

[目盛・整数tick・初期値の修正案](Knob-Scale-Proposal)

[全118ノブの設定一覧・目盛の意味と密度の検証](Knob-Settings-Audit)

実装結果：Pitchは通常音色・Sineとも200 centを採用しました。対数ノブの対応表により全118ノブの初期値が整数tickで再現できます。[実装後の全設定](Knob-Settings)を参照してください。

以下は変更前の検討記録です。対象：[Integral `51bc811`](https://github.com/predicatejp/integral-vsti/tree/51bc811)。

初期値は発音を始めるための設定、基準目盛は編集時に戻りやすくする位置として扱います。初期値をすべて吸着点へ揃えると、エフェクトのMixや時間にも吸着を増やすことになるため、吸着はオクターブ・6 dB・Pan中央の指定範囲に限定します。

| 項目 | 現在の初期値 | 検討結果 |
| --- | --- | --- |
| Waveform / Osc1 Vol | Sine / 0 dB | 単独の発振器から音作りを始める設定として維持 |
| Osc2・Osc3 | Sine / Tune 0 cent / Vol −∞ / Mod 0% | 追加発振器と位相変調を段階的に加えられる設定として維持 |
| Unison / Detune / Width | 1 / 0 cent / 0% | 単音・中央定位を出発点とする設定として維持 |
| Phase / Polyphony / Portamento | Keep / 1 / 0 ms | 指定済みの位相維持と単音動作を維持。Portamentoは時間を設定したときに有効になる |
| Pitch | 0 cent | 初期状態でホストのベンドが効かない。上下2半音を操作できる200 centを変更候補とする |
| Amp AHDSR / Sens | 10 / 0 / 100 ms / 0.7 / 100 ms、100% | 指定済みの立ち上がり・減衰・ベロシティ応答として維持 |
| Filter / Cutoff / Q | LowPass1 / 4800 cent / 1 | 指定済みの値を維持。カットオフの基準目盛0 centは初期値を意味しない |
| Cutoff AHDSR / Amount / Sens | Ampと同じAHDSR / 0 cent / 0% | Amount設定時に包絡変化を加える構成を維持 |
| Master Vol / Pan / Limiter | 0 dB / 0% / Off | 音量と定位の中立値を維持 |
| Effects 1–3 | Off | 種類選択時にそのエフェクトを導入する構成を維持 |
| Distortion | Soft / Gain 0 dB / Mix 100% | 追加のプリゲインなしでSoftの作用を確認できる設定として維持 |
| Delay | 1/8 / Feedback 35% / Mix 25% / Dual | 指定済みの音価・帰還量・混合率を維持 |
| Reverb | Decay 2 s / Damping 6000 Hz / Size 100% / Mix 25% | 指定済みの残響設定を維持 |
| Chorus | Time 20 ms / Depth 2 ms / Rate 0.7 Hz / Detune 0 / Feedback 0% / Mix 50% | 帰還を伴わないコーラスを出発点として維持 |
| Phaser | Center 1000 Hz / Depth 1200 cent / Rate 0.5 Hz / Feedback 50% / Mix 50% | 現在の効果確認用設定を維持 |
| Compressor | Threshold −18 dB / Ratio 4 / Attack 10 ms / Release 100 ms / Knee 6 dB / Makeup 0 dB / Mix 100% | 自動的な音量増幅を加えない初期圧縮設定として維持 |
| EQ | Off、Low/Mid/High 250/1000/4000 Hz、Gain各0 dB、Mid Q=1 | 有効にしてもゲイン調整前は中立になる設定を維持 |

## Sineプリセット

初期音色とSineは用途が異なります。Sineは音量AHDSRをAttack/Hold/Decay/Release = 0 ms、Sustain = 1、Filter = Offとし、一定振幅の正弦波を得る設定です。通常の初期音色は指定済みのAHDSRとLowPass1を使います。

## 目盛・吸着との整合

描画目盛と吸着は同じ整数tick定義を参照します。Panは中央の基準目盛だけへ吸着し、それ以外の吸着対象ノブでは端点を除く指定目盛へ吸着します。吸着しないノブにも読取りのための目盛を表示します。

全134パラメーターを走査し、ノブの目盛について、端点・順序・基準目盛の存在と、tick → 実単位 → ホスト正規化値 → tickの一致を検査します。吸着対象は独立した期待値と照合し、全tickを上下両方向に操作して到達・脱出を検査します。
