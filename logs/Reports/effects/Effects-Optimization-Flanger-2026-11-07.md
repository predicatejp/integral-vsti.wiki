[エフェクト試作](Effect-Prototypes-2026-11-06) / [Flanger](Effect-Prototypes-Flanger-2026-11-06)

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

# Flangerの計算削減

<!-- GENERATED:final-results:BEGIN -->
## 元draftを維持した対照測定

元draft `a4aa3ead8f1e095fea73a246b6d4e909153adea6` と最終候補 `a4aa3ead8f1e095fea73a246b6d4e909153adea6` を新しい固定seedの16対応ブロックで比較した。今回の最適化候補は採用せず、元draftを維持した。新旧ラベルには同じバイナリを使い、時間変動のA/A対照として測定した。表の差を最適化率として扱わない。全425比較にHolm補正を適用した。

各値は平均±標本SD。時間はns/stereo frame、差は最終−元。CIは対応差のpointwise 95%信頼区間。

| 48 kHzの条件 | 元 | 最終 | 対応差 | 差の95% CI | t (df) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| コンポーネント固定On | 4.131 ± 0.033 | 4.110 ± 0.016 | -0.021 ± 0.037 | [-0.041, -0.000826] | -2.220 (15) | 1 |
| 音源全体・Saw chords On | 190.736 ± 0.129 | 191.673 ± 2.917 | +0.937 ± 2.970 | [-0.645, +2.520] | 1.263 (15) | 1 |

[全425条件の統計表](Effects-Optimization-Statistics-2026-11-07)では各条件のブロック数と検定統計量を表示する。

正式比較の測定区間での最大絶対誤差は `0`。測定区間の相対誤差RMSの最悪値は 測定区間のRMS差0または参照無音。個別の境界・尾部試験は下記の探索記録に分けて示す。

![Flanger formal comparison](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/figures/flanger-cases.png)

[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/measurements.csv) · [波形誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/audio-audit.json)

調査開始時draftからの変更量は追加0行・削除0行（試験を含む）。
<!-- GENERATED:final-results:END -->

## PRで追加する動作

