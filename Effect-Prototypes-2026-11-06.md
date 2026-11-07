# エフェクタの独立試作・試聴ZIP・速度比較

更新した性能比較と試聴ZIPは[最適化調査（2026-11-07）](Effects-Optimization-2026-11-07)を参照。以下は初期試作の記録。

8種類を`main`の`d63b2b5f0a66605b8f3906bb0aeed74b5f22da6a`から独立して実装しました。
各draft PRは直接`main`をマージ先とし、エフェクトを全Voice合成後・Master Volume前に配置します。
[方式の比較調査](Effects-2026-11-05)に基づく試作で、個別ページに今回の方式とパラメータをまとめています。

## 試聴

対象のWindows ZIPを展開し、`SampleVsti.vst3`バンドルをVST3ディレクトリへ配置します。
各ZIPは同名のプラグインなので、試作ごとにバンドルを差し替えて使用します。
右側の追加パネルでOffからOnへ切り替えると有効になります。DelayはFreeまたはSyncを選びます。
内蔵Sineと初期設定では追加エフェクトがOffです。

| 試作・仕様 | draft PR（base: main） | Windows x86_64 | コミット |
| --- | --- | --- | --- |
| [Delay](Effect-Prototypes-Delay-2026-11-06) | [#71](https://github.com/predicatejp/sample-vsti/pull/71) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr71-de8708e21f2f138f10826a200f1f60a028b159ad.zip) | `de8708e` |
| [Reverb](Effect-Prototypes-Reverb-2026-11-06) | [#72](https://github.com/predicatejp/sample-vsti/pull/72) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr72-9d68a552eb56928dc6533c0db68ff21ca866c54d.zip) | `9d68a55` |
| [Chorus](Effect-Prototypes-Chorus-2026-11-06) | [#74](https://github.com/predicatejp/sample-vsti/pull/74) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr74-4d41f278ac8f74e954b87c836ba86e47e8cc7ed5.zip) | `4d41f27` |
| [Flanger](Effect-Prototypes-Flanger-2026-11-06) | [#75](https://github.com/predicatejp/sample-vsti/pull/75) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr75-a4aa3ead8f1e095fea73a246b6d4e909153adea6.zip) | `a4aa3ea` |
| [Phaser](Effect-Prototypes-Phaser-2026-11-06) | [#76](https://github.com/predicatejp/sample-vsti/pull/76) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr76-840a80525bc63f3fd16a4462b43c2f11601d0a81.zip) | `840a805` |
| [EQ](Effect-Prototypes-EQ-2026-11-06) | [#73](https://github.com/predicatejp/sample-vsti/pull/73) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr73-5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d.zip) | `5c754c2` |
| [Compressor](Effect-Prototypes-Compressor-2026-11-06) | [#77](https://github.com/predicatejp/sample-vsti/pull/77) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr77-e1d334a82d1c7b6b63742efc56252a121f0580dc.zip) | `e1d334a` |
| [Limiter](Effect-Prototypes-Limiter-2026-11-06) | [#78](https://github.com/predicatejp/sample-vsti/pull/78) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/windows/SampleVsti-windows-x86_64-pr78-a02d90f915f5b49727f3bbea951e4c0aa2376495.zip) | `a02d90f` |

バイナリのバージョンは`dev-<完全なコミットID>`です。全ZIPでPE x86_64、
`SampleVsti.vst3/Contents/x86_64-win/SampleVsti.vst3`、ライセンス通知、build-info.jsonとPR先頭コミットの一致を確認しました。
ZIPのSHA-256・サイズ・全ビルド情報は[一覧JSON](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/bundles.json)に保存しています。

## 速度比較

Intel Core i9-14900KのCPU 2に固定し、Linux x86_64・Rust 1.99.1・f64で測定しました。
音源全体は標準スイートの4音コード進行（8ボイス枠、Unison=3、Detune=9 cent、LP2、Master=0 dB）です。
各2秒の音声準備に続けて4秒分を測ります。エフェクト単体は同じ音源が生成したステレオ信号を使用します。

51条件を各10ブロックで測定しました。各ブロック内の順序をシャッフルし、ブロック間は5秒空け、
各条件を実行するたびに実時間3秒以上のburn-inを行いました。全510測定を使用しています。
表は平均 ± 標本SD、図のエラーバーは平均の95%信頼区間です。単位はns／ステレオ1フレーム。
信頼区間は多重比較補正前のpointwise区間で、有意差の判定は別掲のHolm補正pで行います。

| 試作 | 単体On | 音源全体Off | 音源全体On・固定 |
| --- | ---: | ---: | ---: |
| Delay | 3.567 ± 0.019 | 188.486 ± 1.891 | 191.423 ± 0.528 |
| Reverb | 10.140 ± 0.055 | 188.127 ± 0.702 | 198.641 ± 0.257 |
| Chorus | 6.593 ± 0.094 | 188.751 ± 2.354 | 193.487 ± 0.410 |
| Flanger | 4.122 ± 0.045 | 187.722 ± 0.128 | 191.868 ± 1.519 |
| Phaser | 10.237 ± 0.037 | 190.245 ± 0.482 | 200.511 ± 1.134 |
| EQ | 8.764 ± 0.023 | 187.411 ± 0.434 | 196.783 ± 0.592 |
| Compressor | 15.776 ± 0.077 | 187.468 ± 0.326 | 203.850 ± 0.446 |
| Limiter | 7.849 ± 0.124 | 195.079 ± 0.226 | 196.130 ± 0.874 |

固定Onの設定は次の通りです。単体と音源全体に同じ値を渡しています。

| 試作 | 固定Onの設定 |
| --- | --- |
| Delay | Free=250 ms／Sync=120 BPM・1/8、Feedback=35%、Mix=25%、Stereo |
| Reverb | Decay=2 s、Damping=6,000 Hz、Size=100%、Mix=25% |
| Chorus | Time=20 ms、Depth=2 ms、Rate=0.7 Hz、Mix=50% |
| Flanger | Time=2.5 ms、Depth=0.5 ms、Rate=0.25 Hz、Feedback=50%、Mix=50% |
| Phaser | Center=1,000 Hz、Depth=1,200 cent、Rate=0.5 Hz、Feedback=50%、Mix=50% |
| EQ | Low=120 Hz/+3 dB、Mid=1,000 Hz/−4 dB/Q=1、High=6,000 Hz/+2 dB |
| Compressor | Threshold=−18 dB、Ratio=4、Attack=10 ms、Release=100 ms、Knee=6 dB、Makeup=0 dB、Mix=100% |
| Limiter | Ceiling=−1 dB、Release=100 ms、Input Gain=+6 dB |

`main`の音源全体は **187.832 ± 0.539 ns／フレーム** でした。

![Component cost](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/component-cost.png)

![Synthesizer cost](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/synth-cost.png)

単体の値は入力の読込み・出力の書込みを含むコンポーネント入口の時間です。
音源全体の値はパラメータ更新・ノート処理・Synthesizer入口から出力バッファまでの時間です。
LimiterはOffでも240サンプルの遅延と検出を継続します。

### オートメーション

| 試作 | 連続変更の対象 | 4秒周期の範囲 |
| --- | --- | --- |
| Reverb | Decay | 1.2〜3.0 s |
| Chorus | Depth | 0.5〜3 ms |
| Flanger | Feedback | 20〜70% |
| Phaser | Center | 300〜1800 Hz |
| EQ | Mid Frequency | 600〜2400 Hz |
| Compressor | Threshold | −24〜−12 dB |
| Limiter | Ceiling | −6〜−1 dB |

通常の連続変更はブロック末尾の変更点まで正規化値を補間します。
固定値を同じ単一サンプル入口から渡す対照を用意し、系列入口から切り替わる負荷と、
パラメータが実際に変化する負荷を分けて比較しました。

| 試作 | 固定値・単一サンプル入口 | 連続変更・単一サンプル入口 | 対応平均差 |
| --- | ---: | ---: | ---: |
| Reverb | 233.677 ± 1.113 | 314.403 ± 3.748 | +80.725 |
| Chorus | 229.913 ± 1.329 | 245.184 ± 3.287 | +15.271 |
| Flanger | 225.354 ± 0.656 | 238.221 ± 0.466 | +12.867 |
| Phaser | 228.219 ± 0.885 | 242.781 ± 0.544 | +14.562 |
| EQ | 234.757 ± 2.190 | 289.621 ± 1.469 | +54.864 |
| Compressor | 246.945 ± 2.101 | 278.538 ± 0.856 | +31.593 |
| Limiter | 229.812 ± 0.315 | 257.695 ± 0.636 | +27.884 |

### DelayのFree／Sync

固定条件はFree=250 ms、Sync=120 BPM・1/8です。
変更条件は80〜160 BPMの4秒周期の三角変化で、Freeへも同じ遅延時間をブロック先頭で指定します。

![Delay modes](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/delay-sync-cost.png)

| 条件 | Free平均 ± SD | Sync平均 ± SD | Sync − Free平均 |
| --- | ---: | ---: | ---: |
| 固定 | 191.423 ± 0.528 | 192.008 ± 0.643 | +0.585 |
| 時間変更中 | 193.915 ± 0.255 | 194.776 ± 2.794 | +0.860 |

| 条件 | 平均差 | 95% CI | t（df=9） | p | Holm p |
| --- | ---: | --- | ---: | ---: | ---: |
| 固定 | +0.585 | [+0.138, +1.033] | 2.959 | 0.01597 | 0.1597 |
| 変更中 | +0.860 | [-1.212, +2.933] | 0.939 | 0.3722 | 1 |

![Delay block differences](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/delay-blocks.png)

同じ遅延時間での最大絶対波形差は固定時3.36×10⁻¹³、変更中5.65×10⁻¹³でした。
全試作のOff出力は`main`と完全一致しました。Limiterは追加240サンプル分を揃えて比較しています。
[波形照合の生値](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/audio-audit.json)を保存しています。

### 統計と再現資料

同じブロックの結果を対応付け、各条件と対応差のN・平均・標本SD・中央値・最小・最大、
両側の対応t検定のt・自由度・p・差の95%信頼区間を計算しました。
Off/main、On/Off、系列/単一サンプル入口、パラメータ変更、Delayモードを合わせた**43比較**を1つの族とし、
Holm補正pを求めています。差のShapiro–Wilk pとラグ1相関も記録しました。
無作為化とクールタイムは偏りを減らすための条件で、独立性を証明するものではありません。
差を検出できない結果は同等性の証明とは扱いません。
差のShapiro診断は43比較中23でp<0.05となりました。正規性への依存を点検する事後の感度分析として、
対応ペアのラベルを交換する全1,024通りの厳密ランダム化検定も保存しています。
この補助検定でも同じ43比較にHolm補正を行います。10ペアでは両側pの最小値が2/1024であり、
43比較の補正後に5%有意水準へ達する分解能がないため、補助検定を有意差の判定根拠には使いません。
計算は[SciPyの公式実装](https://docs.scipy.org/doc/scipy/reference/generated/scipy.stats.permutation_test.html)を使用しています。

- [条件ごとの全統計量CSV](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/statistics.csv)
- [対応差・t検定・信頼区間・Holm補正CSV](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/comparisons.csv)
- [全510測定CSV](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/measurements.csv) / [逐次保存JSONL](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/raw.jsonl)
- [事前の条件・乱数seed・全実行順](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/plan.json)
- [CPU・コンパイラー・全コミット・測定実行ファイルのSHA](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/performance/environment.json)
- [実験ソース・元ソースsnapshot・差分・全データ・再現手順](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effect-prototypes-2026-11-06/reproduction.tar.gz)

## 実装量と検証

各試作は独立したDSPコンポーネント、VST3パラメータ、保存形式、右側のGUIパネルを追加しています。
Rustテスト、fmt、Clippy、LinuxのSDK ABI（float32/64・100インスタンス）、GUI実操作と保存復元、
Windows x86_64 MSVCクロスビルドを確認しました。追加の本体依存関係は0です。

| 試作 | mainからの変更ファイル数 | 追加行 | 削除行 |
| --- | ---: | ---: | ---: |
| Delay | 17 | 698 | 76 |
| Reverb | 15 | 540 | 76 |
| Chorus | 15 | 565 | 106 |
| Flanger | 15 | 547 | 107 |
| Phaser | 15 | 553 | 106 |
| EQ | 15 | 489 | 75 |
| Compressor | 14 | 525 | 75 |
| Limiter | 17 | 580 | 118 |
