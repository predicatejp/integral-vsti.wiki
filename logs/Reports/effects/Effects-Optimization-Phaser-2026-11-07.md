[エフェクト試作](Effect-Prototypes-2026-11-06) / [Phaser](Effect-Prototypes-Phaser-2026-11-06)

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

# Phaserの計算削減

<!-- GENERATED:final-results:BEGIN -->
## 不採用となった最終候補と元draftの正式比較

この候補には一部条件で有意な性能悪化があり、公開ソースとZIPは元draftを維持する。以下は不採用候補の測定記録。

元draft `840a80525bc63f3fd16a4462b43c2f11601d0a81` と最終候補 `b0f027a36ecff13028a90b53da1a0ac2beae4e8f` を新しい固定seedの16対応ブロックで比較した。初回候補間の探索結果とは分け、全425比較にHolm補正を適用した。

各値は平均±標本SD。時間はns/stereo frame、差は最終−元。CIは対応差のpointwise 95%信頼区間。

| 48 kHzの条件 | 元 | 最終 | 対応差 | 差の95% CI | t (df) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| コンポーネント固定On | 10.272 ± 0.077 | 9.921 ± 0.068 | -0.351 ± 0.112 | [-0.411, -0.292] | -12.529 (15) | 8.88e-07 |
| 音源全体・Saw chords On | 197.995 ± 2.786 | 197.297 ± 1.199 | -0.698 ± 3.100 | [-2.349, +0.954] | -0.900 (15) | 1 |

[全425条件の統計表](Effects-Optimization-Statistics-2026-11-07)では各条件のブロック数と検定統計量を表示する。

正式比較の測定区間での最大絶対誤差は `9.68114e-14`。測定区間の相対誤差RMSの最悪値は -275.24 dB。個別の境界・尾部試験は下記の探索記録に分けて示す。

![Phaser formal comparison](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/figures/phaser-cases.png)

[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/measurements.csv) · [波形誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/audio-audit.json)

測定候補の調査開始時draftからの変更量は追加27行・削除15行（試験を含む）。
<!-- GENERATED:final-results:END -->

## PRで追加する動作

