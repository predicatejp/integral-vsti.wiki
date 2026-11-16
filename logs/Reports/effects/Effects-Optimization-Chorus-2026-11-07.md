[エフェクト試作](Effect-Prototypes-2026-11-06) / [Chorus](Effect-Prototypes-Chorus-2026-11-06)

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

# Chorusの計算削減

<!-- GENERATED:final-results:BEGIN -->
## 不採用となった最終候補と元draftの正式比較

この候補には一部条件で有意な性能悪化があり、公開ソースとZIPは元draftを維持する。以下は不採用候補の測定記録。

元draft `4d41f278ac8f74e954b87c836ba86e47e8cc7ed5` と最終候補 `a6247d3d58a432e742227c431704f7d0c4c2c1fa` を新しい固定seedの16対応ブロックで比較した。初回候補間の探索結果とは分け、全425比較にHolm補正を適用した。

各値は平均±標本SD。時間はns/stereo frame、差は最終−元。CIは対応差のpointwise 95%信頼区間。

| 48 kHzの条件 | 元 | 最終 | 対応差 | 差の95% CI | t (df) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| コンポーネント固定On | 7.110 ± 0.251 | 6.523 ± 0.226 | -0.586 ± 0.352 | [-0.774, -0.399] | -6.655 (15) | 0.0025 |
| 音源全体・Saw chords On | 193.045 ± 1.613 | 192.475 ± 0.176 | -0.571 ± 1.614 | [-1.430, +0.289] | -1.414 (15) | 1 |

[全425条件の統計表](Effects-Optimization-Statistics-2026-11-07)では各条件のブロック数と検定統計量を表示する。

正式比較の測定区間での最大絶対誤差は `4.03844e-14`。測定区間の相対誤差RMSの最悪値は -272.48 dB。個別の境界・尾部試験は下記の探索記録に分けて示す。

![Chorus formal comparison](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/figures/chorus-cases.png)

[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/measurements.csv) · [波形誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/audio-audit.json)

測定候補の調査開始時draftからの変更量は追加29行・削除11行（試験を含む）。
<!-- GENERATED:final-results:END -->

## PRで追加する動作