[PR #75](https://github.com/predicatejp/integral-vsti/pull/75)は左右独立の短い遅延帰還を全Voiceの合成後・Master前に加える。Time・Depth・Rate・Feedback・Mixを操作し、線形補間と共通のf64 MCF LFOを使う。Offでは既存の出力を保ち、初期設定とSineプリセットはOffにする。操作範囲と処理図は[Flanger試作仕様](Effect-Prototypes-Flanger-2026-11-06)を参照する。

## 最適化比較の基準

速度・音声差の基準は、同じエフェクトを持つ元draft `a4aa3ead8f1e095fea73a246b6d4e909153adea6`。PRのマージ先は`main`であり、このページの短縮率は「元draft→候補」の比較を示す。元draftと各候補の生値を分けて保存し、他条件の短縮で悪化条件を相殺しない。

## 採用判断と公開するソース

**最適化候補は不採用とし、公開するPRとround4の測定には元draft `a4aa3ead8f1e095fea73a246b6d4e909153adea6` を維持する。**探索候補の単体短縮だけを理由に採用せず、全体比較で残った悪化を踏まえて元draftのソースを維持する。 [固定した全HEAD](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/heads.json)と[保存換算の判断](Effects-Optimization-Shared-2026-11-07#保存abiの照合に基づくパラメーター換算の選択)に対応する。

## round2の正式比較計画

round2の比較計画は8エフェクト合計425条件・20対応ブロック。各ブロックの全実行を無作為化し、5秒のクールタイム、各ケース100ms以上と1周以上のburn-inを設ける。個別の平均・対応差の95%信頼区間・t値と、425比較全体のHolm補正を併記する。


## 探索1：独立候補

元の試作は、左右独立の遅延帰還と共通のf64 MCF LFOを持つ。固定状態の処理は約3.8ns/stereo frameと短く、今回はRate操作で繰り返していた周波数換算を主な候補にした。

以下は第1比較へ進めた候補の選別記録。ここに示す単体時間は探索用ハーネスの値である。

|候補|検証で分かったこと|探索時の判断|
|---|---|---|
|π/Fsをprepare時に保持|f64 1個の追加でRate変更時の除算を省く。単体Rate操作は約48.9%短縮|第1比較へ|
|入力の仮書込みを削除|初回は速度差が小さく、設定別に符号が変わった。境界条件を広げて追加比較|下記の探索2で再評価|
|遅延位置のi32化とfraction換算|音声はビット一致だが、固定処理は約3.6%遅くなる|見送り|
|f32の履歴|相対RMS誤差は−146dB以下。固定処理は約6.1%遅くなる|見送り|
|sin/sqrt/逆sqrtの小角近似|1時間の精度は許容内。Rate操作で大きく短縮する一方、固定処理の悪化がある構成も生じた|追加候補として記録|
|隣接読出しの判定統合・inline指定|一貫した大きな改善には至らない|第1案では採用しない|

第1案は`62094b2`。本体は5行追加・1行削除。遅延と帰還の処理は同じ計算を使い、準備時のπ/FsをRate操作で再利用する。単体比較は固定3.799→3.812ns（+0.3%）、Feedback操作6.900→6.892ns（−0.1%）、Rate操作18.135→9.265ns（−48.9%）。Rate経路の短縮を固定時の短縮率として扱わない。[生値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/scaled-bench.json)

## 探索2：二重書込みの削除

最短遅延は設定上2.205sampleで、現在のwrite位置を読まない。原音を先に書いてから同じ位置へfeedback込みの値を上書きする2回のstoreを1回にした。追加は根拠コメントだけで、State・分岐を増やさない。追加候補は`915b955`、fmt・117テスト・all-targets clippyが成功した。

通常4レートの112条件と全リング確保境界の312条件で出力がビット一致した。境界試験ではLFOを意図的に±1.02へ設定し、毎sample Rate切替も検証した。1時間のLFO精度資料と併せ、整数遅延が0にならない余裕を確認した。

第1案からの単体固定処理は3.8027→3.7342ns/stereo frame（−1.80%）。新たな15対のHolm補正では、第1案側の固定・最長遅延・最短遅延と負Feedbackで短縮を検出し、悪化判定はなかった。元版側の毎sample Rate急変には＋1.31%の悪化が残り（Holm p=.0286）、通常の連続操作と区別して記録する。

![先行store削除の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/flanger-store/store-cpu.png)

[根拠・境界・比較条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/flanger-store/report.md.txt)・[15対の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/flanger-store/summary.json)。Bypassにも時間差があるため、単体の改善率をstore数だけの因果効果とはみなさず、全音源比較で判断する。

## 初回の全音源比較で残った課題

初回正式比較の単体固定処理は−0.26%で差を検出しなかった。音源全体では48kHzのOff・位相変調音が＋0.70%、Off・位相変調操作が＋0.77%、44.1kHzのOn・位相変調音が＋0.88%となり、425比較のHolm補正後に悪化を検出した。 [初回全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round1/formal/comparisons.json)。

Off経路の生成コードを照合し、命令列が同じでも状態の配置やバイナリ内の配置が変わる点を調べた。計時差だけから原因を断定せず、状態配置を独立に比較した。[生成コードと配置のレビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/layout/review.md.txt)・[共通処理の比較](Effects-Optimization-Shared-2026-11-07)。

## 第1候補の精度と状態

44.1/48/96/192kHz、通常設定、Feedback/Rate連続変更、端点切替、最大設定、Depth=0、Bypass、On/Off、reset、impulse、無音の44条件で比較した。最大絶対差2.58×10⁻¹³、最悪の相対RMS誤差−259.25dB。[音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/scaled-error.json)

1時間の精度は4レート×固定Rate 0.05/0.7/5Hzと64sampleごとの連続Rate変更を毎秒診断した。最大状態差1.15×10⁻¹¹。Rate変更時の物理的な位相を引き継ぐ座標変換とf64状態を維持した。[長期結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/long-first-results.json)

![LFO長期精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/first-lfo-precision.png)

準備時にリングと換算係数を更新し、resetは履歴の有効数を0へ戻す。処理中の確保を要さず、On/Offとレート変更の扱いを保つ。第1候補のfmt、all-targets clippy、Rust117テストが成功した。

## 探索の測定条件と再現資料

単体スクリーニングは48kHz、10ブロック。ブロック内で変更前と候補を無作為順に実行し、ブロック間を3秒空け、各jobで50ms以上のburn-in後に4秒相当のステレオ音声を生成した。単位はns/stereo frame。これは候補選別の結果であり、音源全体の正式比較と分けて読む。

![コンポーネント比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/first-component-cpu.png)

エラーバーは各平均値の95%信頼区間。個々の平均・SD・中央値・範囲、ブロック内の対応差・95%信頼区間・t値・自由度・p値は[全候補の統計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/screening-summary.json)に保存した。探索表のp値は多重比較補正前である。

[再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/REPRODUCE.md.txt)・[全候補表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/screening-summary.md.txt)・[ソースと結果の指紋](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/reproduction-files.json)・[測定時ソースとの照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/lfo/source-audit.json)。

## 統合時の追加探索

Clipper=Noneの後段ループで追加FXのOn/Off判定をループ外へ移す案を比較した。この探索では元draftに対する有意な短縮を検出せず、最終確認には元draftを維持する。前段で検出した悪化を、今回の差未検出だけで解消したとは扱わない。

![Flangerの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/flanger-cpu.png)

左は元draft比、右はround2比。全164比較を1つの族とするHolm補正、10対応ブロック。横軸の負値は短縮、灰色は差未検出を表す。

[共通の比較条件・有意な悪化全6件・最終確認の方針](Effects-Optimization-Shared-2026-11-07#追加探索)・[全比較と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/RESULTS.md.txt)。

<!-- GENERATED:artifacts:BEGIN -->
## 試聴用バイナリと操作盤

バージョンは`dev-a4aa3ead8f1e095fea73a246b6d4e909153adea6`。

![Flanger GUI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/gui/flanger-gui-panel.png)

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[検証ログと各stageのcommit](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/results.json) · [ZIP・GUIのSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/artifacts.json)
<!-- GENERATED:artifacts:END -->
