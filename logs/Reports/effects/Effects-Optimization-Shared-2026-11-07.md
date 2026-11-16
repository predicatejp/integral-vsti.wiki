# 共通の設定配送・インライン化・時間換算の比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[8種類の最適化調査](Effects-Optimization-2026-11-07)

## 課題

追加エフェクトだけのオートメーションでも、Synthesizerは既存の音源パラメータの変化を調べる。エフェクトの設定はVoiceの発振器・エンベロープ・フィルタと独立しているため、必要なFX更新を済ませた後、音源設定が同じなら配送処理を終えられる。

この比較では、新しい永続状態や配送基盤を加えず、比較結果の再利用・終了位置・コピー範囲だけを変えた。音声の生成、パラメータ補間、同時刻のノートとの順序は元と同じにする。

## 比較した案

| 案 | 目的 | 初回探索からの判断 |
| --- | --- | --- |
| FX設定適用後の早期return | 34個の音源設定が不変のとき後続確認を省く | Compressor操作中に短縮があるが、Phaser固定では約1.4%の悪化も検出。初回候補には加えない |
| source/effectの比較結果を共用 | 同じ範囲の比較を重複させない | Compressor/Chorus/PhaserのFX操作で約2〜3%短縮。次の独立比較へ進める |
| `parameters::to_plain`へinline指定 | 呼出し側でindexを定数化する | 全体的な改善に結びつかず、Limiter操作やPhaser Offの悪化を検出。採用しない |
| DSPのsample/setterへinline指定 | コンポーネント呼出しを減らす | 複数のOff条件が悪化。属性追加だけで良くなるとは扱わない |
| 追加FXの時間換算をexp2へ | 同じ対数軸を短い指数計算で表す | Compressor操作時に約3%短縮。追加FXに限定した等価式を初回候補へ含める |

これらは探索の同一バッチ内における対応比較で、異なる案の改善率を加算しない。全音源の正式判定は個別の固定計画で行う。

最初の2つの早期return試作は、設定を適用する前に戻ってしまう経路を持っていた。音声照合で棄却し、性能値を採否に使用しない。該当記録には`INVALID.md`と差異の記録を付け、後の正しい候補のデータと分離した。

## 時間換算の精度

CompressorのAttack/Release、LimiterのReleaseについて、整数tickの往復と100万個の正規化値を調べた。402段階の整数tickはすべて往復が一致し、実時間の最大相対差は1.26×10⁻¹⁵だった。既存の音量・カットオフAHDSRの式と追加FXの式を区別する。

## 次段階の配送候補

- `verified-split`: source/effectの比較結果を共用する。
- `compact`: FXを先に更新し、sourceが同じなら必要な時だけ設定を保存して戻る。
- `compact-master`: Master専用判定の範囲を音源パラメータまでに限定する。FXはすでに更新済み。
- `compact-slice`: 不変と確認した範囲はコピーせず、FXだけ、またはMaster＋FXだけを保存する。

最後の案も追加のStateや分岐を持たない。通常の配送経路では全設定の保存を維持する。FXとMasterの同時変更、On/Off切替を音声専用の対照試験へ追加する。

### 第2段階の結果

4案・264比較を10対応ブロックで評価し、70条件で短縮、29条件で増加、165条件で差を検出しなかった。各案はFX操作の一部を速くしたが、通常のCutoff・位相変調の操作やOffのコード演奏で悪化が残った。全8種へ一律に適用しない。

![FX設定配送](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/shared/stage2/effect-comparison.png)

![Voice設定配送](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/shared/stage2/voice-comparison.png)

[全264比較の表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/shared/stage2/RESULTS.md.txt)。音声検証は328条件で通過した。FX不変時にも34値を比較する費用を避けるため、次の`guarded`案では追加比較をFX変更の分岐内へ移動した。

### 条件付きの追加比較

`guarded`案は既存のFX変更分岐の中だけで、音源34値の不変を確かめる。66比較・10ブロックではDelayのMix操作が0.75%、Time操作が0.35%短縮し、Delayに有意な悪化はなかった。Delayの製品差分は5行の追加だけで、追加Stateを持たない。

