# 現行41ケースのDSP最適化（2026-11-14）

調査期間：2026-11-13 23:58:47〜2026-11-14 11:58:47 JST。調査は進行中。
固定比較元はmainの`d937f28ad00e755a1aefd7c0c01dd967464a630a`。

## 目標と判断方法

標準性能回帰スイートの全41ケースで300 ns/stereo sample以下を目指す。計測区間の平均時間を対象とし、より小さい値を追求する。測定機はIntel Core i9-14900K、基準条件は48 kHz・256 samples/block。追加条件と最終確認は別の測定として記録する。

生成音声の差は同時刻・同チャンネルの値をそのまま比較する。ゲインや時刻は合わせ直さない。振幅1を0 dBFSとし、最大絶対差とRMS差の両方を1×10⁻⁴以下（−80 dBFS以下）で確認する。float64とfloat32へ変換した出力を評価し、相対RMS誤差は参考値として併記する。乱数を使う確認では初期seedのみを共通化し、実際の生成アルゴリズムを保つ。

各候補は固定した共通の標準演奏ハーネスで比較する。最低10ブロック、ケースごとに10 ms以上かつ演奏1周のburn-in、ブロック間5秒の休止を置く。ブロック内のケース×変更前後を無作為に並べ、実行順序・seed・全測定を保存する。両側の対応t検定と選択ケース全体のHolm補正を使い、効果量と信頼区間も検討する。休止だけで独立性を保証したとは扱わず、有意な悪化を他のケースの改善で相殺しない。

ソース差分・測定条件・結果・採否は各実験ページへ記録する。個別候補の改善率を合算せず、統合版は固定比較元との比較で判断する。

## 実験一覧