[PR #76](https://github.com/predicatejp/integral-vsti/pull/76)は6段の正規化ラティスallpassを全Voiceの合成後・Master前に加える。Center・Depth・Rate・Feedback・Mixを操作し、f64 MCF LFOが作る64sampleごとの係数端点を線形補間する。Offでは既存の出力を保ち、初期設定とSineプリセットはOffにする。操作範囲と処理図は[Phaser試作仕様](Effect-Prototypes-Phaser-2026-11-06)を参照する。

## 最適化比較の基準

速度・音声差の基準は、同じエフェクトを持つ元draft `840a80525bc63f3fd16a4462b43c2f11601d0a81`。PRのマージ先は`main`であり、このページの短縮率は「元draft→候補」の比較を示す。元draftと各候補の生値を分けて保存し、他条件の短縮で悪化条件を相殺しない。

## 採用判断と公開するソース

**最適化候補は不採用とし、公開するPRは元draft `840a80525bc63f3fd16a4462b43c2f11601d0a81` を維持する。** round4で測定した候補は `b0f027a36ecff13028a90b53da1a0ac2beae4e8f`。全425比較・16対応ブロックのHolm補正後にも、以下の処理時間増加が残った。単体処理や別条件の短縮で相殺しない。

| 48 kHzの条件 | 元draft → 候補 (ns/stereo frame) | 対応差 [個別95%CI] | 変化率 | t(15) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: |
| `off/triangle-pluck` | 55.5874 → 55.7711 | +0.1836 [+0.1337, +0.2336] | +0.3304% | 7.8387 | 0.000370369 |
| `off/phase-mod-bell` | 77.9138 → 78.3884 | +0.4746 [+0.3762, +0.5730] | +0.6091% | 10.2796 | 1.23613e-05 |

[測定候補のHEAD](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/heads.json)・[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.json)。以下の探索図と数値は、測定した候補の検討記録として残す。

round4の測定候補はCenterのVST3換算を元draftの`pow`式へ戻した版である。[保存換算の判断](Effects-Optimization-Shared-2026-11-07#保存abiの照合に基づくパラメーター換算の選択)と、DSP側の性能不採用を区別する。

## round2の正式比較計画

round2の比較計画は8エフェクト合計425条件・20対応ブロック。各ブロックの全実行を無作為化し、5秒のクールタイム、各ケース100ms以上と1周以上のburn-inを設ける。個別の平均・対応差の95%信頼区間・t値と、425比較全体のHolm補正を併記する。


## 探索1：独立候補

元の試作は6段の正規化ラティスallpassを持ち、f64 MCF LFOから64sampleごとに係数端点を作り、その間を線形補間する。今回は左右の同じ計算と、Rate/Centerの換算を減らすことを課題にした。

以下は第1比較へ進めた候補の選別記録。ここに示す単体時間は探索用ハーネスの値である。

|候補|検証で分かったこと|探索時の判断|
|---|---|---|
|左右allpassを同時に更新する記述へ整理|音声はビット一致。単独固定処理は約3.6%短縮|第1比較へ|
|Fsに代えてπ/Fsを保持|係数設計とLFOの除算を省く。状態の要素数は同じ|第1比較へ|
|Centerの100×40^nを100×exp2(log2(40)×n)へ換算|整数401tickの往復を維持。正規化換算を含む操作で短縮|第1比較へ|
|tan/exp2の有理近似|音声差は−128dB以下でも、操作中の処理が約40〜60%遅くなる|見送り|
|小角LFO近似|1時間の精度は許容内だが、Center操作で約60%遅くなる構成がある|第1案では採用しない|
|共通逆数・補間端点補正の移動・inline指定|音声差は小さい、またはビット一致だが、安定した速度改善につながらない|第1案では採用しない|

第1案は`2c198e4`。本体は11行追加・12行削除。単体比較は固定9.704→9.410ns（−3.0%）、Rate操作18.342→10.071ns（−45.1%）、正規化Center換算を含む操作12.875→10.069ns（−21.8%）、Mix操作時の一定Center換算を含む処理13.040→10.027ns（−23.1%）。[生値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/phaser-final-bench.json)

関数の大きさや呼出し構造が変わると、インライン化の判断も変わる。近似式の演算数だけで高速化を断定せず、全音源での比較と併せて判断する。

## 探索2：係数式の整理

第1案を基準に、tanのPadé近似をP/Qのままallpassへ正規化し、途中の除算を省く案を比較した。固定時は0.68%短縮したが、操作時は59〜92%増加した。係数設計関数をインライン展開しない指定では大幅増加が解消するものの、5条件全ての対応差95%CIが0をまたいだ。`b=(1−a)√t`だけの小さい置換も、固定処理で明確な利益が出なかったため、追加採用しない。

![係数計算の第2比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/stage2/stage2-cpu.png)

P/Q系の最大絶対音声差は2.61×10⁻⁹、相対RMS誤差−191.20dB以下。係数を44.1kHzからf64最大有限値まで走査し、有限性と丸め誤差を確認した。`a=tan(x−π/4)`への置換は、大きいFsで減算の丸めにより周波数依存を失うため採用しない。[数式・採否と再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/stage2/report.md.txt)・[全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/stage2/screening-summary.json)。

## 初回の全音源比較で残った課題

初回正式比較の単体固定処理は−3.22%だった一方、音源全体のOffでは位相変調音が＋0.84%、Mix操作が＋0.63%、Volume操作が＋0.45%となり、425比較のHolm補正後に悪化を検出した。 [初回全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round1/formal/comparisons.json)。

Off経路の生成コードを照合し、命令列が同じでも状態の配置やバイナリ内の配置が変わる点を調べた。計時差だけから原因を断定せず、状態配置を独立に比較した。[生成コードと配置のレビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/layout/review.md.txt)・[共通処理の比較](Effects-Optimization-Shared-2026-11-07)。

## 第1候補の精度と状態

44.1/48/96/192kHz、通常設定、Center/Rate連続変更、端点切替、最大設定、Depth=0、Bypass、On/Off、reset、impulse、無音、正規化Center換算を含む52条件で比較した。最大絶対差7.69×10⁻¹³、最悪の相対RMS誤差−267.67dB。[音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/phaser-final-error.json)

1時間のLFO精度は4レート×固定Rate 0.05/0.7/5Hzと64sampleごとの連続Rate変更を毎秒診断し、最大状態差1.15×10⁻¹¹。ラティス状態の座標とRate変更時の位相を保つ。[長期結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/long-first-results.json)

![LFO長期精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/first-lfo-precision.png)

ラティスの更新行列は同じで、係数の線形補間中もa²+b²≤1となる設計を維持する。On/Off・停止・レート変更時の初期化も同じ。第1候補のfmt、all-targets clippy、Rust117テストが成功した。

## 探索の測定条件と再現資料

単体スクリーニングは48kHz、10ブロック。ブロック内で変更前と候補を無作為順に実行し、ブロック間を3秒空け、各jobで50ms以上のburn-in後に4秒相当のステレオ音声を生成した。単位はns/stereo frame。これは候補選別の結果であり、音源全体の正式比較と分けて読む。

![コンポーネント比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/first-component-cpu.png)

エラーバーは各平均値の95%信頼区間。個々の平均・SD・中央値・範囲、ブロック内の対応差・95%信頼区間・t値・自由度・p値は[全候補の統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/screening-summary.json)に保存した。探索表のp値は多重比較補正前である。

[再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/REPRODUCE.md.txt)・[全候補表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/screening-summary.md.txt)・[ソースと結果の指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/reproduction-files.json)・[測定時ソースとの照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/source-audit.json)。

## 統合時の追加探索

Clipper=Noneの後段ループで追加FXのOn/Off判定をループ外へ移す案を比較した。有効・無音条件は元draft比−2.787%だった。ほかの条件の差未検出を同等性とは扱わず、この段階では候補を最終確認へ進めた。採用判断は上記round4の全体比較による。

![Phaserの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/phaser-cpu.png)

左は元draft比、右はround2比。全164比較を1つの族とするHolm補正、10対応ブロック。横軸の負値は短縮、灰色は差未検出を表す。

[共通の比較条件・有意な悪化全6件・最終確認の方針](Effects-Optimization-Shared-2026-11-07#追加探索)・[全比較と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/RESULTS.md.txt)。

<!-- GENERATED:artifacts:BEGIN -->
## 試聴用バイナリと操作盤

バージョンは`dev-840a80525bc63f3fd16a4462b43c2f11601d0a81`。

![Phaser GUI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/gui/phaser-gui-panel.png)

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[検証ログと各stageのcommit](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/results.json) · [ZIP・GUIのSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/artifacts.json)
<!-- GENERATED:artifacts:END -->
