# Delayのホストテンポ同期（VST3）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Delay](Effects-Delay-2026-11-05)

VST3標準の`ProcessContext`からテンポと音楽位置を受け取れる。軽い構成は、音符長を現在BPMから秒数へ換算して既存のDelayへ渡す方式である。テンポ変更中も「入力から指定拍数後」を保つ方式とは動作が異なるため、同期の意味を分けて比較する。

## 同期で揃えるもの

| 目的 | 必要な情報と処理 |
| --- | --- |
| 現在のテンポに合う音符長 | BPMから遅延秒数を換算する。通常の四分・八分音符なら拍子や小節位置は不要 |
| 変速中も入力から指定拍数後に返す | 過去のテンポから累積拍と音声時刻の対応を保持する |
| LFOやゲートの位相を曲に合わせる | 曲中の音楽位置と周期から位相を求める。小節基準なら小節位置も使う |

遅延量を音符で指定することと、入力をグリッドへ量子化することは別の操作である。一定テンポでグリッドからずれて入力した音は、音符長だけ遅らせてもそのずれを保つ。

## VST3から受け取る情報

`ProcessData.processContext`はoptionalである。存在を確認してから、各情報の有効ビットを確認する。[ProcessData](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/structSteinberg_1_1Vst_1_1ProcessData.html)

| 情報 | フィールド | 有効性 | 必要情報の要求 |
| --- | --- | --- | --- |
| BPM | `tempo` | `kTempoValid` | `kNeedTempo` |
| 曲中の四分音符位置 | `projectTimeMusic` | `kProjectTimeMusicValid` | `kNeedProjectTimeMusic` |
| 現在の小節頭 | `barPositionMusic` | `kBarPositionValid` | `kNeedBarPositionMusic` |
| 拍子 | `timeSigNumerator` / `timeSigDenominator` | `kTimeSigValid` | `kNeedTimeSignature` |
| ループ範囲 | `cycleStartMusic` / `cycleEndMusic` | `kCycleValid` | `kNeedCycleMusic` |
| ループで折り返さないサンプル位置 | `continousTimeSamples` | `kContTimeValid` | `kNeedContinousTimeSamples` |
| 再生・録音・ループ有効 | `state`の`kPlaying` / `kRecording` / `kCycleActive` | 専用validビットはない | `kNeedTransportState` |
| サンプル位置・レート | `projectTimeSamples` / `sampleRate` | Contextが存在すれば常に有効 | 専用の要求ビットはない |

音楽位置は四分音符1個が1.0となる単位である。`kCycleActive`はループの有効状態、`kCycleValid`は境界値の有効性を示す。`continousTimeSamples`の仕様はループを除いたproject timeであり、停止中や全シークを通じて常に単調増加する時計とは仮定しない。[ProcessContext](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/structSteinberg_1_1Vst_1_1ProcessContext.html)

要求は`IProcessContextRequirements::getProcessContextRequirements()`で返す。ホストは`initialize`と`setActive`の間、Setup DoneのUIスレッドで一度問い合わせ、その後の要求変更はできない。操作中にSyncへ切り替えられる設計なら、その機能で使う情報を最初から要求する。要求ビットとContextのvalidビットは異なる定義である。[IProcessContextRequirements](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/classSteinberg_1_1Vst_1_1IProcessContextRequirements.html)

単純な音符長換算には`kNeedTempo`が中心となる。小節指定・曲位相同期・不連続検出を扱う場合に、対応する項目を加える。ブロックごとにBPMの有限性と正値を検査し、使う音楽位置についても有限性を確認する。

## 音符長の換算

四分音符数を`q`、サンプルレートを`Fs`とすると、

```text
delay_seconds = 60 × q / BPM
delay_samples = Fs × delay_seconds
通常の1/d音符: q = 4/d
付点: q × 3/2
三連符: q × 2/3
```

| 選択 | q | 120 BPMでの時間 |
| --- | ---: | ---: |
| 四分音符 | 1 | 500 ms |
| 八分音符 | 1/2 | 250 ms |
| 付点八分音符 | 3/4 | 375 ms |
| 八分三連符 | 1/3 | 166.667 ms |
| 十六分音符 | 1/4 | 125 ms |
| 全音符 | 4 | 2,000 ms |

拍子`n/d`の1小節は`4n/d`四分音符。6/8拍子は1小節が3四分音符となるが、八分音符の`q=1/2`は変わらない。音符の換算へ拍子の分母を重ねて掛けない。

操作項目の候補は、秒／音符を切り替えるSyncと、音価の整数選択番号。通常・付点・三連を一つの選択肢一覧へまとめる方式と、基準音価＋修飾の2項目へ分ける方式を比較できる。保存するのは選択した音価で、再読込み時の秒数はホストの現在テンポから求める。

## テンポ変更中に異なる2方式

ここからは同期の意味を比較するための解析モデルである。正の既知テンポを`β(t)=BPM(t)/60`、連続した累積四分音符数を`B(t)=∫β(u)du`とする。