[PR #74](https://github.com/predicatejp/integral-vsti/pull/74)は左右1tapずつの変調遅延を全Voiceの合成後・Master前に加える。Time・Depth・Rate・Mixを操作し、線形補間とf64 MCF LFOで生成する。Offでは既存の出力を保ち、初期設定とSineプリセットはOffにする。操作範囲と処理図は[Chorus試作仕様](Effect-Prototypes-Chorus-2026-11-06)を参照する。

## 最適化比較の基準

速度・音声差の基準は、同じエフェクトを持つ元draft `4d41f278ac8f74e954b87c836ba86e47e8cc7ed5`。PRのマージ先は`main`であり、このページの短縮率は「元draft→候補」の比較を示す。元draftと各候補の生値を分けて保存し、他条件の短縮で悪化条件を相殺しない。

## 採用判断と公開するソース

**最適化候補は不採用とし、公開するPRは元draft `4d41f278ac8f74e954b87c836ba86e47e8cc7ed5` を維持する。** round4で測定した候補は `a6247d3d58a432e742227c431704f7d0c4c2c1fa`。全425比較・16対応ブロックのHolm補正後にも、以下の処理時間増加が残った。単体処理や別条件の短縮で相殺しない。

| 48 kHzの条件 | 元draft → 候補 (ns/stereo frame) | 対応差 [個別95%CI] | 変化率 | t(15) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: |
| `on/sine-mono` | 18.6882 → 19.4728 | +0.7846 [+0.6125, +0.9567] | +4.1983% | 9.7157 | 2.5744e-05 |

[測定候補のHEAD](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/heads.json)・[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.json)。以下の探索図と数値は、測定した候補の検討記録として残す。

## round2の正式比較計画

round2の比較計画は8エフェクト合計425条件・20対応ブロック。各ブロックの全実行を無作為化し、5秒のクールタイム、各ケース100ms以上と1周以上のburn-inを設ける。個別の平均・対応差の95%信頼区間・t値と、425比較全体のHolm補正を併記する。


## 探索1：独立候補

元の試作は、左右1tapずつの線形補間とf64 MCF LFOでChorusを生成する。今回の課題は、毎サンプルの遅延位置換算と左右更新、Depth/Rate操作時の設定換算を、小さい変更で減らすこと。

以下は第1比較へ進めた候補の選別記録。ここに示す単体時間は探索用ハーネスの値である。

|候補|検証で分かったこと|探索時の判断|
|---|---|---|
|遅延位置をi32へ換算し、fractionも同じ整数型から求める|リング上限2^20内で音声はビット一致。単独の固定処理は約6.6%短縮|第1比較へ|
|左右LFO更新を読出しループの後へまとめる|単独の固定処理は約6.4%短縮。Rate操作は単独で悪化するため組合せを評価|組合せを第1比較へ|
|π/Fsの保持と全設定の重複比較削除|設定変更に必要な値だけを更新する。f64を1個追加|第1比較へ|
|f32の履歴|相対RMS誤差は−153dB以下だが、Depth操作は約6.6%遅くなる|見送り|
|sin/sqrt/逆sqrtの小角近似|音声と1時間の精度は許容内。組合せごとの速度差が大きい|追加候補として記録|
|初期充填判定の統合・inline指定|同値性を保つが、明確で一貫した短縮には至らない|第1案では採用しない|

第1案は`0e37313`。本体は12行追加・7行削除。f64 LFOと線形補間を保ち、追加状態は準備時に計算するπ/Fsだけ。組合せの単体比較は固定6.537→5.787ns（−11.5%）、Depth操作11.017→6.976ns（−36.7%）、Rate操作13.517→11.407ns（−15.6%）だった。[生値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/scaled-bench.json)

## 初回の全音源比較で残った課題

初回正式比較の単体固定処理は−6.38%だった一方、音源全体ではOffのSine単音が13.085→14.374ns/stereo frame（＋9.85%）、Onの同条件が＋1.55%、OffのSaw和音が＋0.29%となり、いずれも425比較のHolm補正後に悪化を検出した。 [初回全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round1/formal/comparisons.json)。

Off経路の生成コードを照合し、命令列が同じでも状態の配置やバイナリ内の配置が変わる点を調べた。計時差だけから原因を断定せず、状態配置を独立に比較した。[生成コードと配置のレビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/layout/review.md.txt)・[共通処理の比較](Effects-Optimization-Shared-2026-11-07)。

## 第1候補の精度と状態

44.1/48/96/192kHz、通常設定、Depth/Rate連続変更、端点切替、最大設定、Depth=0、Bypass、On/Off、reset、impulse、無音の44条件で比較した。最大絶対差3.27×10⁻¹²、最悪の相対RMS誤差−236.71dB。左右LFOのまとめと整数換算だけならビット一致し、π/Fsの演算順序変更が丸め差を生む。[音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/scaled-error.json)

1時間の精度は4レート×固定Rate 0.05/0.7/5Hzと64sampleごとの連続Rate変更を毎秒診断した。Chorusの最大状態差は2.43×10⁻¹¹、理想位相からの最大差は3.03×10⁻¹¹rad。2本のLFOは左右それぞれのf64状態を保持し、Rate操作時の位相を引き継ぐ。[長期結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/long-first-results.json)

![LFO長期精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/first-lfo-precision.png)

履歴は準備時に確保し、resetは有効数を0へ戻す。Bypassと再有効化、レート変更の契約を保つ。第1候補のfmt、all-targets clippy、Rust118テストが成功した。

## 探索の測定条件と再現資料

単体スクリーニングは48kHz、10ブロック。ブロック内で変更前と候補を無作為順に実行し、ブロック間を3秒空け、各jobで50ms以上のburn-in後に4秒相当のステレオ音声を生成した。単位はns/stereo frame。これは候補選別の結果であり、音源全体の正式比較と分けて読む。

![コンポーネント比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/first-component-cpu.png)

エラーバーは各平均値の95%信頼区間。個々の平均・SD・中央値・範囲、ブロック内の対応差・95%信頼区間・t値・自由度・p値は[全候補の統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/screening-summary.json)に保存した。探索表のp値は多重比較補正前である。

[再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/REPRODUCE.md.txt)・[全候補表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/screening-summary.md.txt)・[ソースと結果の指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/reproduction-files.json)・[測定時ソースとの照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/source-audit.json)。

## 統合時の追加探索

Clipper=Noneの後段ループで追加FXのOn/Off判定をループ外へ移す案を比較した。On正弦波は元draft比−6.630%、Off正弦波はround2比−10.188%だった。一方、Off位相変調はround2比+0.796%で有意に増加した。この段階では候補を最終確認へ進めた。採用判断は上記round4の全体比較による。

![Chorusの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/chorus-cpu.png)

左は元draft比、右はround2比。全164比較を1つの族とするHolm補正、10対応ブロック。横軸の負値は短縮、灰色は差未検出を表す。

[共通の比較条件・有意な悪化全6件・最終確認の方針](Effects-Optimization-Shared-2026-11-07#追加探索)・[全比較と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/RESULTS.md.txt)。

<!-- GENERATED:artifacts:BEGIN -->
## 試聴用バイナリと操作盤

バージョンは`dev-4d41f278ac8f74e954b87c836ba86e47e8cc7ed5`。

![Chorus GUI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/gui/chorus-gui-panel.png)

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[検証ログと各stageのcommit](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/results.json) · [ZIP・GUIのSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/artifacts.json)
<!-- GENERATED:artifacts:END -->