| 実験 | 改善すべき課題 | 評価 |
| --- | --- | --- |
| [A1-effects-shortcut：エフェクトだけの変更でVoice判定を省く](Optimization-12h-A1-effects-shortcut-2026-11-14) | エフェクト設定だけの変更でもVoice関連グループを走査する。 | 不採用 |
| [A2-eq-cache：変更していないEQ設定の実値を再利用する](Optimization-12h-A2-eq-cache-2026-11-14) | EQの1項目の変更で、他の周波数やQも指数換算し直している。 | 統合候補 |
| [A3-group-fold：パラメーター群の比較をSIMD化](Optimization-12h-A3-group-fold-2026-11-14) | 未変更のf64配列を要素ごとに分岐して比較している。 | 単独採用しない |
| [A4-inline：正規化換算のインライン展開](Optimization-12h-A4-inline-2026-11-14) | 定数のパラメーター番号でも換算関数への呼出しが残る。 | 棄却 |
| [A5-chunks：配列比較を32値で区切る](Optimization-12h-A5-chunks-2026-11-14) | 長いパラメーター群で前方の値だけが変わる場合にも全値を比較する。 | 候補として継続 |
| [A6-entry：入口の全値比較にもchunkを使う](Optimization-12h-A6-entry-2026-11-14) | setter入口の134値比較がscalarのまま残る。 | 候補として継続 |
| [A7-pitch：Pitchの単位往復を省く](Optimization-12h-A7-pitch-2026-11-14) | Pitchのcent換算後に再び1200で除算している。 | 棄却 |
| [A8-canonical：型が既知の設定換算を固定indexで行う](Optimization-12h-A8-canonical-2026-11-14) | slot番号により換算関数のindexが変わり、同じ型の選択が繰り返される。 | 有望 |
| [C02-envelope-effects：EnvelopeとEffectsの統合](Optimization-12h-C02-envelope-effects-2026-11-14) | Envelopeとslot更新の重複処理 | 全41ケース中30短縮、0悪化 |
| [C01-dispatch：パラメーター更新の統合比較](Optimization-12h-C01-dispatch-2026-11-14) | 重いオートメーション処理の共通オーバーヘッドを減らす。 | 13ケースで有意な短縮、28ケースは差未検出、有意な悪化は0ケース |
| [E1-conversions：エフェクトの係数換算を項目別に省く](Optimization-12h-E1-conversions-2026-11-14) | Mixだけの変更でもDecayやDampingなどの係数を換算している。 | 棄却 |
| [E1b-conversions：Clipperの換算条件を修正](Optimization-12h-E1b-conversions-2026-11-14) | 他の項目の変更にもClipper換算が実行される。 | 保留 |
| [E2-reverb-compressor：Reverbのループ分離とCompressor逆数](Optimization-12h-E2-reverb-compressor-2026-11-14) | FDN内の処理依存とCompressorの除算を減らす。 | 棄却 |
| [E4-outline：エフェクト設定関数の展開を抑える](Optimization-12h-E4-outline-2026-11-14) | 設定更新の機械語を小さくできる可能性がある。 | 棄却 |
| [E5-limiter-off：Limiter無効時のgain計算を省く](Optimization-12h-E5-limiter-off-2026-11-14) | Limiter Offでも出力に使わないgainを求めている。 | 採用を保留 |
| [E6-slots-borrow：slot定義配列のコピーを省く](Optimization-12h-E6-slots-borrow-2026-11-14) | setter内で720 byteの定数表をコピーしている。 | 単独採用しない |
| [E7-slot-dispatch：slot別設定更新を固定indexへ展開](Optimization-12h-E7-slot-dispatch-2026-11-14) | slot定義のコピーと不連続indexの再走査が繰り返される。 | 統合候補 |
| [E9-selective-conversion：未変更の種類とDelay換算を省く](Optimization-12h-E9-selective-conversion-2026-11-14) | 他のエフェクト設定の変更でslot種類とDelayも換算している。 | 統合候補 |
| [V1-envelope-slope：エンベロープの傾きを区間境界で計算する](Optimization-12h-V1-envelope-slope-2026-11-14) | 線形エンベロープでサンプルごとに除算と範囲制限を行う。 | この版は採用保留 |
| [V2-envelope-remaining：Envelopeの残りsample数を再利用](Optimization-12h-V2-envelope-remaining-2026-11-14) | 線形区間内でも同じ時間換算と除算が繰り返される。 | 統合候補 |
| [V3-prewarp：プリワープを有理式へ置き換える](Optimization-12h-V3-prewarp-2026-11-14) | フィルタ周波数の変化中にtanを繰り返す。 | 保留 |
| [V4-sine-cast：Sineの範囲既知キャスト](Optimization-12h-V4-sine-cast-2026-11-14) | 範囲が既知のfloat→int変換に飽和判定が残る。 | 棄却 |
| [V5-table-cache：波形表の位置と長さを保持](Optimization-12h-V5-table-cache-2026-11-14) | 選択した波形表の位置と長さを繰り返し参照する。 | 棄却 |
| [V6-prepared-entry：単sample入口で準備済み経路を選ぶ](Optimization-12h-V6-prepared-entry-2026-11-14) | 発振器準備済みでも単sample生成が一般経路を通る。 | 棄却 |
| [E00-baseline：基準実装の所要時間とA/A対照](Optimization-12h-E00-baseline-2026-11-14) | 現行41ケースの目標との差を明確にし、実装が同じ場合の測定変動を確認する。 | 全41ケースで有意差を検出せず、出力fingerprintも一致した |

[音声誤差の追加検証](Optimization-12h-Audio-2026-11-14)では、標準設定と高Q・強いMod・急速操作・全slotの比較結果を示す。

## 基準測定からの優先課題

最も重いのはReverb Mixの連続操作（458.244 ns）。Chorus Depth・Compressor Threshold・Phaser Center・EQ周波数の連続操作も300 nsを超える。変わらないパラメーターの換算、設定差分の走査、毎sampleの係数更新を先に調べる。

Voice側では、複数ノート・ユニゾン・エンベロープ・フィルタの処理を分解して確認する。誤差が増幅しやすい強い位相変調、高いQ、急速な設定変更を音声比較へ加える。
