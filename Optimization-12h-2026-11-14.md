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
| [A10-chorus-inline：Chorus換算関数だけをinline化](Optimization-12h-A10-chorus-inline-2026-11-14) | Chorusの線形換算にslot位置の動的参照と関数呼出しが残る。 | 棄却 |
| [A2-eq-cache：変更していないEQ設定の実値を再利用する](Optimization-12h-A2-eq-cache-2026-11-14) | EQの1項目の変更で、他の周波数やQも指数換算し直している。 | 統合候補 |
| [A3-group-fold：パラメーター群の比較をSIMD化](Optimization-12h-A3-group-fold-2026-11-14) | 未変更のf64配列を要素ごとに分岐して比較している。 | 単独採用しない |
| [A4-inline：正規化換算のインライン展開](Optimization-12h-A4-inline-2026-11-14) | 定数のパラメーター番号でも換算関数への呼出しが残る。 | 棄却 |
| [A5-chunks：配列比較を32値で区切る](Optimization-12h-A5-chunks-2026-11-14) | 長いパラメーター群で前方の値だけが変わる場合にも全値を比較する。 | 候補として継続 |
| [A6-entry：入口の全値比較にもchunkを使う](Optimization-12h-A6-entry-2026-11-14) | setter入口の134値比較がscalarのまま残る。 | 候補として継続 |
| [A7-pitch：Pitchの単位往復を省く](Optimization-12h-A7-pitch-2026-11-14) | Pitchのcent換算後に再び1200で除算している。 | 棄却 |
| [A8-canonical：型が既知の設定換算を固定indexで行う](Optimization-12h-A8-canonical-2026-11-14) | slot番号により換算関数のindexが変わり、同じ型の選択が繰り返される。 | 有望 |
| [A9-typed：型が既知の実単位換算を展開](Optimization-12h-A9-typed-2026-11-14) | 種別が定数でもcontrol_kindの関数呼出しが残る。 | 全41で3短縮・38差未検出 |
| [B2-mask：設定変更マスクを共有](Optimization-12h-B2-mask-2026-11-14) | 同じ134値の変更位置をSynthとEffectsで繰り返し判定している。 | 9ケースで短縮、Cutoffが1.33 ns悪化 |
| [B2-multi：共有maskの複数設定同時変更](Optimization-12h-B2-multi-2026-11-14) | 単項目の変更に偏らず、複数群が同時に変わる場合を確認する。 | 複数変更4ケースで短縮、未変更setterは差未検出 |
| [B3-mask16：16値ずつ設定変更を集約](Optimization-12h-B3-mask16-2026-11-14) | 8値packでは上半分を使わずmovemaskと結合が繰り返される。 | 12ケースで短縮、29ケースは差未検出 |
| [B3-multi：16値maskの同時変更と無変更](Optimization-12h-B3-multi-2026-11-14) | 変更のないsetterでmask固定費が増えないか確認する。 | 複数変更4ケースで短縮 |
| [B4-prepared-route：Synthから準備済み生成経路を選ぶ](Optimization-12h-B4-prepared-route-2026-11-14) | Voiceの準備済み判定をSynth全体でまとめられるか調べる。 | 棄却 |
| [B4-slot-gate：未変更slotを先に判定](Optimization-12h-B4-slot-gate-2026-11-14) | 各slotの7群を判定してから全体が未変更と分かる。 | 採用しない |
| [B5-postmix：Voiceに影響しない更新の配送を省く](Optimization-12h-B5-postmix-2026-11-14) | 全体エフェクトのみの変更でもVoice各群の判定を続けている。 | 採用候補 |
| [B6-avx-proxy：AVX2によるパラメーター差分maskの比較](Optimization-12h-B6-avx-proxy-2026-11-14) | 134個のf64比較と位置maskへの圧縮が、連続パラメーター更新ごとに必要となる。 | 14条件×3案は全て短縮 |
| [C01-dispatch：パラメーター更新の統合比較](Optimization-12h-C01-dispatch-2026-11-14) | 重いオートメーション処理の共通オーバーヘッドを減らす。 | 13ケースで有意な短縮、28ケースは差未検出、有意な悪化は0ケース |
| [C02-envelope-effects：EnvelopeとEffectsの統合比較](Optimization-12h-C02-envelope-effects-2026-11-14) | Voiceの線形Envelopeと全体エフェクトの設定更新に繰り返し処理が残る。 | 30ケースで有意に短縮、11ケースは差未検出、有意な悪化は0ケース |
| [C03-Windows：Windows機械語で統合版を比較](Optimization-12h-C03-Windows-2026-11-14) | Linux以外の機械語でも変更による速度差を確認する。 | 30短縮、11差未検出、悪化0 |
| [C03-conversions：変更項目だけの換算を統合](Optimization-12h-C03-conversions-2026-11-14) | slot設定変更で同じ種類・Delay設定・型選択を繰り返し換算する。 | 37ケースで有意に短縮、4ケースは差未検出、有意な悪化は0ケース |
| [C04-core：定位・波形出力・プリワープ・maskの統合](Optimization-12h-C04-core-2026-11-14) | 重い連続操作を300 ns以下へ近づけ、軽い音色への影響も確認する。 | 33短縮、4悪化、4差未検出 |
| [C05-no-direct-output：発振器配列変更の副作用を切り分ける](Optimization-12h-C05-no-direct-output-2026-11-14) | C04で軽い音色と位相変調が悪化した。 | 全41で38短縮・3差未検出・悪化0 |
| [C06-unison-sse2：ユニゾン並列化を統合する](Optimization-12h-C06-unison-sse2-2026-11-14) | 残る高負荷の通常波形生成を短縮する。 | 全41で40短縮・1差未検出・悪化0 |
| [C07-output-buffer：発振器作業配列の共用を統合](Optimization-12h-C07-output-buffer-2026-11-14) | 発振器の出力コピーを通常波形・Modともに省く。 | 全41で39短縮・2差未検出・悪化0 |
| [C09-exact-prewarp：係数式を維持して換算処理を削減](Optimization-12h-C09-exact-prewarp-2026-11-14) | 近似プリワープの大振幅f32丸め差を避けながら速度を改善する。 | 全41で40短縮・1差未検出・悪化0 |
| [C10-exact-envelope：エンベロープも元の計算順を維持](Optimization-12h-C10-exact-envelope-2026-11-14) | 大振幅を含むf32出力の差を抑えつつ処理時間を短縮する。 | 全41で37短縮・4差未検出・悪化0 |
| [C11-Windows：Windows版で完全一致する統合候補を比較](Optimization-12h-C11-Windows-2026-11-14) | Windowsの機械コードでも300 nsの目標へ近づける。 | 36短縮・5差未検出・悪化0 |
| [C11-align32：関数の32 byte境界配置を比較](Optimization-12h-C11-align32-2026-11-14) | コード配置だけで発生する処理時間の変動と、配置指定の実益を確認する。 | 3短縮・1悪化・37差未検出 |
| [C11-postmix-dispatch：合成後の設定変更でVoice更新を省略](Optimization-12h-C11-postmix-dispatch-2026-11-14) | エフェクトだけの操作時に各Voiceを検査する費用を減らす。 | 全41で36短縮・4差未検出・1悪化 |
| [C14-filter-cache-niche：設定更新とキャッシュ縮小を統合](Optimization-12h-C14-filter-cache-niche-2026-11-14) | 軽い音色の悪化を解消し、残る300 ns超のオートメーションを短縮する。 | 全41ケースで有意に短縮し、音声fingerprintは全一致 |
| [D2-eq-sample：単サンプル生成時のEQ Off呼出しを省く](Optimization-12h-D2-eq-sample-2026-11-14) | EQ Offでも単サンプルごとにEQ関数を呼び出している。 | 採用保留 |
| [E00-baseline：基準実装の所要時間とA/A対照](Optimization-12h-E00-baseline-2026-11-14) | 現行41ケースの目標との差を明確にし、実装が同じ場合の測定変動を確認する。 | 全41ケースで有意差を検出せず、出力fingerprintも一致した |
| [E1-conversions：エフェクトの係数換算を項目別に省く](Optimization-12h-E1-conversions-2026-11-14) | Mixだけの変更でもDecayやDampingなどの係数を換算している。 | 棄却 |
| [E10-eq-stereo：EQの左右処理をまとめる](Optimization-12h-E10-eq-stereo-2026-11-14) | 左右の独立処理をまとめて命令数を減らせるか調べる。 | 3短縮、Sineが0.91 ns悪化 |
| [E12-reverb-conversion：Reverbの未変更設定換算を省く](Optimization-12h-E12-reverb-conversion-2026-11-14) | Mix変更だけでもDecayとDampingの実単位換算がある。 | 棄却 |
| [E12b-reverb-outline：Reverbの設定換算を別関数へ分ける](Optimization-12h-E12b-reverb-outline-2026-11-14) | Reverbの改善が他の設定経路を悪化させる。 | 棄却 |
| [E13-reverb-fill：Reverbの履歴充填数を共有](Optimization-12h-E13-reverb-fill-2026-11-14) | 8本の遅延線で充填待ち回数を個別に持っている。 | 棄却 |
| [E18-reverb-mix：Reverb Mixを直接更新する](Optimization-12h-E18-reverb-mix-2026-11-14) | Mix変更のために他のReverb値を換算・比較している。 | Reverbは約20 ns短縮 |
| [E1b-conversions：Clipperの換算条件を修正](Optimization-12h-E1b-conversions-2026-11-14) | 他の項目の変更にもClipper換算が実行される。 | 保留 |
| [E2-reverb-compressor：Reverbのループ分離とCompressor逆数](Optimization-12h-E2-reverb-compressor-2026-11-14) | FDN内の処理依存とCompressorの除算を減らす。 | 棄却 |
| [E20-chorus-cast：Chorusの整数変換を範囲に合わせる](Optimization-12h-E20-chorus-cast-2026-11-14) | 遅延位置のusize↔f64変換に大きい整数用の処理がある。 | C05基準の8ケースで3短縮・5差未検出、全fingerprint一致 |
| [E21-eq-output：EQの固定混合係数を省く](Optimization-12h-E21-eq-output-2026-11-14) | 帯域ごとの係数が常に1や0である演算が残る。 | 採用しない |
| [E25-delay-cast：Delayの遅延位置をu32で換算](Optimization-12h-E25-delay-cast-2026-11-14) | Delayの分数位置から整数添字を得る処理にusize用の広い飽和変換が残る。 | 小さい採用候補 |
| [E26-compressor-time-cache：Compressorの未変更時間換算を省く](Optimization-12h-E26-compressor-time-cache-2026-11-14) | Threshold等の変更でもAttack/Releaseの正規化値からの対数換算を繰り返す。 | 採用しない |
| [E27-eq-bypass：EQのOff判定を小さい入口へ分離](Optimization-12h-E27-eq-bypass-2026-11-14) | scalar生成ではEQがOffでも大きいprocess_sampleへの呼出しが残る。 | 小さい採用候補 |
| [E28-chorus-equality：Chorus設定の重複同値判定を省く](Optimization-12h-E28-chorus-equality-2026-11-14) | Effectsが変更を確認した後、Chorus入口でも6field全体を比較し、さらに更新対象ごとの比較を行う。 | 採用保留 |
| [E29-compressor-threshold：CompressorのThreshold単独更新を直接適用](Optimization-12h-E29-compressor-threshold-2026-11-14) | Thresholdのみを動かす場合もAttack/Release等の実値換算と全体設定構築を繰り返す。 | 採用候補 |
| [E32-reverb-cells：Reverbの読書き位置の参照を再利用](Optimization-12h-E32-reverb-cells-2026-11-14) | 各遅延線の同じbuffer添字をread/writeで繰り返し検査し、アドレスを計算する。 | 採用しない |
| [E4-outline：エフェクト設定関数の展開を抑える](Optimization-12h-E4-outline-2026-11-14) | 設定更新の機械語を小さくできる可能性がある。 | 棄却 |
| [E5-limiter-off：Limiter無効時のgain計算を省く](Optimization-12h-E5-limiter-off-2026-11-14) | Limiter Offでも出力に使わないgainを求めている。 | 採用を保留 |
| [E6-slots-borrow：slot定義配列のコピーを省く](Optimization-12h-E6-slots-borrow-2026-11-14) | setter内で720 byteの定数表をコピーしている。 | 単独採用しない |
| [E7-slot-dispatch：slot別設定更新を固定indexへ展開](Optimization-12h-E7-slot-dispatch-2026-11-14) | slot定義のコピーと不連続indexの再走査が繰り返される。 | 統合候補 |
| [E8-eq-amplitude：EQのgain倍率を保持](Optimization-12h-E8-eq-amplitude-2026-11-14) | 周波数だけの変更でもgainの指数換算を繰り返す。 | 7ケースで有意な改善を検出せず、24 byteの状態追加を採用しない |
| [E9-selective-conversion：未変更の種類とDelay換算を省く](Optimization-12h-E9-selective-conversion-2026-11-14) | 他のエフェクト設定の変更でslot種類とDelayも換算している。 | 統合候補 |
| [V1-envelope-slope：エンベロープの傾きを区間境界で計算する](Optimization-12h-V1-envelope-slope-2026-11-14) | 線形エンベロープでサンプルごとに除算と範囲制限を行う。 | この版は採用保留 |
| [V10-direct-banded：帯域波形だけ直接出力する](Optimization-12h-V10-direct-banded-2026-11-14) | 直接書込みの変更範囲をさらに絞って副作用を確認する。 | 棄却 |
| [V11-mono-pan：単発振器の定位配列コピーを省く](Optimization-12h-V11-mono-pan-2026-11-14) | Osc2/3へ112 byteの7組定位係数を組み立てて渡している。 | 13ケースで短縮、10ケースは差未検出 |
| [V12-bounds：範囲既知の波形参照を簡略化](Optimization-12h-V12-bounds-2026-11-14) | 波形表への参照で範囲検証が重複している。 | 棄却 |
| [V13-pm-capture：位相変調closureを値捕捉にする](Optimization-12h-V13-pm-capture-2026-11-14) | closure経由の参照・再読込みを減らせるか調べる。 | 棄却 |
| [V14-signed-envelope：Envelopeの残り回数を符号付きにする](Optimization-12h-V14-signed-envelope-2026-11-14) | usize残り回数からf64への変換を短縮する。 | 9短縮、2悪化 |
| [V15-unison-sse2：2ユニゾンの波形補間を並列化](Optimization-12h-V15-unison-sse2-2026-11-14) | 独立したユニゾンの波形読出しと補間を逐次処理している。 | 23ケース中18短縮、1悪化、4差未検出 |
| [V16-output-buffer：Voiceの作業配列を3発振器で共用](Optimization-12h-V16-output-buffer-2026-11-14) | 3発振器の各戻り値に一時配列とコピーが生じる。 | O1+M1を基準とした24ケースで23短縮・1差未検出 |
| [V17-filter-outline：フィルタ係数の再計算処理を分離](Optimization-12h-V17-filter-outline-2026-11-14) | フィルタ係数の構築処理がVoiceの生成関数へ展開され、命令列が大きい。 | 全41ケースで37悪化・4差未検出 |
| [V18-filter-stage-clear：2段目の同値書き戻しを省く](Optimization-12h-V18-filter-stage-clear-2026-11-14) | 2段フィルタで、履歴へ全bit有効のmaskを掛けて同じ値を書き戻している。 | 全41ケースは差未検出、音声fingerprintは一致 |
| [V19-filter-outline-reference：係数再計算の戻り値を参照にする](Optimization-12h-V19-filter-outline-reference-2026-11-14) | 分離した係数計算は、キャッシュ一致時も24 byteの係数をstackへ書き、呼出し合流後に読み直していた。 | C09からの全41ケースで1短縮・13悪化・27差未検出 |
| [V2-envelope-remaining：Envelopeの残りsample数を再利用](Optimization-12h-V2-envelope-remaining-2026-11-14) | 線形区間内でも同じ時間換算と除算が繰り返される。 | 統合候補 |
| [V20-filter-cache-niche：フィルタ係数キャッシュの空状態を圧縮](Optimization-12h-V20-filter-cache-niche-2026-11-14) | SVFのOptionキャッシュが追加の判別領域を持ち、各Filterに32 byteの余分な領域がある。 | 全41ケースで4短縮・37差未検出・悪化0 |
| [V3-prewarp：プリワープを有理式へ置き換える](Optimization-12h-V3-prewarp-2026-11-14) | フィルタ周波数の変化中にtanを繰り返す。 | 保留 |
| [V4-sine-cast：Sineの範囲既知キャスト](Optimization-12h-V4-sine-cast-2026-11-14) | 範囲が既知のfloat→int変換に飽和判定が残る。 | 棄却 |
| [V5-table-cache：波形表の位置と長さを保持](Optimization-12h-V5-table-cache-2026-11-14) | 選択した波形表の位置と長さを繰り返し参照する。 | 棄却 |
| [V6-prepared-entry：単sample入口で準備済み経路を選ぶ](Optimization-12h-V6-prepared-entry-2026-11-14) | 発振器準備済みでも単sample生成が一般経路を通る。 | 棄却 |
| [V7-prewarp-hybrid：小さい引数のプリワープを短縮](Optimization-12h-V7-prewarp-hybrid-2026-11-14) | 小さい引数でも長い有理式を評価している。 | 6短縮、Sineが0.69 ns悪化 |
| [V8-direct-output：発振器の出力配列への直接書込み](Optimization-12h-V8-direct-output-2026-11-14) | 波形ごとの生成結果からOscillatorSampleへの配列コピーがある。 | 17短縮、位相変調が2.24 ns悪化 |
| [V9-direct-periodic：通常周期波だけ出力先を共通化](Optimization-12h-V9-direct-periodic-2026-11-14) | 直接書込みの位相変調経路への影響を切り分ける。 | 棄却 |

[音声誤差の追加検証](Optimization-12h-Audio-2026-11-14)／[大振幅の丸め誤差](Optimization-12h-Extreme-audio-2026-11-14)／[命令数の内訳](Optimization-12h-Profile-2026-11-14)／[測定品質と中断試行](Optimization-12h-Measurement-quality-2026-11-14)

## 基準測定からの優先課題

最も重いのはReverb Mixの連続操作（458.244 ns）。Chorus Depth・Compressor Threshold・Phaser Center・EQ周波数の連続操作も300 nsを超える。変わらないパラメーターの換算、設定差分の走査、毎sampleの係数更新を先に調べる。

Voice側では、複数ノート・ユニゾン・エンベロープ・フィルタの処理を分解して確認する。誤差が増幅しやすい強い位相変調、高いQ、急速な設定変更を音声比較へ加える。
