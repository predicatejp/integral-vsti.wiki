# サンプルレート・ブロック長による主要8エフェクタの負荷（COMMON02）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [追加実験](Effects-Extension-2026-11-06)

48 kHz中心の測定だけで、44.1/96 kHzや小さい処理ブロックの負荷まで代表できるかを調べた。同じ実装・音響設定を維持し、8方式×3レート×2ブロック長の全48条件を測定した。

## 処理時間

[[logs/assets/effects-2026-11-05/common/rate-buffer/time.png|alt=1frameあたりの処理時間]]

[[logs/assets/effects-2026-11-05/common/rate-buffer/duty.png|alt=実時間1秒当たりの推定処理割合]]

上図は左右1組あたりの時間、下図は `ns/frame × sample rate / 10^7` による単一コアの推定占有率（%）。短い処理を単独実行した測定であり、DAWのCPUメーターの実測値とは区別する。サンプルレートが上がると、1frameの時間が同じでも1秒の処理量は増える。検定対象はns/frameの差であり、レート倍率込みの推定占有率の差を同じp値で検定したとは扱わない。

[[logs/assets/effects-2026-11-05/common/rate-buffer/paired-effects.png|alt=対応比較の効果量]]

10ブロックの対応差を評価し、登録した全56比較をHolm補正した。有意差ありは3件。図の縦線は個別比較の95%信頼区間で、族全体の同時信頼区間ではない。百分率の区間は差の区間を観測したreference平均で割った表示であり、比そのものの信頼区間ではない。

レートを変えた32比較では、ns/frame差にHolm補正後の有意差を検出しなかった。同等性を証明する結果ではない。B256→32で差を検出したのは次の3条件だった。

- Delay: B=256→32, 44100 Hz: +10.722%（+0.128615 ns/frame）、Holm p=0.013941
- Delay: B=256→32, 96000 Hz: +7.858%（+0.101968 ns/frame）、Holm p=0.0050501
- Limiter: B=256→32, 44100 Hz: +1.147%（+0.090524 ns/frame）、Holm p=0.022168

同case中央値からの最大偏差はblock 2のFlanger_48000_256で+39.40%だった。この値も削除せず、平均・SD・対応差・信頼区間へ含めた。

全48条件の[平均・SD・中央値・範囲・メモリ・遅延CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/summary.csv)、全56比較の[t値・p値・対応差・区間・補助診断](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/statistics.md.txt)、全480実行の[生測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/performance.json)から個々の値を確認できる。

## 状態量と追加遅延

| 対象 | 44.1 kHz state bytes | 48 kHz state bytes | 96 kHz state bytes | 追加遅延 samples (44.1/48/96k) |
| --- | ---: | ---: | ---: | --- |
| Reverb | 149624 | 162504 | 325016 | 0 / 0 / 0 |
| Delay | 2097608 | 2097608 | 4194760 | 0 / 0 / 0 |
| Chorus | 99792 | 99792 | 165328 | 0 / 0 / 0 |
| Flanger | 99792 | 99792 | 165328 | 0 / 0 / 0 |
| Phaser | 928 | 928 | 928 | 0 / 0 / 0 |
| EQ | 392 | 392 | 392 | 0 / 0 / 0 |
| Compressor | 240 | 240 | 240 | 0 / 0 / 0 |
| Limiter | 14552 | 15768 | 31128 | 221 / 240 / 480 |

state bytesは処理器が所有する領域であり、入力と観測用出力の配列を含まない。元試作の集計範囲には、外側enumを含むDelay系列と、選択中の内部componentを返すReverb/Dynamicsという差があるため、厳密なプロセス常駐メモリではない。FDNの素数遅延長、Delay系列の2の冪の確保容量により、メモリはレートに単純比例せず段差を生じる。

ブロック長だけを変えた全24組で、出力checksum・peak・RMS・状態量・追加遅延が一致した（[照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/buffer-equivalence.json)）。ディレイの375msなど意図された効果の遅延と、上表の追加処理遅延は区別する。EQ/Phaserの追加遅延0は群遅延0を意味しない。Limiterは5msを整数へ丸めるため44.1kHzでは221sample、約5.011msになる。

入力・準備・出力配列は音声秒数に比例して大きくなる。全区間へ出力を書き込む測定なので、レートによるキャッシュ／メモリ書込みの変化も含む。[出力バッファを再利用する比較](Effects-Reverb-RV12-2026-11-05)と併せて読む。

## 条件と解釈

Reverbは8本Householder FDN、RT60=2秒、damping=6 kHz。Delayは375ms+0.37sample、feedback=0.6、mix=0.5。Chorusは計2tap（左右各1tap）、center=20ms、depth=2ms、基本LFO=0.7Hz（第2tapは0.83倍）、mix=0.5。Flangerは左右共通の1読出し位置、center=2.5ms、depth=2ms、LFO=0.25Hz、feedback=0.7、mix=0.5。Delay/Chorus/Flangerの読み出しは線形補間。Phaserは固定6段正規化格子、EQはTDF2の3band、CompressorはPeakLog/Max、Limiterは5ms Max/Box。

各レートで時間パラメータ・フィルタ係数・入力を生成する。Delayの固定0.37sampleの端数や、遅延線の整数丸めはレート間で完全に同じ連続時間系を表すものではない。別の入力fixtureを使うエフェクタ間の数値を、同一入力での方式優劣とは扱わない。

EQはLowShelf 120Hz/+6dB/Q=1/√2、Bell 1200Hz/−8dB/Q=1.2、HighShelf 7000Hz/+4dB/Q=1/√2を直列に通し、Dry混合はしない。Phaserの段周波数は `1000×2^[2(i/5−1/2)] Hz`（i=0〜5、500〜2000Hz）、帰還0、Dry/Wet各0.5。両者とも測定中の係数再設計は行わない。

Compressorはthreshold−18dB、ratio4:1、knee6dB、attack10ms、release100ms、makeup0dB、入力倍率1。左右絶対値の最大から静的dB減衰を求め、その減衰量へ時間応答を適用する。時間は63.2%時定数。Limiterはceiling−1dB、input gain+6dB、release100ms、lookahead5ms。`D=round(0.005fs)` として最大値窓とBox平均はD+1点、音声遅延はD点。両者の入力は55/110/165Hzを1/0.4/0.2倍で加算し、`exp(−5×fract(2t))`を掛けたBass信号、右chは左の0.9倍。

計測はCPU0、3秒以上のburn-in、4秒分の音声、全条件を無作為化した10ブロック、間隔5秒。計測中は他の重い作業を停止した。前日の同一方式と今回の絶対値を比較して変更効果とは判断せず、今回のブロック内対応比較を使用する。B32/256はRustの処理呼出しの分割頻度を変えており、平均ns/frameから個別callbackの最大時間や締切保証は導けない。

## 再現

- [条件登録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/plan.json)、[元実験と実行ファイルの対応](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/origins.json)、[凍結ソース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/source.tar.gz)
- [図表生成コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/report_rate_buffer.py)、[独立展開・ビルド・出力検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/reproduce_rate_buffer.py)
- [再現一式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/reproduction.tar.gz)、[独立再現結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/common/rate-buffer/reproduction-audit.json)