Reverbの位相変調操作は0.53%、PhaserのOffコード演奏は4.08%・位相変調操作は1.97%、Compressorの位相変調操作は3.12%増加した。他の種類では明確な利益がなかったため、正式候補に加えるのはDelayだけとした。82条件の音声比較はすべて一致した。

![条件付き配送・音源設定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/shared/guarded-study/voice-cpu.png)

![条件付き配送・FX設定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/shared/guarded-study/effect-cpu.png)

[全66比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/shared/guarded-study/RESULTS.md.txt)。この表の基準は初回候補であり、元draftとの最終比較は別途行う。

## 無効時の差と状態の配置

初回正式比較ではFX無効時にも時間増加を検出した。Chorus/Flangerの生成関数は同じ命令列でも、追加した8 bytesのFX状態が後方の共通状態を動かしていた。Phaserは状態のオフセットも同じだったため、状態サイズだけで全ての差を説明しない。

共通状態をFXより前に固定する`repr(C)`、64 bytes整列、両者の組合せを独立に比較する。変更は属性1行、または属性とFX宣言の末尾移動だけで、Box所有・音声処理・状態保存は同じ。222条件の開始〜計測区間は全てビット一致した。一部では整列されたロードへ生成コードが変わった。

対応検定は測定したバイナリ・環境での時間差を評価し、アドレス配置やキャッシュが原因であることまでは決定しない。配置案も再コンパイルでコード位置が変わるため、探索表の最速候補だけで採用せず、独立した全体比較で判断する。[配置・所有権・生成コードのレビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/layout/review.md.txt)。

### 配置案の探索結果

222条件・10対応ブロックでは、`hot-order`（宣言順をC順としFXを末尾へ）がReverb・Chorus・Compressor・Limiterの単音を約8〜11%短縮した。これは初回候補に対する差で、元draftからの改善率ではない。Delayには逆に約8〜9%の悪化があり、全コンポーネントへ一律に適用しない。64 bytes整列だけの案もChorus・Flanger・EQで悪化条件があった。

![State配置の探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/layout/layout-cpu.png)

[配置案の全222条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/layout/result/comparisons.csv)。統計的な差は候補バイナリ間の比較であり、特定のcache missやCPU命令が原因だと断定する資料ではない。

### 共通情報をVoice配列より前へ置く案

FXだけでなく共通情報をVoice配列の先頭へ集める案も、通常配置と64 bytes整列の2通りを148比較・10ブロックで測った。Phaserの単音が約14%、EQが約6%増加するなど、改善は一貫しなかった。追加の整列制約と合わせても優位な案ではなく採用しない。

![先頭配置の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/layout-front/front-layout-cpu.png)

## 記録

- [早期returnの正しい候補・全比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/shared/result-v3/comparisons.csv)
- [比較結果の共用・全比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/shared/result-v4/comparisons.csv)
- [換算inline・全比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/inline-plain/result/comparisons.csv)
- [DSP inline・全比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/core-inline/result/comparisons.csv)
- [時間換算・全比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/time-conversion/result/comparisons.csv)
- [全ソース・原データ・再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reproduction-final.tar.gz)

## 初回探索の全比較図

![早期returnの第1案](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/shared/result-v3-cpu.png)

![比較結果共用の案](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/shared/result-v4-cpu.png)

![値換算inline](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/inline-plain/result-cpu.png)

![DSPとinlineの独立比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/core-inline/result-cpu.png)

![FX時間換算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/time-conversion/result-cpu.png)

## 追加探索

### 課題と変更

round2ではコンポーネント単体の短縮が、音源全体の短縮へ一貫して結びつかなかった。ChorusやFlangerのOff、Phaserの位相変調操作などに有意な増加が残ったため、DSPの計算を増やさず、音源の後段ループを簡略化する案を比較した。