| 方式 | 出力時刻tで読む入力時刻r | 保つもの・必要な状態 |
| --- | --- | --- |
| 現在BPMから秒数換算 | `r(t)=t−q/β(t)` | 現在テンポでの音符長。既存の可変Delayへ目標秒数を渡せる |
| 累積拍で過去を読む | `r(t)=B⁻¹(B(t)−q)` | 入力から出力までq拍。過去の音声時刻と累積拍の対応が必要 |

一定テンポでは一致する。テンポが下がる段差では前者の読出し位置が後退し、過去を再読する場合がある。テンポが上がる段差では読み飛ばす場合がある。後者は、正のテンポ・固定qなら読出し位置が連続して前進する。

[[logs/assets/effects-2026-11-05/delay_modulation/tempo-sync/tempo-read-position.png|alt=テンポ段差とランプでの遅延秒数・経過拍数]]

上段は与えたテンポ、中段は読み出す位置までの秒数、下段は読出し元から出力までの実際の経過四分音符数。q=1。変化前のテンポは負時刻にも継続し、過去の音声履歴がある条件とした。

| 条件・入力目印 | 現在BPM方式で目印が現れる出力時刻 | 累積拍方式で目印が現れる出力時刻 |
| --- | ---: | ---: |
| 0.75秒で120→60 BPM、入力目印は0.5秒 | 1.500秒（入力から1.25拍） | 1.250秒（入力から1拍） |
| 0〜1秒で60→120 BPMの線形ランプ、入力目印は0秒 | 0.618034秒（0.809017拍） | 0.732051秒（1拍） |

段差の差は250 ms、ランプの差は114.017 msであり、単なる丸め誤差ではなく同期の意味の差である。ランプ例の解析解は、それぞれ`(√5−1)/2`秒と`√3−1`秒。数値計算と別に求めた解析解を照合した。

[[logs/assets/effects-2026-11-05/delay_modulation/tempo-sync/marker-times.png|alt=入力目印を読む時刻の比較]]

累積拍方式もピッチ一定ではない。固定qの場合、読出し速度は`r'(t)=β(t)/β(r(t))`となり、現在と読出し元のテンポが違えば再生速度が変わる。既存の[Time変更試験](Effects-Delay-Time-Changes-2026-11-05)と同じく、秒数rampはピッチを動かし、固定した2つの遅延時間のcrossfadeは異なる遅延音を重ねる。crossfade中は単一のq拍後という関係から外れる。新しいテンポがfade中にも届く場合は、最新目標を保留する方式と、現在の遷移から再開始する方式で追従が異なる。

## ホストが提供する時刻の精度

Contextは処理ブロックごとの情報で、テンポ変更点のsample offset列やテンポランプの傾きを持たない。公式仕様では、jump／cycleに合わせたブロック分割も任意である。したがって、全テンポ変更点で必ず分割される、あるいはブロック内のテンポ曲線を正確に得られる、という前提にはしない。[ProcessContext](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/structSteinberg_1_1Vst_1_1ProcessContext.html)

