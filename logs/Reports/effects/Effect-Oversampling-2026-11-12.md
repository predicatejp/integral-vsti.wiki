# エフェクタ系列の共有オーバーサンプリング

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

> このページはPR #94の実装と測定の記録です。オーバーサンプリングの削除は[PR #97](https://github.com/predicatejp/integral-vsti/pull/97)で行います。削除版の信号経路・パラメーター・遅延は[音源仕様](Instrument-Reference#信号経路と遅延)を参照してください。

追補: [Rateの即時切替修正・高音域のスペクトル](Effect-Rate-Live-Switch-2026-11-12)。追補の即時切替案（PR #95）は、全倍率で確保するディレイ履歴のメモリ使用量を理由に不採用としてクローズした。

[PR #94](https://github.com/predicatejp/integral-vsti/pull/94)、base: `main`。
比較元: `48e6b35ede9d6298da8b4483f1707b89851c20fa`。最終実装: `507f9937fa3d50da2b2199ea06114174c9d40c43`。

## 処理区間とUI

全Voiceのフィルタ出力をホストレートで合成し、その後を共有補間 → Eff 1 → Eff 2 → Eff 3 → EQ → Limiter → 共有間引き → Master Volumeの順に処理する。MasterのRateはx1／x2／x4、初期値x1。発振器・Voiceフィルタのレートはホストレートで維持する。

![処理区間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/flow.png)

![Masterに追加したRate](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/gui-panel.png)

Rateは選択番号0／1／2（ParamID `0x46585254`、正規化値0／0.5／1）。UIの選択状態は整数で保持する。IBStreamはv35・1068バイト、音色133設定＋Programの134パラメーターをホストへ公開する。SineのRateはx1。

## 課題1: 段ごとの遅延丸めを避ける

エフェクト種類・Limiter切替では遅延を固定する。DistortionのADAA2とバイパス補正でエフェクタ系列を内部3サンプルに揃え、LimiterはOffでも内部レートの5 ms先読みを保持する。

倍率をR、ホストレートをFsとすると、内部遅延は `D = 3 + ceil(Fs × R × 0.005)`。
間引き位相を `D % R` とすることで端数を吸収し、ホスト申告遅延を `FIR遅延 + floor(D / R)` とする。段ごとに切り上げる補正バッファは置かない。FIRの往復遅延はR=1／2／4で0／64／68ホストサンプル。

| Fs | x1 | x2 | x4 |
| --- | ---: | ---: | ---: |
| 44.1 kHz | 224 | 286 | 289 |
| 48 kHz | 243 | 305 | 308 |
| 96 kHz | 483 | 545 | 548 |
| 192 kHz | 963 | 1025 | 1028 |

48 kHzでは約5.063／6.354／6.417 ms。種類・Limiter切替時は同じ倍率の値を維持する。44.1／48／96 kHzのインパルス位置を申告値と照合した。

## 課題2: レート変更を音声スレッドの確保から分離する

Rateは非オートメーションのリスト設定とする。UIスレッドで変更を共有atomicへ書き、`IComponentHandler::restartComponent(kLatencyChanged)`を通知する。ホストの停止・再有効化を受けた`setActive(true)`で内部レートの資源を準備し、遅延値を更新する。レート切替時は発音と残響の履歴を初期化する。再入するホストでも借用をコールバックへ持ち越さず、同じ要求の再通知を防ぐ。

VST3が規定する停止・再有効化と遅延照会の順序は、[IComponentHandlerのRestartFlags](https://github.com/steinbergmedia/vst3_pluginterfaces/blob/master/vst/ivsteditcontroller.h)、[IAudioProcessor::getLatencySamples](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/classSteinberg_1_1Vst_1_1IAudioProcessor.html)による。非オートメーション設定とし、停止中だけ資源を確保するのは本音源の設計方針。

リサンプラは固定長履歴と最大128ステレオサンプルのスタック領域を使う。Delay・Reverb・Chorus・Limiterの履歴は選択中の内部レートに応じて停止中に準備する。ホスト48 kHzのDelay履歴3個はx1／x2／x4で合計24／48／96 MiB。Delayの資源上限は1スロット256 MiB。

テンポ同期Delay、ReverbのT60、Chorus／PhaserのLFO、CompressorのAttack／Release、Limiterの5 ms先読みと100 ms Releaseを内部レートで計算する。通常パラメーターの変更時刻はホストサンプル位置を維持し、同じホストサンプルに属する内部サンプルへ同じ設定値を適用する。

## 課題3: 共有LPFの音響特性

[タップ数比較で選んだ係数](Oversampling-reduced-taps-2026-11-01)を使用する。x2は129タップ・Kaiser β=4.6、x4はさらに17タップ・β=5.65のハーフバンド段を使う。対称性と補間の2相分解でゼロ入力への乗算を省く。補間・間引きを系列全体で共有する。

![間引きLPFと往復特性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/fir-response.png)

ソースの係数からSciPyのfreqzで評価。44.1 kHz出力、間引き側131072点、往復65536点。往復は補間係数と間引き係数の畳み込みをRサンプルごとに抽出した正確な線形系として評価した。係数は固定で、周波数境界はホストレートに比例する。

| 指標・44.1 kHz | x2 | x4 |
| --- | ---: | ---: |
| 間引きLPF・0〜20 kHzの最大利得偏差 | 0.027 dB | 0.030 dB |
| 間引きLPF・22.05 kHz以上の最小減衰 | 50.65 dB | 50.65 dB |
| 補間＋間引き・0〜20 kHzの最大利得偏差 | 0.055 dB | 0.059 dB |
| 補間＋間引き・20 kHzの利得 | −0.055 dB | −0.040 dB |

x2／x4では全スロットがOffでも補間・LPFを通る。x1はリサンプラを通さない。Limiterは内部サンプルのピークを制御し、その後のFIR補間特性は出力へ作用する。

## 課題4: x1の回帰と倍率ごとの負荷

Intel Core i9-14900K、Linux x86_64、CPU 0固定。Rust 1.99.1、LLVM 23.1.1、opt-level=3、panic=abort、codegen-units=16。48 kHz、256フレーム、4秒分の音声。各実行は音源準備と最低1周の演奏を含む実時間10 ms以上のburn-in後に測定する。

各比較10ブロック、ブロック間5秒。ブロック内のケース×変更前後を無作為に並べ、対応のある両側t検定と比較内のHolm補正を実施した。seedはmain対x1=11212011、x1対x2=11212012、x1対x4=11212013。標準スイートの22ケースと、エフェクト用8ケース＋既存auto-driveを使用する。全出力で有限性と実行間の再現性を確認した。

比較用の一時ハーネスは標準スイートと同じ音色・演奏で、Amp Sens=100%、Filter Sens=0%を両版へ設定した。133要素の基準設定から各版のCOUNT分を取り出し、共通のモジュール宣言を解決するため旧ソース側へ未使用のoversampling.rsを置いた。最終版のみ停止中に倍率を設定する。構築・倍率設定は測定区間に入らない。音源DSPの旧版実装はそのまま比較した。条件JSONにソース・バイナリ・共通ハーネスの識別値と比較側の対応を記録した。

### main対最終x1

22ケースの出力fingerprint・ピーク・RMSがすべて一致した。対応比較では3ケースで増加、3ケースで減少を検出した。増加を他ケースの減少で相殺して扱わない。

![x1性能回帰と対応差の信頼区間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/x1-regression.png)

| ケース | main平均 ns | x1平均 ns | 差 ns | 変化率 | 差の95% CI ns | Holm p |
| --- | ---: | ---: | ---: | ---: | --- | ---: |
| sine-mono | 17.831 | 18.831 | +1.000 | +5.61% | [+0.673, +1.328] | 0.001394 |
| saw-bass | 40.293 | 40.414 | +0.122 | +0.30% | [-0.149, +0.392] | 1 |
| triangle-pluck | 61.377 | 61.289 | -0.088 | -0.14% | [-0.501, +0.326] | 1 |
| square-lead | 40.047 | 40.005 | -0.043 | -0.11% | [-0.304, +0.219] | 1 |
| saw-chords | 193.546 | 193.265 | -0.280 | -0.14% | [-1.483, +0.923] | 1 |
| slow-pad | 284.597 | 285.206 | +0.610 | +0.21% | [+0.307, +0.913] | 0.02348 |
| three-osc-keys | 191.069 | 191.869 | +0.800 | +0.42% | [-0.195, +1.795] | 1 |
| phase-mod-bell | 85.611 | 85.709 | +0.098 | +0.12% | [-0.403, +0.600] | 1 |
| soft-bass | 48.501 | 48.581 | +0.079 | +0.16% | [-0.243, +0.402] | 1 |
| hard-lead | 42.223 | 42.439 | +0.216 | +0.51% | [-0.053, +0.484] | 1 |
| idle-pad | 6.168 | 6.169 | +0.001 | +0.02% | [-0.165, +0.167] | 1 |
| compressor-bass | 49.514 | 49.699 | +0.185 | +0.37% | [-0.095, +0.465] | 1 |
| compressor-chords | 204.188 | 204.764 | +0.577 | +0.28% | [+0.399, +0.754] | 0.000893 |
| auto-compressor-threshold | 418.367 | 419.391 | +1.024 | +0.24% | [+0.120, +1.927] | 0.3965 |
| auto-cutoff | 265.298 | 268.346 | +3.047 | +1.15% | [+0.405, +5.689] | 0.3962 |
| auto-resonance | 284.592 | 283.422 | -1.170 | -0.41% | [-4.341, +2.002] | 1 |
| auto-drive | 348.467 | 345.862 | -2.606 | -0.75% | [-3.858, -1.353] | 0.01996 |
| auto-mix | 349.749 | 347.222 | -2.527 | -0.72% | [-3.611, -1.443] | 0.0097 |
| auto-pan | 296.120 | 295.178 | -0.942 | -0.32% | [-2.204, +0.320] | 1 |
| auto-volume | 283.511 | 279.450 | -4.060 | -1.43% | [-5.010, -3.111] | 0.000104 |
| auto-width | 293.115 | 290.451 | -2.664 | -0.91% | [-4.462, -0.867] | 0.1273 |
| auto-phase-mod | 200.846 | 205.093 | +4.247 | +2.11% | [+1.635, +6.859] | 0.08144 |

Sine単音は17.83→18.83 ns（+5.61%、+1.00 ns）、slow-padは+0.21%、compressor-chordsは+0.28%の増加を検出した。Sine単音の差は48 kHzで1コアの約0.0048パーセントポイントに相当する。通常のEQ・Limiter・Masterのアセンブリはポインター位置を除いて同じ命令構成で、リサンプラ処理はx1経路へ入らない。追加した倍率分岐と生成コードの配置を含む差として報告する。

### 倍率の追加負荷

fx-*は標準saw-chordsの演奏・設定を共通に用いる。各単体ケースは先頭スロットに対応エフェクトを選び、残りはOff。DistortionはSoft、Gain=9 dB、Mix=40%。他は既定値。chainはSoft Distortion → Delay → Reverb、EQ On・High Gain=3 dB、Limiter On。auto-driveは標準ケースのGain連続変更。

![倍率別の処理時間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/rate-cost.png)

単位はステレオのホストサンプル1点あたりns。x1はx1対x2比較の平均値。x4の比率は別に対応測定したx1を分母にする。

| ケース | x1 ns | x2 ns | x4 ns | x2／対応x1 | x4／対応x1 |
| --- | ---: | ---: | ---: | ---: | ---: |
| fx-bypass | 193.42 | 251.26 | 272.95 | 1.299 | 1.411 |
| fx-distortion | 207.79 | 280.07 | 328.55 | 1.348 | 1.578 |
| fx-delay | 197.49 | 259.82 | 288.18 | 1.316 | 1.459 |
| fx-reverb | 203.47 | 272.06 | 311.55 | 1.337 | 1.534 |
| fx-chorus | 200.54 | 265.66 | 300.14 | 1.325 | 1.498 |
| fx-phaser | 204.02 | 272.65 | 314.19 | 1.336 | 1.540 |
| fx-compressor | 206.22 | 273.80 | 314.56 | 1.328 | 1.535 |
| fx-chain | 231.05 | 324.82 | 419.02 | 1.406 | 1.820 |
| auto-drive | 346.49 | 458.38 | 510.14 | 1.323 | 1.473 |

3段＋EQ＋Limiterの例はx2で約1.41倍、x4で約1.82倍。Voiceをホストレートに保つため音源全体の倍率は2倍・4倍より小さい。全9ケースでx2／x4の負荷増加を検出した。

有意差なしは同等性の証明ではない。図の信頼区間はケース別95%で、同時信頼区間ではない。差分の正規性検査とlag-1相関を統計CSVへ記録した。一部に外れ値・正規性からの逸脱があり、10ブロックの推定精度と実行環境に制限される。クールタイムだけで独立性を保証したとは扱わない。

### 途中案の記録

最初の接続版`e169599`では共通の後段呼び出しとMasterの処理を分けた。x1の対応比較でSine単音+3.10%、saw-chords+0.26%、auto-compressor-threshold+0.71%を検出したため、x1を従来のブロック処理へ直結する形へ整理した。最終版を新しいseedで全ケース再測定した結果が上表。最終版でも軽いケースの負荷増加が残る。途中版の結果も保存し、再測定結果の選別は行わない。

## 保存した測定資料

各統計CSVにはブロック数、変更前後・対応差の平均／標準偏差／中央値／最小／最大、t、自由度、p、Holm p、差の95% CI、正規性と自己相関の診断値を収める。runs CSVには全実行順、時刻、burn-in時間、測定時間、出力指標を保存する。

| 版・比較 | 条件・識別値 | 全実行 | 統計 |
| --- | --- | --- | --- |
| initial-main-x1 | [JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/initial-main-x1-conditions.json) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/initial-main-x1-runs.csv) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/initial-main-x1-statistics.csv) |
| initial-x1-x2 | [JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/initial-x1-x2-conditions.json) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/initial-x1-x2-runs.csv) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/initial-x1-x2-statistics.csv) |
| initial-x1-x4 | [JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/initial-x1-x4-conditions.json) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/initial-x1-x4-runs.csv) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/initial-x1-x4-statistics.csv) |
| final-main-x1 | [JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/final-main-x1-conditions.json) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/final-main-x1-runs.csv) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/final-main-x1-statistics.csv) |
| final-x1-x2 | [JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/final-x1-x2-conditions.json) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/final-x1-x2-runs.csv) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/final-x1-x2-statistics.csv) |
| final-x1-x4 | [JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/final-x1-x4-conditions.json) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/final-x1-x4-runs.csv) | [CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/final-x1-x4-statistics.csv) |