Delay・Reverb・Chorus・Flanger・Phaser・EQでは、`Clipper=None`の系列処理について、追加FXの有効／無効判定をサンプルループの外へ移す。有効時は既存の処理、無効時はDryの1サンプル遅延とMasterの時刻を保つ短いループとする。演算末尾の`+0.0`も保ち、符号付きゼロを含む既存の出力順序を維持する。追加Stateは持たない。

Limiterでは無効時も先読み遅延と履歴が必要なため、round2のu32状態に対して`repr(C)`とFX状態の末尾配置だけを比較した。これを図中では`limiter state order`と表す。

### 比較条件

同じ候補を、元draftとround2の2つの基準へそれぞれ比較した。対象は前段で有意に悪化した条件と、正弦波・コード・位相変調・無音・Master操作などの代表条件。164比較を10対応ブロックで無作為順に実行し、各jobは100ms以上かつ1回以上の全区間生成でburn-in、ブロック間は5秒空けた。seedは2026110724、CPUは2、生成区間は4秒。354条件の音声照合を通過し、実行後にもソースとバイナリのSHAを照合した。

| 比較の基準 | 短縮を検出 | 増加を検出 | 差を検出せず | 合計 |
| --- | ---: | ---: | ---: | ---: |
| 元draft | 19 | 2 | 61 | 82 |
| round2 | 11 | 4 | 67 | 82 |

判定は全164比較を1つの族とした対応のあるt検定とHolm補正による。図の左は元draft比、右はround2比で、横軸の負値が短縮を表す。エラーバーは対応差の個別95%信頼区間を基準の実測平均で割った値。緑は短縮、橙は増加、灰色の白抜きは補正後に差を検出しなかった条件である。左右の横軸範囲は図ごとに異なる。差未検出を同等性の証明とは扱わず、異なる基準からの変化率を加算しない。

### 有意に増加した全条件

以下の6件はいずれも48 kHz、10対応ブロック。実行時間と対応差の単位はns/stereo frame、差は候補−基準、括弧内は個別95%信頼区間。t値の自由度は9。

| 基準 | 条件 | 基準 → 候補 | 対応差 [95%CI] | 変化率 | t(9) | Holm p |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| 元draft | Delay / fx / `auto-mix` | 245.262 → 247.503 | +2.241 [+1.379, +3.104] | +0.914% | 5.880 | 0.03029 |
| round2 | Reverb / off / `phase-mod-bell` | 78.007 → 78.737 | +0.730 [+0.561, +0.899] | +0.935% | 9.762 | 0.0006252 |
| round2 | Reverb / on / `phase-mod-bell` | 84.713 → 85.746 | +1.033 [+0.775, +1.291] | +1.219% | 9.067 | 0.00114 |
| round2 | Reverb / on / `auto-phase-mod` | 163.271 → 165.292 | +2.022 [+1.688, +2.355] | +1.238% | 13.717 | 3.621e-05 |
| round2 | Chorus / off / `phase-mod-bell` | 77.781 → 78.400 | +0.619 [+0.528, +0.710] | +0.796% | 15.343 | 1.39e-05 |
| 元draft | EQ / off / `phase-mod-bell` | 78.079 → 78.643 | +0.564 [+0.424, +0.705] | +0.723% | 9.068 | 0.00114 |

元draft比のDelay Mix操作とEQ Offの増加を、別条件の短縮で相殺して受け入れない。round2比でもReverbの3条件とChorusの1条件が増加した事実を残し、元draftに対する最終確認と区別する。

### 追加探索後に選定した構成

