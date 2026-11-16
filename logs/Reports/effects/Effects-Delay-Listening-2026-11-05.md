# DM16：同じ短いフレーズで聴く方式の違い

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

同じ10秒の入力を8設定へ通した比較音源。音程変化、tapの重なり、左右の広がり、combとfeedbackの符号を聴き分けるための資料であり、方式の聴感順位を付けるものではない。

全て48 kHz・stereo・PCM24、共通の出力倍率0.8。個別のpeak正規化やloudness合わせは行わず、方式が作るレベル差を保持した。量子化は最近接丸め、ditherなし。最大公開sample peakは0.28、PCM24へ保存・再読込みした最大量子化差は5.97×10⁻⁸以下だった。

## 入力の時間構成

- 0〜3秒：12倍音を含む短いプラックを5音。
- 3〜6秒：3音の持続コード。DelayのTimeは4.5秒で変わる。
- 6〜8秒：4つの短い両極性クリック。
- 8〜10秒：入力を厳密なゼロにしてtailを観測。

入力はmonoを左右へ同じ値で与える。元のステレオ差が混ざらないため、Chorusが作る左右差を確認できる。補間は全て既存のLagrange3を使用する。

## 音源

| ファイル | 設定・比較目的 |
|---|---|
| [00 Dry](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/00-dry.wav) | 共通の原信号 |
| [01 Delay ramp 50 ms](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/01-delay-ramp50.wav) | 375→525 msを50 msで移動。feedback 0.35、Mix 50%。read速度の変化による音程を聴く |
| [02 Delay crossfade 50 ms](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/02-delay-fade50.wav) | 同じTime変更を2つの固定read head間のlinear fadeで処理。位相干渉とtailを比較 |
| [03 Chorus 2 taps](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/03-chorus2.wav) | 20±2 ms、基準0.7 Hz、sine LFO、Mix 50%、feedback 0 |
| [04 Chorus 4 taps](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/04-chorus4.wav) | 同じ設定で片側2 tapを平均。Wetレベルの変化も保持 |
| [05 Flanger 正feedback](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/05-flanger-positive-feedback.wav) | 2.5±2 ms、0.25 Hz、feedback +0.7、Wet符号+、Mix 50% |
| [06 Flanger 負feedback](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/06-flanger-negative-feedback.wav) | 05からfeedbackだけ−0.7へ変更 |
| [07 Flanger 負Wet](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/07-flanger-negative-wet.wav) | 05から出力Wet符号だけ−へ変更。帰還符号は+0.7 |
| [08 Flanger through-zero](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/08-flanger-through-zero.wav) | Dryを5 ms遅らせ、Wetを5 ms±223 samplesで動かす。feedback 0、Wet符号−、Mix 50% |

through-zeroだけはDryが240 samples遅れる。各ファイルは元の時間軸を保持し、この遅延をファイル編集で相殺していない。Chorusのrate比・初期位相も含め、全設定はmanifestへ保存した。

[[logs/assets/effects-2026-11-05/delay_modulation/results/listening/listening-levels.png|alt=聴取音源のレベル]]

図は公開音量に対応する10 ms RMS。Dry/Wetの干渉やtap平均による音量差があり、単に大きく聞こえることを方式の良さとして扱わない。Delayの音程変化は[DM04](Effects-Delay-Time-Changes-2026-11-05)、Chorusの平均と補正は[DM07](Effects-Chorus-Stereo-2026-11-05)、Flangerの符号は[DM08](Effects-Flanger-Comb-2026-11-05)、mono化は[DM15](Effects-Modulation-Mono-2026-11-05)と対応する。

再現：[生成コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/analysis/listening_examples.py)、[全設定・WAV指紋・音量・量子化確認](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/manifest.json)、[RMS系列](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/results/listening/rms-curves.npz)。

[Delay](Effects-Delay-2026-11-05) · [Chorus](Effects-Chorus-2026-11-05) · [Flanger](Effects-Flanger-2026-11-05)