最小の処理方針は、受信したテンポをそのブロック内で保持し、次のContextで更新すること。曲位置へ同期する位相は、ブロック先頭の`projectTimeMusic`を基準に補正する。累積拍Delayのローカル拍軸は、後述のseek／loop方針に従って扱う。前後のブロックのBPMを補間するとしても、それはホストから渡された曲線ではなくプラグイン側の仮定となる。プラグインパラメータの変更キューと、ホストのテンポ情報は別の経路である。[通信FAQ](https://steinbergmedia.github.io/vst3_dev_portal/pages/FAQ/Communication.html)

新値が次ブロックで反映されるという条件なら、48 kHzで64／256／512サンプルはそれぞれ1.333／5.333／10.667 msの更新間隔になる。この数値はブロック保持モデルの間隔で、VST3によるテンポ精度の保証ではない。累積拍方式の図も、受け取っていない区間内情報を復元できることを示すものではない。

LFOの曲位相同期なら、周期をL四分音符、基準位置をaとして`phase=frac((projectTimeMusic−a)/L)`を使える。負のプリロールにも対応するため`frac(x)=x−floor(x)`とする。速度だけ合わせて位相を継続する方式と、曲位置へ位相を合わせる方式を分ける。複数小節周期を保つ場合は、毎小節aを現在の小節頭へ置き換えて周期を再開始しない。

## 停止・シーク・ループ・情報欠損

以下は製品側で選ぶ動作であり、VST3がDelayの音を決める規定ではない。

| 状況 | 比較する動作と注意 |
| --- | --- |
| 再生停止中もprocessが続く | 最後の有効BPMで音声履歴を進めれば、ライブ演奏と残響を扱える。累積拍方式で曲位置だけ止め、音声の書込みだけ進める状態は避け、ローカル拍の進め方も定める |
| シーク | 履歴破棄は旧残響を切る。履歴維持は旧音を新位置へ持ち越す。位置ジャンプを経過拍として加算しない |
| ループ | 履歴を継続するか毎周回リセットするかを選ぶ。拍履歴には同じprojectTimeMusicが繰り返されるため、別の連続したローカル拍軸が必要 |
| Context／テンポが欠損・不正 | 有効値の履歴があれば保持。最初から無ければ手動時間や明示した初期BPMへ戻す方式を比較する。120 BPMなどは製品の設定で、VST3の規定値ではない |
| 情報の復帰 | 新しい目標秒数へのstep／ramp／crossfadeを通常のTime変更と共通に扱う |
| 0サンプル呼出し | 設定・有効なContextを受け取っても、生成した音声サンプル数としての時間は進めない |
| オフライン処理 | サンプル数とホストの時間情報で計算し、実時計やGUIタイマーを音楽時刻に使わない |

再生状態`kPlaying`と音声処理開始・停止の`setProcessing`は別である。音声処理停止時の履歴方針と、再生停止中の残響方針も分ける。[IAudioProcessor](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/classSteinberg_1_1Vst_1_1IAudioProcessor.html)

Contextには専用のseekフラグがない。再生中の前回位置と実際に処理したサンプル数から次の位置を予測し、差を不連続の手掛かりにできるが、ブロック内の発生サンプルまで必ず特定できるとは扱わない。

## 処理量・バッファ容量・既存実装への接続

現在BPM方式では、BPM・音価・サンプルレートが変わった時だけ`Fs×60q/BPM`を計算し、通常のDelay読出しを使える。BPMの検証はブロック単位、目標値の再計算は変更時に限定できる。crossfadeを選ぶ場合の二重読出しは遷移中の費用となる。

累積拍方式には、音声時刻と拍の対応履歴と逆引きが加わる。毎サンプルの拍を記録する構成と、受信テンポごとの区分を記録する構成が候補になる。固定q・正のテンポなら読出し位置の前進を利用できるが、qの変更や履歴不足への処理も必要になる。これらは構造上の費用比較であり、既存Delayのns/frame値をそのまま転用しない。

必要な最大秒数は`60×q_max/BPM_min`で見積もる。既存の[最大2秒の試作](Effects-Delay-Performance-2026-11-05)では、60 BPMの全音符4秒を保持できない。仮に最低30 BPM・最大q=4（通常の全音符相当）なら8秒分となり、48 kHz・stereo・f64の音声だけで6,144,000 B、2の累乗リングなら8 MiBとなる。音価の範囲と低BPM時の上限は一緒に決め、処理中に確保しない。範囲を超えて秒数をクランプすると、選んだ音価とは異なる遅延になる点も扱う。

調査基準は`d63b2b5f0a66605b8f3906bb0aeed74b5f22da6a`。`src/plugin.rs`は`IProcessContextRequirements`を既に公開し、現在の要求値は0。`src/abi.rs`の`process_context`は不透明ポインターである。接続時は公式の構造体配置をRustで定義してABIを照合し、process境界で有効な値だけ取り出す。借用したContextポインターを後続処理へ保持せず、Delayへ必要な値を渡す。

## 検証結果と次の実装時の確認項目

今回の解析モデルでは、2条件×6,001時刻を計算した。累積拍方式の経過拍数と目標1拍の最大差は`2.22×10⁻¹⁶`。2つの入力目印の読出し時刻は独立な解析解と一致した。6音価×3修飾×6BPMの換算も照合した。[計算結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/tempo-sync/results.json)

実装時は、一定テンポ・段差・ランプ、付点／三連と拍子変更、block先頭／途中の更新、可変長・0サンプル、Context欠損／復帰、停止中ライブ演奏、seek／loop、履歴上限を確認する。音符長換算と曲位相同期をそれぞれ評価し、テンポ変更時の波形は既存のTime変更方式と同じ条件で比較する。

## 再現資料・一次資料

- [再現一式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/tempo-sync/reproduction.tar.gz)、[収録内容のSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/tempo-sync/manifest.json)
- [図と数式の再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/tempo-sync/README.md.txt)
- [解析コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/tempo-sync/analyze.py)、[全時刻CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/tempo-sync/read-positions.csv)、[環境](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/tempo-sync/environment.json)、[基準コミット](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/delay_modulation/tempo-sync/context.json)
- [Steinberg ProcessContext](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/structSteinberg_1_1Vst_1_1ProcessContext.html)
- [Steinberg IProcessContextRequirements](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/classSteinberg_1_1Vst_1_1IProcessContextRequirements.html)
- [参照した3.8.1のContext定義](https://github.com/steinbergmedia/vst3_pluginterfaces/blob/4f547e8e102b47de4a8b8aaf343c73b700786372/vst/ivstprocesscontext.h)、[要求API定義](https://github.com/steinbergmedia/vst3_pluginterfaces/blob/4f547e8e102b47de4a8b8aaf343c73b700786372/vst/ivstaudioprocessor.h)