| 種類 | 構成 | この追加探索からの判断 |
| --- | --- | --- |
| Delay | 元draftを維持 | Mix操作の元draft比+0.914%を解消できない |
| Reverb | block bypass候補 | 元draft比の短縮を確認。round2比の3件の増加も含めて最終確認へ |
| Chorus | block bypass候補 | On正弦波は元draft比−6.630%。round2比のOff位相変調+0.796%を残して最終確認へ |
| Flanger | 元draftを維持 | この探索で元draftに対する明確な短縮を検出せず、前段の悪化を正当化する利益がない |
| Phaser | block bypass候補 | 有効・無音条件は元draft比−2.787%。ほかの差未検出条件を同等とせず最終確認へ |
| EQ | 元draftを維持 | On正弦波は短縮するが、Off位相変調の元draft比+0.723%が残る |
| Compressor | round2のDSP構成を維持 | パラメーター換算は元draftへ戻し、下記round4のソースで最終確認する |
| Limiter | u32状態＋C順・FX末尾 | 正弦波はround2比でOff−8.238%、On−7.976%。元draft比と分けて最終確認へ |

この表は追加探索の直後に選んだDSP構成を示す。保存ABIの確認後にパラメーター換算を元draftへ戻し、最終確認には下記round4のソースを使用する。製品版の性能結論は最終比較の結果で判断する。

![Delayの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/delay-cpu.png)

![Reverbの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/reverb-cpu.png)

![Chorusの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/chorus-cpu.png)

![Flangerの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/flanger-cpu.png)

![Phaserの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/phaser-cpu.png)

![EQの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/eq-cpu.png)

![Limiterの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/limiter-cpu.png)

[全164比較・検定統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/RESULTS.md.txt)・[全統計JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/result/comparisons.json)・[測定計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/plan.json)・[音声照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/audio-audit.json)・[終了時の指紋照合](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/verification.json)・[追加探索直後の選定記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/round3-selection.json)。

## 保存ABIの照合に基づくパラメーター換算の選択

Phaser候補 `0daa1236edd4f19273df4d5163b11b521e67367a` の実プラグインをC++ ABI試験へ通すと、全40設定を新規インスタンスへ復元する`checkStateReload`で、再保存したbytesの一致検査に失敗した。復元後の正規化値を許容差10⁻¹²で比較する検査は通過している。失敗箇所は`tests/abi-smoke.cpp:1474`の`restored.bytes == saved.bytes`である。

Center=733.3 Hzの換算式を倍精度libmで単独照合した。元式は`100 * pow(40, normalized)`、候補は`100 * exp2(log2(40) * normalized)`で、読込みは両方とも`ln(Hz/100)/ln(40)`。実単位を保存して正規化値へ戻す際の丸めが、候補では次の保存値へ反映された。

| 換算式 | 初回保存のHz | 初回保存のf64 bits | 復元後に再保存したHz | 再保存のf64 bits |
| --- | ---: | --- | ---: | --- |
| 元のpow | 733.2999999999998 | `0x4086ea6666666665` | 733.2999999999998 | `0x4086ea6666666665` |
| exp2候補 | 733.3000000000001 | `0x4086ea6666666667` | 733.3000000000002 | `0x4086ea6666666668` |

候補の差は1 ULP、1.1368683772161603×10⁻¹³ Hzである。音声誤差の−80 dB基準と、保存・再保存のbyte一致は別の検査であり、式の数学的な等価性だけでは後者を保証しない。単独照合はPythonのlibmで行い、実プラグインのABI失敗記録と分けて保存した。

最終構成では追加の丸め補正や保存値の二重保持を作らず、**`parameters.rs`の換算最適化をすべて除き、各元draftの換算式へ戻す**。Compressor/Limiterの時間換算も同じ判断とする。DSP本体の指数計算やPadé式は測定候補に残し、パラメーター換算を戻したsourceから実行物を固定し直して最終比較を行った。最終的にはCompressorとLimiterのみを採用し、Padé式を含むReverb候補は有意な悪化のため採用しなかった。

[式と判断の記録](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/parameter-state-roundtrip/README.md.txt)・[値とbitの照合JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/parameter-state-roundtrip/diagnostic.json)・[式の照合スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/parameter-state-roundtrip/reproduce.py)。

## round4で測定したソース

保存換算の判断を反映し、以下のcommitをround4の測定用に固定した。追加探索の図と統計は、その時点の候補と基準の測定記録として保持する。公開するソースは測定後の採用判断に従う。

