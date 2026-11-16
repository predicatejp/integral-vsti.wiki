[最適化調査](Effects-Optimization-2026-11-07) / Limiter

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

# Limiter: 窓の添字・平均・設定換算の比較

現在の試作における[単発インパルスの各内部変数・出力応答](Limiter-Impulse-2026-11-10)を追加した。

<!-- GENERATED:final-results:BEGIN -->
## 最終候補と元draftの正式比較

元draft `a02d90f915f5b49727f3bbea951e4c0aa2376495` と最終候補 `b38b50366e6b18d84c26bd053df2bfe69b8bd79b` を新しい固定seedの16対応ブロックで比較した。初回候補間の探索結果とは分け、全425比較にHolm補正を適用した。

各値は平均±標本SD。時間はns/stereo frame、差は最終−元。CIは対応差のpointwise 95%信頼区間。

| 48 kHzの条件 | 元 | 最終 | 対応差 | 差の95% CI | t (df) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| コンポーネント固定On | 7.927 ± 0.071 | 7.108 ± 0.074 | -0.819 ± 0.075 | [-0.859, -0.779] | -43.515 (15) | 1.37e-14 |
| 音源全体・Saw chords On | 196.801 ± 2.361 | 195.363 ± 1.981 | -1.438 ± 3.208 | [-3.148, +0.271] | -1.793 (15) | 1 |

[全425条件の統計表](Effects-Optimization-Statistics-2026-11-07)では各条件のブロック数と検定統計量を表示する。

正式比較の測定区間での最大絶対誤差は `2.24265e-14`。測定区間の相対誤差RMSの最悪値は -276.11 dB。個別の境界・尾部試験は下記の探索記録に分けて示す。

![Limiter formal comparison](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/figures/limiter-cases.png)

[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/measurements.csv) · [波形誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/audio-audit.json)

調査開始時draftからの変更量は追加69行・削除24行（試験を含む）。
<!-- GENERATED:final-results:END -->