## 最終実装の検証・配布

Linux x86_64でRust単体160件、fmt／Clippy全ターゲット、公式SDKによるABI smoke（100インスタンス、float32/64、Rateの非オートメーション属性、同一値の通知重複防止、保存復元、再構成）、Steinberg Validator 47件が成功した。

FIRはゼロ挿入と直接畳み込みの参照波形を全間引き位相で照合（最大絶対差10⁻¹⁰未満）。遅延0〜11サンプルを通したインパルスの位置・DC利得・Resetを確認した。3倍率×7スロット種類で3ノート・EQ・Limiterを処理し、独立に組み立てた内部レート系列と4096サンプルを比較（最大絶対差10⁻⁴未満）。57サンプルのブロックと1サンプル処理を含む。

GUIはX11/Xvfb・Mesaで全コントロール、Rate切替によるUIスレッドでの停止・再有効化、再表示を確認した。画面の選択欄は他のドロップダウンと同じタイトル位置・整数選択を使用する。

![Rateをx4に設定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-oversampling-2026-11-12/gui-rate.png)

Windows x86_64 MSVCのビルドとZIP生成が成功。169ファイル、PE machine=0x8664、ZIP CRC、埋め込みバージョンとbuild-info.jsonのコミット一致を確認した。

配布名: `SampleVsti-windows-x86_64-pr94-507f9937fa3d50da2b2199ea06114174c9d40c43.zip`、27,033,979 bytes。
SHA-256: `e3fbd4c132a13b98b05ad568fa67fff8183e065f5cb9f5ef0e37e9a7af4f3887`。

## 機能削除版の検証

対象: `fdb8254071bc3df9b398feb78a4d0eebf0b1dd77`。比較基点は`main`の`5b954fcbf50ea2db1f4240716ff6046c9afff303`。
FIRと倍率処理、MasterのRate、VST3のEffect Rate、再有効化による倍率変更を削除し、全体をホストレートで処理します。
申告遅延は`3 + ceil(Fs × 0.005)`、保存形式はv36・1060バイト、音色132設定とProgramの計133パラメーターです。
Delayの上限は各64 MiB、44.1／48 kHzで3スロット合計24 MiBです。

Linux x86_64、Rust 1.99.1、公式VST3 SDK 3.8.1、Xvfb／Mesaで以下を確認しました。

| 検証 | 結果 |
| --- | --- |
| `cargo test --locked` | 156件成功 |
| `cargo fmt --check` / `cargo clippy --locked --all-targets -- -D warnings` | 成功 |
| `scripts/check-abi.py --gui` | 100インスタンス、float32/64、保存復元、イベント、遅延、全コントロールの操作・再表示が成功 |
| Steinberg Validator | 47件成功 |

![Rate削除後の操作盤](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/integral/gui-panel.png)