| 種類 | round4のcommit | 構成 |
| --- | --- | --- |
| Delay | `de8708e21f2f138f10826a200f1f60a028b159ad` | 元draftを維持 |
| Reverb | `b9fb5bb590c7f017781e0f83be8aafe9ce371877` | DSP最適化＋block bypass、パラメーター換算は元draft |
| Chorus | `a6247d3d58a432e742227c431704f7d0c4c2c1fa` | DSP最適化＋block bypass、パラメーター換算は元draft |
| Flanger | `a4aa3ead8f1e095fea73a246b6d4e909153adea6` | 元draftを維持 |
| Phaser | `b0f027a36ecff13028a90b53da1a0ac2beae4e8f` | DSP最適化＋block bypass、Centerを含むパラメーター換算は元draft |
| EQ | `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d` | 元draftを維持 |
| Compressor | `195411ef12caccae0d6f8dad9edf652c52ad1e40` | DSP最適化を維持、時間を含むパラメーター換算は元draft |
| Limiter | `b38b50366e6b18d84c26bd053df2bfe69b8bd79b` | u32状態＋C順・FX末尾、時間を含むパラメーター換算は元draft |

[round4で固定した全HEAD](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/heads.json)。

## Chorus・Phaserの最終採用判断

round4は全425比較を16対応ブロックで完了した。元draftに対してChorusの有効な正弦波が+4.1983%（Holm p=2.5744×10⁻⁵）、Phaserの無効なTriangleが+0.3304%（p=0.000370369）、無効な位相変調が+0.6091%（p=1.23613×10⁻⁵）増加した。単体の短縮や別条件の利益でこの増加を相殺せず、**Chorus・Phaserの最適化候補は不採用とする**。Flangerも前段の判断に従って元draftを維持する。

| 種類 | round4で測定したソース | 公開する元draftのソース |
| --- | --- | --- |
| Chorus | `a6247d3d58a432e742227c431704f7d0c4c2c1fa` | `4d41f278ac8f74e954b87c836ba86e47e8cc7ed5` |
| Phaser | `b0f027a36ecff13028a90b53da1a0ac2beae4e8f` | `840a80525bc63f3fd16a4462b43c2f11601d0a81` |
| Flanger | `a4aa3ead8f1e095fea73a246b6d4e909153adea6` | `a4aa3ead8f1e095fea73a246b6d4e909153adea6` |

[Chorusの全差と検定](Effects-Optimization-Chorus-2026-11-07#採用判断と公開するソース)・[Phaserの全差と検定](Effects-Optimization-Phaser-2026-11-07#採用判断と公開するソース)・[round4の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.json)。

## 最終公開の構成

採用する最適化はCompressorとLimiter。Reverbもround4で3条件の有意な増加が残り、最大は無効な正弦波の+10.4621%だった。Reverb・Chorus・Phaserの測定候補を不採用とし、Delay・Flanger・EQとともに元draftを維持する。以下は測定した候補ではなく、採否を反映して公開するソースを示す。

| 種類 | 判断 | 公開するcommit |
| --- | --- | --- |
| Delay | 元draftを維持 | `de8708e21f2f138f10826a200f1f60a028b159ad` |
| Reverb | 元draftを維持 | `9d68a552eb56928dc6533c0db68ff21ca866c54d` |
| Chorus | 元draftを維持 | `4d41f278ac8f74e954b87c836ba86e47e8cc7ed5` |
| Flanger | 元draftを維持 | `a4aa3ead8f1e095fea73a246b6d4e909153adea6` |
| Phaser | 元draftを維持 | `840a80525bc63f3fd16a4462b43c2f11601d0a81` |
| EQ | 元draftを維持 | `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d` |
| Compressor | 最適化を採用 | `195411ef12caccae0d6f8dad9edf652c52ad1e40` |
| Limiter | 最適化を採用 | `b38b50366e6b18d84c26bd053df2bfe69b8bd79b` |

[公開する全HEAD](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/published-heads.json)と[測定した全HEAD](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/heads.json)を個別に保存した。