[Limiter試作 PR #78](https://github.com/predicatejp/integral-vsti/pull/78) は、240サンプルの先読み、241サンプル窓の左右sample peak最大値、Release包絡と矩形平均からゲインを求める。Offでも同じ遅延と内部検出履歴を進める。今回はこの動作を維持し、循環添字、平均計算、設定変更時の指数計算を比較した。方式の背景は[Limiter調査](Effects-Limiter-2026-11-05)、操作値と接続位置は[試作仕様](Effect-Prototypes-Limiter-2026-11-06)を参照。

## 採用した最終構成

round4の `b38b50366e6b18d84c26bd053df2bfe69b8bd79b` を採用する。16対応ブロック・全425比較へのHolm補正では、Limiterの50条件中19条件で短縮を検出し、31条件では差を検出せず、有意な増加は0条件だった。48 kHzのコンポーネント固定Onは元draftより10.33%短縮した。全体Synthの条件ごとの結果は正式比較表に示し、単体の短縮率と区別する。

元draftからの変更は`limiter.rs`と`synth.rs`の追加69行・削除24行（回帰試験を含む）。最終commitで116 Rust tests、fmt、clippy、100インスタンスのC++ ABI試験とGUI操作・復元・再表示、VST3 Validatorの47試験に合格し、Windows MSVCバンドルZIPを生成した。パラメーター換算は元draftと同じで、u32の窓番号・queue添字・総和単位のgain計算・DSP指数換算と、共通状態を先に置く配置を採用した。固定240サンプルの先読みとOff時の検出継続を保つ。

[最終sourceの変更量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-source-size.json)・[commitに対応する検証記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/results.json)・[全425比較の統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.json)。

## 比較の範囲

通常音声の誤差RMS/参照RMSを10⁻⁴（−80 dB）以下とし、最大絶対差も記録する。Offと無音のbit一致、固定240サンプルの追加遅延、設定変更時も継続する履歴、Master前のsample-peak上限を別に検査した。瞬時のpeak上限は一般のRMS誤差で置き換えない。

「独立候補と絞り込み」節の単体時間は **初期診断値** で、単位は **ns/stereo frame**。screen01は3ブロック、screen02〜07は5ブロックであり、現行の最低10ブロックを満たさない。screen04〜07の保存metadataは150 ms burn-in・400 ms測定・2秒休止で、休止時間も現行の最低3秒に達しない。screen01〜03は同一binaryと独立metadataを保持していないため、当時の全条件を同じ実行物で再現できるとは扱わない。数値は探索履歴に限定し、最終の採否・有意差・確定改善率は要件を満たす後続比較で判断する。「連続変更」は全設定を動かす計算負荷の切り分けを表す。

[記録区分の詳細](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/INITIAL-DIAGNOSTIC-NOTICE.md.txt)、[初期診断一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/REPORT.md.txt)、[初期集計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/summary.json)。

## 最終候補の単体比較

検出窓と遅延を維持してqueue格納先のmask化・履歴位置の折返し・Ceilingと総和の単位統一・指数換算を行い、sample番号をu32へ縮小した。コンポーネントは元draftの13,584→12,800 bytes。元draftに対して+65/−22行（うち追加回帰試験29行）である。

新たに固定した43候補の共通ハーネスを、10無作為ブロック・150 ms以上かつ最低1周のburn-in・400 ms以上測定・5秒休止で比較した。全157対へHolm補正を適用する。単位はns/stereo frameで、負の変化率は短縮。全設定変更は計算負荷の診断条件とし、通常演奏の代表オートメーションとは区別する。

|条件|元draft平均|最終候補平均|対応平均差|Holm判定|
|---|---:|---:|---:|---|
|固定入力|8.3564|7.3965|-11.487%|短縮|
|全設定の連続変更|29.3264|18.3459|-37.442%|短縮|
|Off|7.8912|7.0076|-11.196%|短縮|

第1案からu32へ変えた単体比較では固定/全設定変更の差を検出せず、Offは2.08%短縮した。全体SynthのSine条件では状態サイズ・コード配置も含めた差が現れたため、単体命令の高速化と同一視しない。通常の最大相対RMS差4.34×10⁻¹⁴、最大絶対差5.17×10⁻¹⁴、Ceiling超過の最大は丸め誤差1.36×10⁻¹³で検証許容10⁻⁹以内。Off/無音はbit一致、116 Rust tests、fmt、clippyに合格した。

![Limiter全単体候補](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/limiter-candidates.png)

図の†は精度条件を満たさない候補を示す。主3条件の123対をCompressor/Limiterの2図に表示し、低入力・無音と別基準による34対を次図に表示する。全157対の対応は[図の一覧JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/figure-coverage.json)に保存した。

![追加34比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/additional-comparisons.png)

[全結果・精度判定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/RESULTS.md.txt)、[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/comparisons.json)、[測定生値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/raw.jsonl)、[条件と再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/common-screen/README.md.txt)。

## 独立候補と絞り込み

| 候補 | 初期診断の観測と当初の検証方針 |
| --- | --- |
| 平均の除算を定数の逆数乗算にする | screen01の固定8.349→8.236。共通排他導入前の参考測定であり、効果は小さい。次の総和単位の式も比較した |
| Ceilingを平均窓の総和と同じ単位へ換算する | `C/(S/241)`を`(241C)/S`へ変形する。平均を明示的に求める処理を除け、既存の状態だけで記述できる |
| queue格納先のみ2の冪へ拡張する | 最大値窓は241点を維持し、格納先を256点にして添字の剰余をmaskへ変換する。screen01では固定8.349→7.626、Off7.892→7.262。組合せ候補を排他付き測定で再評価した |
| 音声・平均履歴の添字を境界で0へ戻す | 240/241点の配列長を維持し、範囲内の添字を1増加させて端点で折り返す。queueのmask化と総和単位の式を合わせたscreen03では固定8.180→7.266、Off7.856→7.033 |
| dB・Release係数を`exp2`で換算する | screen02の全組合せでは固定8.230→7.234、連続変更29.463→17.999、Off7.872→6.911。新しい近似関数を追加しない |
| queueのageをu8へ縮小する | screen02の同組合せ7.234/17.999/6.911に対しu8案7.263/18.265/6.996（固定/連続変更/Off）。型の制約を増やす利益が得られなかった |
| head/lengthをhead/tailへ変更する | screen04の同組合せ7.361/18.088/6.933に対し、head/tailとu8を使う案7.833/18.620/7.592。方式の変更を加えない |
| 同じ平均値の間はgain商をcacheする | 窓の最大値が同じでもReleaseと平均で総和は変わるため、比較対象は総和そのものになる。screen03のmask/折返し/総和案7.266/28.591/7.033に対しcache案7.469/29.033/7.455。状態と分岐の追加を正当化する利益が得られなかった |
| 包絡・移動平均・総和をf32に縮小する | screen05で通常音声のRMS差−69.07 dB、最大絶対差1.418×10⁻³、Ceiling超過2.966×10⁻⁴。精度と上限の両条件を満たさず棄却した |
| gain計算をenabled分岐内へ移動する | 既存のLLVM出力で既にenabled判定が比較・除算より先にある。panic位置定数名以外の命令列が一致し、追加の変更を必要としなかった |

小さな中央値差を統計的な優劣の確定とは扱わない。表は候補を絞るための比較であり、元PR全体の性能改善率ではない。全候補の各試行は[集計表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/REPORT.md.txt)と[JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/summary.json)へ残した。

## 最初の統合候補の計算式と資源量

矩形平均の総和を`S`、窓長を`W=241`、線形Ceilingを`C`とすると、

```text
変更前: g = S/W > C ? C/(S/W) : 1
変更後: g = S > W*C ? W*C/S : 1
```

`WC`をCeiling変更時に保持すれば、平均を求める除算が不要になる。浮動小数点の丸め順序は変わるため、音声誤差とCeiling超過を実測で検査する。

最大値queueの格納先だけを241→256要素にし、実際の窓・遅延・平均長は維持する。コンポーネントは13,584→13,824 bytes（+240 bytes）、DSP部分の変更は+34/−20行。状態はf64のままとし、移動和の精度補償などの追加機構を導入しない。設定変更時のInput Gain・Ceiling・Release係数に等価な`exp2`式を用いる。追加FXのRelease時間換算にも同式を試したが、最終構成の`parameters.rs`は元draftへ戻した。[保存換算の判断](Effects-Optimization-Shared-2026-11-07#保存abiの照合に基づくパラメーター換算の選択)を参照。

## 初回候補の精度と機能契約

44.1/48/96/192 kHzで通常入力・noise・無音・段差・reset・上昇/下降ramp・DC・impulseを比較した。下降rampと241/256サンプル間隔のimpulseも使い、queueが長くなる条件と循環境界を通した。1秒ケースの通常音声RMS差は−267.25 dB以下、最大絶対差は5.174×10⁻¹⁴。振幅10⁸⁰の数値ストレスは別のcase14として保存した。

120秒相当の入力・設定変化では、最大RMS差/参照RMSは1.6189×10⁻¹³、最大絶対差は2.5252×10⁻¹³。Ceiling超過の最大は丸め誤差5.8009×10⁻¹³であり、検証の丸め許容10⁻⁹以内だった。Off/無音はbit一致し、On/Offを変えても追加240サンプルの時間位置と内部検出を保つ。

この段階ではLimiter試作の115 Rust tests、fmt、clippy全対象の警告をエラーとして扱う検査が成功した。追加時間換算の整数tick往復と精度もCompressorと同じ条件で検査した。

## 追加候補: サンプル番号の32bit化

最大値queueの入力sample番号と現在のframeをu64からu32へ縮小した。検出窓は241点なので、差を`wrapping_sub`で計算すれば32bitの折り返しを越えても期限判定を維持できる。queue容量や履歴の計算式は同じで、状態領域を13,824→12,800 bytesへ縮小する。

第1案に対する全体Synthの独立比較では、SineのOffを9.98%、Onを9.16%短縮した。元draftに対してもOff 3.02%、On 2.99%の短縮だった。48 kHz / 256フレーム、10無作為ブロック、各ケース100 ms burn-in、4秒相当生成、5秒休止、34比較全体のHolm補正を用いた。元draftとの8条件は全て有意な短縮、第1案との比較では有意な悪化を検出しなかった。型変更はコンポーネントと親Stateの配置やコード生成にも影響するため、効果を整数演算単体の高速化とは解釈しない。

第1案との8演奏条件は全6秒bit一致。u32の折り返し直前から4種類の連続入力・設定変更・resetを通す検証に加え、製品には増加・減少・単発入力の短い折り返し回帰試験を置いた。116 Rust tests、fmt、clippyに合格した。

[34対の全結果・条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/focused/RESULTS.md.txt)、[比較統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/focused/results/comparisons.json)、[音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/focused/audio-audit.json)、[wrap検証源](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/limiter-u32/wrap-test.rs)。

![Limiter focused comparison](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/focused/limiter-focused.png)

## 統合時の状態配置を分離して検証

u32単独案を再ビルドして行ったRound2の20ブロック比較では、元draftに対しSine Offが8.88%、Onが7.66%増えた。単体Offは8.41%、固定Onは10.25%短縮しており、単体計算の改善がそのまま音源全体へ反映されるとは限らなかった。探索時のu32版とRound2版は、ハーネスのmodule pathと`cfg(test)`の回帰試験を除いて実処理ソースが同じである。処理式だけで探索時との反転を説明せず、状態配置やコード生成を候補原因として扱う。

そこで、u32版の`SynthesizerState`へ`repr(C)`を付け、Limiterを共通状態の後へ置く案を追加比較した。型の宣言順を固定する4行追加・2行削除で、Limiterの履歴・音声処理式・所有関係を維持する。キャッシュミスやヒープアドレスの実測に基づく原因断定とは区別する。

追加探索は48 kHz / 256フレーム、100 ms以上かつ最低1周のburn-in、4秒生成、10無作為ブロック、5秒休止、全164対のHolm補正で行った。Limiterの18対では有意悪化を検出せず、Round2に対するSine Offは8.24%、Onは7.98%短縮した。同じ探索で元draftに対する差はOff −1.48%、On −0.61%で、いずれも差未検出だった。追加探索の数値を最終の正式比較と混ぜず、この小さい配置変更を含む `6fbd20050d4f8b8963db00634c63677f87b47662` をround3候補に選んだ。

最終確認は、パラメーター換算を元draftへ戻したround4の `b38b50366e6b18d84c26bd053df2bfe69b8bd79b` に対して行った。Limiter本体のu32状態・総和単位の計算・指数換算と、共通状態のC順・FX末尾配置を維持する。保存換算を戻す前の追加探索と、戻した後の正式比較を分けて記録する。

[round4の最終確認commit](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/heads.json)、[Round2の全比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round2/formal/comparisons.csv)、[追加探索の計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/plan.json)、[追加探索の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/result/comparisons.json)、[配置追加時の選択記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/round3-selection.json)、[配置候補の独立レビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/layout/review.md.txt)。


## 再現資料

- [方法・ケース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/README.md.txt)、[初期候補の集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/summary.json)、[初回候補の状態サイズ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/component-sizes.json)、[u32採用後の状態サイズ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/limiter-u32/component-sizes.json)。
- [screen02の全性能値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/performance-screen02.json)、[screen03の全性能値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/performance-screen03.json)、[screen04の全性能値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/performance-screen04.json)。
- [通常・ストレス入力の誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/errors-screen04.json)、[120秒の誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/errors-limiter-soak.jsonl)、[f32候補を含む誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/errors-screen05.json)。
- [enabled分岐のassembly比較結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/enabled-assembly/result.json)、[比較用生成器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/dynamics/compare-enabled.py)。

## 統合時の追加探索

round2のu32状態に対して、SynthesizerStateの宣言をC順としFX状態を末尾へ置く案を比較した。先読み遅延と履歴を維持する。正弦波はround2比でOff−8.238%、On−7.976%だった。これは元draft比の短縮率とは区別する。最終確認は、この構成からパラメーター換算を元draftへ戻したround4版で行った。

![Limiterの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/limiter-cpu.png)

左は元draft比、右はround2比。全164比較を1つの族とするHolm補正、10対応ブロック。横軸の負値は短縮、灰色は差未検出を表す。

[共通の比較条件・有意な悪化全6件・最終確認の方針](Effects-Optimization-Shared-2026-11-07#追加探索)・[全比較と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/RESULTS.md.txt)。

<!-- GENERATED:artifacts:BEGIN -->
## 試聴用バイナリと操作盤

バージョンは`dev-b38b50366e6b18d84c26bd053df2bfe69b8bd79b`。

![Limiter GUI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/gui/limiter-gui-panel.png)

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[検証ログと各stageのcommit](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/results.json) · [ZIP・GUIのSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/artifacts.json)
<!-- GENERATED:artifacts:END -->
