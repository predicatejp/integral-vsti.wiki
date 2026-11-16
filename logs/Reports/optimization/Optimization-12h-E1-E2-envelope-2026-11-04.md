# Envelope：毎サンプルのAHDSR再計算の省略

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と候補

比較元は `27ecc45`。AHDSRは各Voiceの音量・カットオフ用に独立して進み、元の実装は入力が一定でも各サンプルで時間換算と3回の除算を行う。

- E1（逆数キャッシュ）：パラメーター更新時に段時間の逆数を保持し、毎サンプルの除算を乗算にする。
- E2（線形加算）：段境界・入力変更・ノート境界で元の数式により値を求め、同じ線形区間では値とサンプルカウンターだけを更新する。追加状態は増分と境界までのサンプル数の16バイト。

## 測定条件

標準19ケース、48 kHz、ホストバッファ256サンプル、各測定4秒分の音声生成。各ケースは最低10 msかつシナリオ1巡のburn-in後、2秒分の準備を含んだ状態から計測。10ブロック、ブロック間5秒、同一ブロック内の変更前後・ケース順を無作為化。CPU 0固定、計測は排他ロックで直列化。差を対応のある両側t検定にかけ、19ケースをHolm補正する。平均差の95%区間はケース単位で示し、同等性の判定には使わない。

CPU: `Intel(R) Core(TM) i9-14900K`。乱数seedはE1=`61041`、E2=`61042`。コンパイラー・実行順・各ブロックの全値・t値・p値・信頼区間はJSONに保存した。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-performance.png|alt=Envelope performance]]

| ケース | E1 時間差 | E1 Holm判定 | E2 時間差 | E2 Holm判定 |
|---|---:|---|---:|---|
| sine-mono | -6.58% | 有意短縮 | -18.49% | 有意短縮 |
| saw-bass | -5.75% | 有意短縮 | -11.31% | 有意短縮 |
| triangle-pluck | +0.69% | 差未検出 | -4.20% | 有意短縮 |
| square-lead | -3.70% | 有意短縮 | -8.14% | 有意短縮 |
| saw-chords | -0.77% | 差未検出 | -5.82% | 有意短縮 |
| slow-pad | +0.37% | 差未検出 | -5.87% | 有意短縮 |
| three-osc-keys | +0.98% | 有意悪化 | -5.69% | 有意短縮 |
| phase-mod-bell | -0.61% | 差未検出 | -4.92% | 有意短縮 |
| soft-bass | +0.40% | 差未検出 | -0.63% | 有意短縮 |
| hard-lead | +0.62% | 差未検出 | -1.34% | 有意短縮 |
| idle-pad | -1.66% | 差未検出 | -9.28% | 有意短縮 |
| auto-cutoff | -0.23% | 差未検出 | -3.98% | 有意短縮 |
| auto-resonance | -1.06% | 有意短縮 | -4.61% | 有意短縮 |
| auto-drive | +1.22% | 有意悪化 | +2.55% | 有意悪化 |
| auto-mix | +1.04% | 有意悪化 | +1.26% | 差未検出 |
| auto-pan | +0.24% | 差未検出 | -4.15% | 有意短縮 |
| auto-volume | -0.63% | 差未検出 | -3.82% | 有意短縮 |
| auto-width | -0.83% | 差未検出 | -3.49% | 有意短縮 |
| auto-phase-mod | +0.24% | 差未検出 | -3.95% | 有意短縮 |

## 精度と判断

E1は12秒×4シナリオ×44.1/48/96 kHzのEnvelope比較で最大絶対差4.14×10⁻¹⁵。単純な音色は3.7〜6.6%短縮する一方、three-osc-keys・auto-drive・auto-mixで約1%の有意悪化が出た。また極小時間の逆数が無限大になる場合と負のゼロに追加処理が必要となる。採用候補から除外した。

E2は同じEnvelope比較で最大絶対差1.67×10⁻¹³。標準19ケース×3レートの6秒比較では最大絶対差3.25×10⁻¹⁰（auto-drive）で、57条件すべて0.001未満だった。全99単体テストに成功した。

E2はsine-monoで18.49%、saw-bassで11.31%短縮し、17ケースで有意短縮した。一方auto-driveが2.55%有意悪化したため、この版をそのまま確定せず、後続候補と組み合わせた最終実装でも再判定する。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-audio/absolute-error.png|alt=E2 maximum error]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-audio/worst-error.png|alt=E2 worst waveform difference]]

## 生データと再現資料

- [reciprocal-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/reciprocal-paired.json)、[recurrence-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-paired.json)：条件、全10ブロック、各ケースの前後・差の平均/標準偏差/中央値/範囲、t値、自由度、両側p値、Holm補正p値、95%区間、差の正規性・自己相関の診断。
- [reciprocal-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/reciprocal-error.csv)、[recurrence-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-error.csv)：Envelope単体の全精度条件。
- [recurrence-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-audio/audio.json)：全57条件の最大誤差・RMS誤差。
- [envelope-reproduction.tar.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-reproduction.tar.gz)：比較用コード、候補差分、図生成コード。測定はリポジトリの `scripts/bench-standard.py` を使用。

## Filter：プリワープの有理式化（F1）

課題は、カットオフAHDSRや連続操作により係数が変わるときの `tan(π f / fs)` である。受理レートが44.1 kHz以上、内部周波数が20〜20,000 Hzなので、引数を0〜約1.4248へ限定できる。

[NIST DLMF 4.25.1](https://dlmf.nist.gov/4.25.E1) のtan連分数を分母15までで打ち切り、有理多項式へ展開した。入力を `x`、`z=x²` とすると次式を使う。

```text
g = x × (2027025 − 270270z + 6930z² − 36z³)
      / (2027025 − 945945z + 51975z² − 630z³ + z⁴)
```

全引数域100,001点でtanとの差は最大2.46×10⁻¹⁰。4レート（44.1/48/96/192 kHz）×全6応答×Q=0.5/1/5/10×4変化パターン（20kHz固定、20→20kHz対数スイープ、80/18kHzを32サンプル周期で切替、毎サンプルの大幅変更）のFilter単体384条件では、最大絶対出力差8.57×10⁻⁹だった。

E2とF1を併用した全音源比較は、標準57条件で最大1.94×10⁻¹⁰、ストレス12条件で最大2.78×10⁻⁶。全条件で0.001未満を満たした。最終の101単体テストに成功した。

E2+F1を比較元から測った標準10ブロックではsine-monoが17.32%、slow-padが8.27%、auto-cutoffが6.63%、auto-resonanceが6.31%短縮した。soft-bassには0.44%の有意悪化が残った。この数値はE2とF1の併用効果であり、F1単独の短縮率ではない。全値は [recurrence-rational-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-rational-paired.json) に記録した。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-rational-stress/absolute-error.png|alt=F1 stress error]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-rational-stress/worst-error.png|alt=F1 stress worst error]]

## Filter：float32化（F2、棄却）

係数と積分器をfloat32で処理し、入口・出口でfloat64へ換算する候補を試した。384条件のFilter単体走査では最大差4.29×10⁻⁴だったが、全音源の高負荷ストレスでは全12条件で0.001を超えた。最大差は0.1217（44.1 kHz、Noiseを含む設定、Q=10、最大32 Voice、Master/Osc1 +12 dB）だった。出力の絶対誤差基準を満たさないため棄却した。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-component-error.png|alt=Filter component error]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/f32-stress/absolute-error.png|alt=F2 full-synth error]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/f32-stress/worst-error.png|alt=F2 worst error]]

生データは [rational-filter-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/rational-filter-error.csv)、[f32-filter-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/f32-filter-error.csv)、[recurrence-rational-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-rational-audio/audio.json)、[recurrence-rational-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-rational-stress/audio.json)、[f32-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/f32-stress/audio.json)。候補パッチと単体比較コードを [envelope-reproduction.tar.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-reproduction.tar.gz) へ同梱した。

## 詳細統計

[全ケースの前後平均・標準偏差・差・95%区間・t値・p値](Optimization-12h-Envelope-filter-statistics-2026-11-04)を掲載した。実行時間はステレオ1サンプルあたりのns。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-candidates.png|alt=Filter candidates]]

## Filter：左右のSSE2処理（F3）

左右のSVFは同じ係数を使い、履歴だけが独立している。float64の2 laneに左右を詰めて演算する。無効値はチャンネルごとに検出し、その履歴とlow/band/highを0にする。Filterが段数と出力を選び、Svfの内部メソッドが左右の状態を更新する構成とした。

Filter単体384条件で比較元とビット単位に一致した。全10件のFilter単体テストに成功した。E2併用の全音源ストレス12条件でも最大絶対差1.03×10⁻⁷だった。単体probeのアセンブリは、scalarの乗算18命令からpackedの乗算8命令＋scalar2命令へ変わる。

E2+F3の最初の標準10ブロック測定は18ケースで有意短縮し、有意悪化はなかった。saw-bass 13.91%、square-lead 13.23%、saw-chords 12.89%、auto-cutoff 11.69%、auto-resonance 9.92%、soft-bass 3.58%、hard-lead 6.89%、auto-drive 5.20%短縮した。auto-mixの2.40%短縮は有意差未検出だった。

生データは [recurrence-sse2-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-sse2-paired.json)、[sse2-filter-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/sse2-filter-error.csv)、[recurrence-sse2-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/recurrence-sse2-stress/audio.json)。

## Cutoff AHDSR：指数換算の区間内乗算（E3）

E2でEnvelopeの増分が一定になる区間では、cent→周波数倍率の指数換算も等比数列として進められる。現在の倍率と、cent増分に対応する倍率を乗じて次サンプルを予測する。次の実際のcentをキーに照合し、一致しなければ元の指数計算に戻す。追加状態はVoiceごとのcent増分/倍率の16バイト、Envelopeには線形増分を読むgetterを置く。Amount=0の予測を省き、Note Onでは既存キャッシュの倍率を再計算してノートを跨ぐ丸め誤差の累積を区切る。

標準57音声条件は最大差3.25×10⁻¹⁰、ストレス12条件は1.07×10⁻⁷だった。10秒ずつのAttack/Hold/Decay/Releaseを44秒生成する長時間検証は、8 Voice、7 Unison、Q=10、Master/Osc1 +12 dBで20 Hz/20 kHzのクランプ境界を跨ぐ3設定×44.1/96 kHzを比較し、最大差1.60×10⁻⁵だった。さらにBP2・Gain48 dBのSoft/Hardクリップを組み合わせた4条件でも最大差2.89×10⁻⁵で、すべて0.001未満だった。改訂版の全100単体テストに成功した。

初版の標準性能測定はE2を含む候補全体で、saw-bassが12.89%、slow-padが6.28%短縮した。一方idle-padが2.25%、auto-mixが1.01%有意悪化した。無音を含む全32枠で追加処理を通る一方、指数計算を省けるのはカットオフが動く発音枠である。使用枠を絞る候補との併用時の追加効果を判断するため、独立候補として保持する。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-candidate.png|alt=Cutoff recurrence performance]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-recurrence-long/absolute-error.png|alt=Long AHDSR error]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-recurrence-long-clip/absolute-error.png|alt=Long AHDSR with clipping error]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-recurrence-long-clip/worst-error.png|alt=Worst long AHDSR error with clipping]]

生データは [cutoff-recurrence-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-recurrence-paired.json)、[cutoff-final-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-final-audio/audio.json)、[cutoff-recurrence-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-recurrence-stress/audio.json)、[cutoff-recurrence-long/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-recurrence-long/audio.json)、[cutoff-recurrence-long-clip/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-recurrence-long-clip/audio.json)。長時間比較の入力定義は再現archive内の `long-main.rs` と `long-clip-main.rs`。

## Filter：履歴消去の段数キャッシュ（F5）

None時の全履歴消去と1段時の未使用2段消去を毎サンプル繰り返さず、段数が変わるときだけ行う候補を試した。FilterStateへ直前段数8バイトを追加する。101単体テストに成功し、E2+F1併用のストレス12条件は最大差2.78×10⁻⁶だった。

標準10ブロックで有意悪化はなかったが、E2+F1の測定に比べ大幅な上積みは現れなかった。候補全体の短縮率はsine-mono 15.73%、saw-bass 7.38%、slow-pad 8.53%、auto-cutoff 6.33%。状態と分岐の追加に対して採用を優先する改善幅ではなく、保留とする。生データは [filter-stage-cache-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-stage-cache-paired.json)、[filter-stage-cache-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-stage-cache-stress/audio.json)。


## E2の境界値：極小Decayの丸め落ち

100 msのAttackと50 msのHoldに1e-14 msのDecayを加えると、倍精度の終了時刻は150 msへ丸められる。一方、元の式は150 msちょうどではピーク、その次のサンプルではSustainへ下がる。初版E2は境界を既にSustain区間と分類し、値1を保持する問題があった。

Sustainの定常値へ到達していない境界では、次の1サンプルだけ元の式で再計算するよう修正した。4レート×2極小Decay（最小の正のfloat64と1e-14 ms）の8条件で、初版の最大差0.6に対し、修正版は最大1.06×10⁻¹³だった。通常のSustain区間に追加の毎サンプル処理は入らない。回帰テストを追加し、102単体テストに成功した。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/tiny-decay-boundary.png|alt=Tiny positive decay boundary]]

生データは [tiny-decay-summary.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/tiny-decay-summary.json) と [tiny-decay.csv.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/tiny-decay.csv.gz)。修正差分と再現プログラムはarchive内の `E2-boundary-fix.patch`、`tiny-decay.py`。修正コミットは12876f2。

## F1の次数削減：分母13までの連分数

F1の乗算・加算をさらに1回ずつ減らす候補として、分母13までで打ち切った次式も精度確認した。

```text
g = x × (135135 − 17325z + 378z² − z³)
      / (135135 − 62370z + 3150z² − 28z³), z=x²
```

全音源ストレス12条件では最大差3.43×10⁻⁴で0.001未満に収まった。分母15までのF1より誤差余裕は小さくなるため、現段階の採用優先度は低い。生データは [rational7-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/rational7-stress/audio.json)。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/rational7-stress/absolute-error.png|alt=Lower-order prewarp error]]

## F3の責務分離と中間値の再読込み

Svf自身のメソッドが状態を更新して3出力を返し、Filterが出力を選ぶ構成へ整理した後、初版SSE2との直接比較を行った。10ブロック測定ではFilterを使うケースの処理時間が概ね2.24〜7.09%増えた。これは比較元全体に対する悪化率ではなく、初版F3に対する追加差である。

アセンブリでは、1段目の選択出力を中間領域へ格納し、2段目で読み直す処理が増えていた。Svfの責務を保ちながらFilter側の出力選択を定数化し、不要な出力の格納と中間値の再読込みを消せるか、追加候補を測定する。

生データは [sse2-refined-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/sse2-refined-paired.json)。最終採否は責務分離を保った実装と他の改善を統合した測定で判断する。


## Envelopeの設定反映を変更時へ移す（E4）

E2で段内の数値計算を加算にした後も、各サンプルで5パラメーター・サンプルレート・ピークの組を比較していた。Envelopeの入力設定を `set_input` へ分離し、Voiceの既存setter・Note On・レート変更時に反映する。値の再計算は次のサンプル生成まで遅らせ、同じ位置のNote Onでは直前の音量を引き継ぐ。EnvelopeStateへ状態を追加せず、VoiceStateへ反映済みレート8バイトを追加する。処理本体の純増は33行。

比較元をE2＋境界修正12876f2に固定した直接比較では、14ケースで0.79〜5.47%有意短縮した。three-osc-keys 4.03%、auto-cutoff 5.00%、auto-resonance 4.24%、auto-drive 4.38%、auto-mix 4.76%、auto-pan 4.62%、auto-volume 5.01%、auto-width 5.47%だった。idle-padは2.28%有意悪化し、4ケースは差未検出だった。無音Voiceを休止する別候補と統合した場合の追加効果を再測定する。

標準57条件で最大差3.25×10⁻¹⁰、ストレス12条件で1.03×10⁻⁷。101単体テスト・clippyに成功した。候補コミットは9c59eb4。生データは [envelope-config-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-config-paired.json)、[envelope-config-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-config-audio/audio.json)、[envelope-config-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-config-stress/audio.json)。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-config-performance.png|alt=Envelope configuration performance]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-config-stress/absolute-error.png|alt=Envelope configuration precision]]


## F3：出力選択を定数化する

Filter側に出力番号を定数引数とする内部メソッドを置き、Svfが返した3出力から選ぶ位置をコンパイル時に決定する。Svfの責務を保ったまま、使用しない出力の格納と1段目から2段目への中間値の再読込みを除く。追加は15行、削除1行。Voice生成関数の機械語は12,322→12,912バイトとなり、出力ごとの処理を展開することでデータの往復を減らす。

責務分離SSE2版からの直接10ブロック比較では14ケースで1.52〜5.79%有意短縮、有意悪化はなかった。saw-bass 4.93%、square-lead 5.42%、saw-chords 5.68%、slow-pad 4.56%、soft-bass 3.62%、hard-lead 5.79%、auto-resonance 5.62%、auto-drive 4.12%、auto-pan 5.06%、auto-volume 4.59%、auto-width 5.48%短縮。5ケースは差未検出だった。

Filter単体384条件は比較元とビット単位に一致し、最終差分で102単体テスト・clippy・fmtに成功した。候補コミットはf6c2db4。生データは [sse2-constant-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/sse2-constant-paired.json) と [sse2-constant-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/sse2-constant-error.csv)。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/sse2-constant-performance.png|alt=Constant response selection]]


## F6：検証済み係数の取り出しを先行（保留）

係数キャッシュの入力と一致した場合は設定検証を省き、音声の有限値だけを毎サンプル検証する案を試した。係数のOptionを先に取り出し、キャッシュ失効時だけHz・Q・レートの検証と係数計算を行う。Filter単体384条件で比較元と数値として全サンプル一致し、ストレス12条件の最大差は1.03×10⁻⁷だった。

責務分離SSE2版との直接10ブロックでは、5ケースの0.40〜1.93%有意短縮に対し、auto-resonanceが1.15%、idle-padが11.11%有意悪化した。全設定が連続変化する場合と無音で不利となるため、この構成は採用候補から外す。後続のステレオSVFで、全履歴0の省略判定と検証の配置を簡潔にまとめる別案を検討する。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-validation-performance.png|alt=Cached validation performance]]

生データは [filter-validation-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-validation-paired.json)、[filter-validation-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-validation-error.csv)、[filter-validation-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-validation-stress/audio.json)。

## F7：Qの逆数キャッシュ（棄却）

Cutoffだけが変わる際の1/Qの除算を省くため、計算済み係数にQの逆数8バイトを追加し、同じQなら再利用する案を試した。Filter単体384条件で比較元と数値として全サンプル一致し、ストレス12条件の最大差は1.03×10⁻⁷だった。

責務分離SSE2版との直接10ブロックでは有意短縮はなく、auto-mixのみ0.38%有意悪化した。状態・分岐を増やす効果が認められないため棄却する。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-q-cache-performance.png|alt=Cached reciprocal Q performance]]

生データは [filter-q-cache-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-q-cache-paired.json)、[filter-q-cache-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-q-cache-error.csv)、[filter-q-cache-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-q-cache-stress/audio.json)。


## F8：有理式からSVF係数へ直接換算

[CytomicのSVF導出](https://www.cytomic.com/files/dsp/SvfLinearTrapOptimised2.pdf)で使われるa1/a2/a3表現を用い、bandとlowを並行して計算する。F1の有理式をg=N/D、k=1/Qとし、Z=D²+N²+kNDから `a1=D²/Z, a2=ND/Z, a3=N²/Z` を求めることで、g=N/Dの除算を省く。状態s1/s2に対し `v=input−s2, band=a1×s1+a2×v, low=s2+a2×s1+a3×v, high=input−k×band−low` とする。

Qだけを変更した場合の再計算を抑えるためN/Dの2値を保持し、1段の状態は72→96バイトとなる。Filter単体384条件の最大差8.57×10⁻⁹、標準57条件1.40×10⁻¹⁰、ストレス12条件2.78×10⁻⁶だった。

初版の直接10ブロックでは、F3 const版に対し15ケースで3.26〜9.60%有意短縮し、有意悪化はなかった。saw-bass 6.90%、square-lead 7.21%、saw-chords 6.73%、slow-pad 9.60%、auto-cutoff 6.08%、auto-resonance 6.79%、auto-drive 4.99%短縮した。

ただし初版ではhighを最後に再構成するため、highが非有限値でも積分器が有限値のままになる場合があった。HP1・20Hz・Q=0.5、band履歴−8e307・入力float64最大値の例で、比較元は0へリセットするのに対し初版はinfを返した。このままの採用は棄却し、highも有限値マスクへ加えた安全版を別途測定する。標準ケースで得た上の速度値は、追加ガードのない初版の参考値である。

| 条件 | 比較元の出力 | F8初版の出力 |
|---|---:|---:|
| 左：band履歴−8e307、入力MAX | 0 | inf |
| 右：履歴0、入力1 | 0.9973871361 | 0.9973871361 |

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-direct-performance.png|alt=Initial rational coefficient performance]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-direct-stress/absolute-error.png|alt=Rational coefficient stress precision]]

生データは [filter-rational-direct-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-direct-paired.json)、[filter-rational-direct-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-direct-error.csv)、`filter-rational-direct-{audio,stress}/audio.json`、`filter-rational-direct-extreme.txt`。


## F9：Svfをステレオ状態へ統合

Svf自身が左右の積分器を持ち、low/band/highを各2チャンネルで返す構成とした。積分器を `[帯域/低域][左/右]` に並べ、SIMDへの詰め直しを省く。FilterはSvfを2段だけ所有する。3出力を返す責務と、外側での出力選択・段数の責務を維持し、mono/ステレオの二重実装を除く。

Filterの状態量は288→176バイト（38.9%減）、処理本体は327→283行（44行減）。同一Filterプローブの全命令は476→442、movhpdは12→0となり、算術命令数は変わらない。384条件のFilter単体で比較元と数値として全サンプル一致し、102単体テスト・clippy・fmt・コンポーネントbenchmarkの型検証に成功した。左右片側だけのNaN/Inf、片側だけの演算overflow、段数切替を検証した。

E2＋F3 const版からの直接10ブロックでは有意短縮はなく、triangle-pluckが0.84%、idle-padが18.06%有意悪化した。他17ケースは差未検出だった。統合候補21db175へ加えた23ケース・20ブロックでも、triangle-pluck +2.98%、three-osc-keys +1.82%、extra-auto-detune +0.76%が有意悪化した。sine-mono −1.55%、saw-chords −1.52%などの改善もあるが、状態量の削減だけでは採用せず、この候補a2ee2d1は見送る。統合比較の詳細は全体報告のR19に記録する。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-component-memory.png|alt=Stereo component memory]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-stereo-component-performance.png|alt=Stereo component performance]]

生データは [filter-stereo-component-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-stereo-component-paired.json)、[filter-component-sizes.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-component-sizes.csv)、[filter-stereo-instruction-counts.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-stereo-instruction-counts.json)、[filter-stereo-component-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-stereo-component-error.csv)、[filter-stereo-component-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-stereo-component-stress/audio.json)。

## F10：レートから角周波数への倍率キャッシュ（棄却候補）

レートが同じ間のπ/fsを保持し、Cutoff変更時の除算を乗算へ置き換えた。追加状態はSvfあたり8バイト。Filter単体384条件で最大差3.38×10⁻¹³、ストレス12条件で1.10×10⁻⁷だった。

F3 const版からの直接10ブロックではsaw-bassのみ1.56%有意短縮し、auto-driveは0.68%、auto-widthは0.34%有意悪化した。狙いとした連続Cutoff変更では有意短縮がなく、単独候補としての採用を優先しない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rate-cache-performance.png|alt=Rate factor performance]]

生データは [filter-rate-cache-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rate-cache-paired.json)、[filter-rate-cache-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rate-cache-error.csv)、[filter-rate-cache-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rate-cache-stress/audio.json)。

## 巨大な同位相共振出力とfloat32丸め

32 Voiceを同じ位相・同じノートで鳴らし、3発振器ともSine・Vol +12 dB、Master +12 dB、Q=10、2段LP/HP/BPを使った。note127に800centを加え、約19.9 kHzで共振させる。Cutoff=0cent固定と29サンプルごとの−600/0/+600cent切替を、44.1/96 kHzで3秒生成した。比較元の最大振幅は約107586（100.64 dBFS）に達する。音声を正規化せず、float64出力とfloat32へ丸めた出力を別に比較する。

| 候補 | LP2固定・44.1kHzのf64最大差 | f32最大差 | f32最大差/基準ピーク | f32閾値超過数 / 264600 channel-samples |
|---|---:|---:|---:|---:|
| F8 有理式・安全版 | 0.0001389994 | 0.0078125 | 7.26×10⁻⁸ | 4788 |
| a1/a2/a3のみ変更（tan維持） | 5.56×10⁻⁹ | 0.0078125 | 7.26×10⁻⁸ | 2 |
| F9 ステレオ状態 | 0 | 0 | 0 | 0 |
| F10 レート倍率 | 0 | 0 | 0 | 0 |

F8のf64は全12条件で0.001未満だが、f32では丸め境界で1 ULP＝0.0078125の差が生じ、絶対誤差の目標を満たさない。tanを維持して演算順だけ変えた版でも、同じ最大差が1フレーム（左右2サンプル）に現れた。F9は全12条件でf64/f32とも数値として全サンプル一致した。F10は全12条件のf64最大差9.02×10⁻¹⁰、f32差0だった。相対差と絶対差は別の指標として扱い、この巨大振幅条件の超過を通常設定の評価へ混同しない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-coherent-formats/absolute-error.png|alt=Coherent resonance float64 error]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-coherent-formats/absolute-error-f32.png|alt=Coherent resonance float32 error]]

生データは [filter-rational-coherent-formats/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-coherent-formats/audio.json)、[filter-bounded-coherent/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-bounded-coherent/audio.json)、[filter-stereo-coherent/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-stereo-coherent/audio.json)、[filter-rate-coherent/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rate-coherent/audio.json)。再現入力はarchiveの `coherent-main.rs`。

## F8：有限性検証を追加した係数式の再測定

highを再構成する式では、積分器が有限でもhighだけがオーバーフローする入力がある。highも検証し、そのチャンネルの積分器と3出力を0へ戻す修正後の版を、定数出力選択版F3と改めて比較した。

10ブロック（seed=61056）では14/19ケースが有意短縮、5ケースは差未検出、有意悪化は0だった。代表値はsaw-bass −4.59%、square-lead −4.33%、saw-chords −3.53%、slow-pad −6.75%、soft-bass −4.33%、auto-cutoff −3.12%。初期F8の値ではなく、この安全版の値を採否に使う。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-safe-performance.png|alt=F8 safe performance]]

標準57条件では最大絶対差がfloat64で1.40×10⁻¹⁰、float32で5.96×10⁻⁸。ストレス12条件ではfloat64最大2.78×10⁻⁶だった。巨大振幅の共振試験ではfloat64最大0.000139、float32最大0.0078125であり、float32の絶対差目標を超える条件は前節の通り残る。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-safe-audio/absolute-error-f32.png|alt=F8 safe float32 error]]

測定の全統計量は [filter-rational-safe-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-safe-paired.json)、標準音声の全値は [filter-rational-safe-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-rational-safe-audio/audio.json)。原始係数式だけを変えた案についても、数式変形の効果とtan近似の効果を分けて測定する。

## E3：構成変更後のカットオフ倍率漸化式

Envelope設定の毎サンプル比較を除いた統合候補 `21db175` を基点に、E3を移植した。線形AHDSRの区間内ではカットオフのcent値が等差数列になるため、周波数倍率は等比数列となる。区間内は前回倍率に一定倍率を掛け、段境界・パラメーター変更・Note Onでは直接exp2計算へ戻す。追加状態は1 Voiceあたり16バイト。

標準57条件の最大差はfloat64 3.25×10⁻¹⁰、float32 5.96×10⁻⁸。32 Voice・急速変更を含む12条件ではfloat64 1.07×10⁻⁷、float32 0.000122。A/H/D/Rをそれぞれ10秒にした44秒の長期試験（Soft/Hard、Gain +48 dB、Q=10、クランプ境界横断を含む）でも、float64 2.89×10⁻⁵、float32 2.86×10⁻⁵で目標内だった。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-root-long/absolute-error.png|alt=E3 long envelope error]]

巨大共振条件ではAmount=720 cent、Cutoff=−720 centとして相殺し、基準の0 centと同じ共振周波数を作った。固定状態の再計算は元のexp2と同じなので、12条件でfloat64/float32とも数値として全サンプル一致した。性能比較は統合候補への追加効果として別測定する。

## E5：カットオフの指数倍率を直接近似する候補

毎サンプル変化するカットオフAHDSRでは `2^(cent/1200)` のexp2呼び出しと、1200による除算が残る。単に逆数乗算にする案、10次多項式へ置き換える案、共有テーブルへ置き換える案を分けて比較する。各比較の基点は `21db175`。

- 逆数乗算：`cent × (1/1200)`へ変え、標準exp2を維持する。追加データはない。
- 10次多項式：整数octaveを分離し、端数区間−1〜1で `(2^x−1)/x` をChebyshev補間した9次多項式から `1+xP(x)` を求める。整数octaveは指数部ビットから厳密な2の冪を作る。10係数80バイト、追加状態なし。
- Hermite表：−4〜+4 octaveを1/128 octave刻みで保持する1025要素、8200バイトの共有表をコンパイル時に生成する。区間内は共通の3次Hermite係数を使い、整数octave位置は厳密値へ戻す。追加状態なし。

Rustで1,000,001点を走査した相対誤差の最大値は、逆数乗算4.44×10⁻¹⁶、10次多項式1.65×10⁻¹²、Hermite表2.25×10⁻¹²。全整数octave位置で近似値は厳密な2の冪になる。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/exp2-ratio-error.png|alt=E5 ratio precision]]

急速パラメーター変化を含む12条件では、10次多項式がfloat64最大1.08×10⁻⁷・float32 0.000122、Hermite表が4.15×10⁻⁷・0.000244で目標内だった。一方、前節と同じ32 Voiceの巨大共振条件では、多項式のfloat64最大1.45×10⁻⁵、表は3.77×10⁻⁵だが、float32はいずれも最大0.0078125となった。float32出力の0.001以上の差は12条件合計で多項式2326サンプル、表6160サンプルだった。出力振幅によってはごく小さい近似誤差でもfloat32丸めの1 ULPが絶対差目標を超えるため、通常設定の精度と分けて扱う。

係数生成・Rust走査・描画を再現する `exp2_precision.py`、全域の誤差集約 [exp2-precision.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/exp2-precision.json)、描画用の10,001点 [exp2-precision.csv.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/exp2-precision.csv.gz)、多項式次数7〜10の比較 [exp2-polynomial-fit.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/exp2-polynomial-fit.json) を保存した。性能測定により、exp2呼び出しを除く効果と近似の算術・テーブル参照の費用を比較する。

## F8：標準tanを維持する係数事前計算

tanの近似を加えず、同じ `g=tan(πf/fs)` から `a1=1/(1+g(g+k))`、`a2=g×a1`、`a3=g×a2` を計算して保持する。bandとlowを並列の係数式で求める効果だけを取り出す。highの再構成には安全版と同じ有限性検証を行う。

定数出力選択版F3との10ブロック比較（seed=61057）では10/19ケースで有意短縮、有意悪化0。saw-bass −5.34%、square-lead −3.17%、saw-chords −1.87%、slow-pad −2.65%、auto-cutoff −1.92%、auto-resonance −2.33%だった。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-bounded-performance.png|alt=F8 exact tan performance]]

標準57条件ではfloat64最大2.35×10⁻¹⁰、float32 5.96×10⁻⁸。ストレス12条件ではfloat64最大1.38×10⁻⁷。巨大共振でfloat64の差は5.56×10⁻⁹に収まったが、float32では1ステレオフレームの0.0078125差が残った。102テスト・fmt・clippyに成功した。係数式だけの独立コミットは `d7539da`。

統合候補 `21db175` へ適用した `44abdc7` も用意した。統合候補との差は標準57条件でfloat64 8.98×10⁻¹¹、float32 5.96×10⁻⁸、ストレス12条件でfloat64 1.02×10⁻⁷、float32 1.91×10⁻⁶。23ケース・20ブロック（seed=61063）では18ケースが有意短縮、4ケースは差未検出、phase-mod-bellは0.553%有意悪化した（Holm p=0.00274）。saw-bass −5.03%、square-lead −5.29%、saw-chords −3.96%、slow-pad −4.07%、auto-cutoff −4.11%、auto-resonance −4.55%。有意な悪化を残すため、この時点では統合しない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-bounded-root-performance.png|alt=F8 added to combined candidate]]

生データは [filter-bounded-root-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-bounded-root-paired.json)。

## F6：設定検証を係数準備へ統合した案（棄却）

F9のステレオSvfを基点に、同じ設定のときの再検証を係数キャッシュ判定へ統合し、完全無音時は係数計算前に返す案を試した。積分器・出力の計算式はそのまま維持する。

10ブロック（seed=61055）ではidle-padが17.38%短縮したが、8ケースが有意悪化した。saw-chords +5.49%、auto-drive +3.97%、auto-mix +4.19%、auto-volume +4.68%。したがってこの配置は採用しない。検証回数だけを減らしても、キャッシュ取得や分岐の配置により全体は遅くなり得る。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-validation-unified-performance.png|alt=F6 unified validation]]

## E6：ノート境界をEnvelopeへ配送する

毎サンプル、各EnvelopeがNote On世代・停止世代・gateを比較して境界を検出していた。VoiceのNote On/Off/stop入口からEnvelopeの同名メソッドへ通知し、次サンプルで適用する小さなpendingビットだけを保持する案を作成した。サンプル生成ではpendingの有無を一度判定し、変更のないサンプルでは値をそのまま返す。

ノート境界の適用を次の生成時まで遅延し、同位置のstop→Note Onは0からattack、Note On→stopは即時消音、Note On→Offは開始時点からreleaseとする。不正な入力設定中は変更を保留し、有効な入力に戻ってから適用する。重複Note Offで値を再計算し直さない。

Envelopeは144→128バイト。Voiceからも停止世代8バイトを除き、計40バイト/Voice削減する。productionの変更は2ファイルで正味24行増、検証用テストは正味35行増。設定・演算は変えず、通知を発生点にまとめる変更である。

`21db175` との標準57条件・ストレス12条件はfloat64/float32とも数値として全サンプル一致した。同サンプルに1〜5件の無作為なNote On/Off/stopを配送する800万サンプルの比較でも、値の全ビットとactive状態が一致した。4レート×4シナリオで、パラメーター更新、0ms段階、極小Decay、不正パラメーター・不正レートの復帰を含む。107テスト・fmt・clippyに成功した。独立コミットは `bf990cc`。性能は追加効果を別測定する。

生データは [envelope-events-precision.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-events-precision.json)、再現コードは `envelope_events_precision.py`。全音源比較は [envelope-events-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-events-audio/audio.json)、[envelope-events-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-events-stress/audio.json) に保存した。

### E3を統合候補へ加えた性能結果

`21db175` とE3の10ブロック比較（seed=61058）ではsaw-bass −1.26%、soft-bass −2.25%が有意短縮した一方、11ケースで有意悪化した。sine-mono +3.47%、triangle-pluck +3.49%、saw-chords +2.70%、slow-pad +1.47%、auto-volume +2.54%。区間予測に必要な状態・分岐・更新コストが、exp2を省く効果を上回る条件が多いため、この構成への追加は採用しない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-root-performance.png|alt=E3 added to combined candidate]]

## E7：Filter設定を変更時に配送する

E4と同じ考え方で、Filterの設定更新をサンプル処理から分離した。`set_parameters`が具体的なHz・Q・レートを検証してSvfで係数を生成し、`process_sample`は音声だけを受け取る。VoiceではNote On、Filter/Cutoff/Resonance、レートの変更をdirtyフラグでまとめ、カットオフAHDSRの値が変わった場合と合わせて、次サンプルの最終設定だけを配送する。

設定だけでは積分器を変更しない。None→有効、2段→1段→2段といった同サンプル内の変更は、実際に処理されたタイプだけで履歴を更新する。不正な設定は無音を返して履歴を保ち、Noneでは入力・設定を検証せずバイパスする。

`21db175` との標準57条件・ストレス12条件、およびFilter単体384条件はすべてfloat64の出力が数値として全サンプル一致した。全音源のfloat32も一致した。107テスト・fmt・clippy、DSP単体ベンチのコンパイルに成功した。productionの増分はfilter.rsが21行、voice.rsが10行。Filterが生成用係数のコピーを保持するため、40バイト/Voice増える。独立コミットは `c150094`。

生データは [filter-config-error.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-config-error.csv)、[filter-config-audio/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-config-audio/audio.json)、[filter-config-stress/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-config-stress/audio.json)、[filter-config-sizes.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-config-sizes.json)。23ケース・10ブロック（seed=61065）では14条件が有意短縮した一方、saw-bass +32.29%、soft-bass +21.27%、slow-pad +7.02%、auto-resonance +31.53%が有意悪化した。triangle-pluck −6.02%、saw-chords −4.11%、three-osc-keys −3.94%などの短縮もあるが、広い条件で大きな悪化が残るため採用しない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-config-performance.png|alt=E7 setting delivery]]

追加の計数用ビルドで、2秒の準備＋4秒生成の係数更新回数を確認した。saw-bassとsoft-bassでは変更前後ともprepare/tan/係数更新が各192000回で、増えていない。slow-padはtanが460800→460804回、auto-resonanceは両側4回だった。したがって「無音時にもtanを再計算するため」という説明だけでは、上記の大きな悪化を説明できない。setterは既にインライン展開され、Voiceの静的命令は2287→2316、moveは710→727、分岐は220→227、状態は40バイト増えていた。これらの配置・読み書き費用は候補要因であり、原因を単独に特定した結果ではない。計数用ビルドの時間は性能値へ混ぜない。[filter-config-prepare-counts.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-config-prepare-counts.json) と [filter-config-assembly-counts.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-config-assembly-counts.json) に保存した。

## E5：指数倍率の代替計算の性能結果

各候補を21db175に単独で加え、19ケース・10ブロックで比較した。逆数乗算（seed=61059）はphase-mod-bell −0.67%が有意短縮した一方、saw-bass +0.43%、auto-drive +0.45%が有意悪化した。多項式（seed=61060）は有意短縮0、sine-mono +3.02%、triangle-pluck +0.97%、square-lead +0.39%、auto-phase-mod +1.64%が有意悪化した。Hermite表の初版（seed=61061）はsoft-bass −0.66%が有意短縮した一方、sine-mono +3.23%、hard-lead +0.64%、auto-pan +0.40%、auto-phase-mod +2.04%が有意悪化した。いずれも採用しない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-scale-performance.png|alt=E5 reciprocal scale]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-poly-performance.png|alt=E5 polynomial]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-table-performance.png|alt=E5 initial table]]

Hermite表の性能測定は、インデックス位置を `(cent+4800)×(128/1200)` とした初版である。整数octaveの厳密値を保つため、その後 `cent×(128/1200)+512` に修正した。精度図は修正後、速度図は修正前であり、同じソースの結果として扱わない。表の修正版の追加測定は行わず、初版の不利を記録した。再現archiveには両方のソース差分を保存する。

生データは `cutoff-{scale,poly,table}-paired.json`。精度が十分でも算術や参照を置き換えれば必ず高速になるとは限らず、コード配置を含む全体の実行時間で判定する。

## E6：初版の性能と最終版の差分

21db175に加えた初版の19ケース・10ブロック（seed=61062）では17ケースが有意短縮、2ケースは差未検出、有意悪化0だった。triangle-pluck −3.98%、three-osc-keys −3.10%、saw-chords −2.49%、auto-cutoff −3.10%、auto-phase-mod −3.78%。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-events-performance.png|alt=E6 initial performance]]

この測定後、重複Note Offを受け取った場合も元式へ戻していた処理を修正し、実際にreleaseが開始する場合だけ再評価するようにした。これがbf990ccの最終差分で、800万サンプルのビット一致試験と標準・ストレスの音声比較は最終版を対象としている。上の速度値は初版の値であり、最終版の統合比較は別結果として扱う。測定初版のソースSHAは `da26419cfc09111eeb698fd397c62272d86d706d20b29b8d6fa64e79dc09ab33`。archiveには初版の27ecc45からの全差分と、最終版の21db175からの独立差分を保存する。

## E8：長いAttackの累積誤差と絶対時刻による評価

漸化式E2を含む統合候補21db175を、元実装27ecc45と比較した。32 Voiceを同位相にし、3つのSineを各+12 dB、Master +12 dB、LP2・Q=10・Cutoff=0 cent、Amp Attack=10000 ms、H/D/R=0・S=1で12秒生成した。音高16/36/69/96/127（127のみ+800 cent）、44.1/48/96 kHzの15条件を使う。最大振幅は約107586で、音声の正規化やクリッピングを追加しない。

float64最大差は1.37635×10⁻⁶、ピークに対する相対差は1.28×10⁻¹¹だった。一方float32では13/15条件で0.001以上の差があり、最大0.0078125。全22,572,000 channel-samples中532サンプル（0.00236%）が閾値を超えた。通常音量では小さい差でも、巨大振幅の丸め1 ULPが絶対差目標を超えるため、この条件で目標達成とは扱わない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/combined5-coherent-attack/absolute-error.png|alt=Combined envelope float64 error]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/combined5-coherent-attack/absolute-error-f32.png|alt=Combined envelope float32 error]]

E4の設定時準備を維持してE2の加算漸化式だけを元の絶対時刻評価へ戻すと、15条件すべてでfloat64/float32とも数値として全サンプル一致した。累積加算の誤差が共振によって増幅されることを、この対照試験で切り分けた。

速度低下を抑えるE8では、現在がAttack/Decay/Releaseのどの段かを保持し、元式と同じ演算順でその段だけを絶対時刻から求める。Hold/Sustainは値を保持する。DecayのピークとRelease開始値は段変更時に用意し、サンプルごとの積み上げは行わない。値の丸めを周期的に補正する処理は使わない。

### 非整数レートの段境界修正

境界検証は6レート（1000、44100、44100.5、48000、48000.1、96000 Hz）、8個のサンプル境界、境界の直前/一致/直後の時間値、0ms段階など4形状の576条件とした。ms→sampleのceilとsample→msの浮動小数点変換が境界の反対側へ丸められると、Decay=0の切替が1サンプル遅れた。21db175では最大差0.483を検出した。

段境界の直前1サンプルから元式で再評価する最小修正ce2e20fをE2から独立させた。修正後E2の最大差は1.95×10⁻¹⁴、E8の段別絶対時刻版は576条件すべてビット一致となった。代表する非整数レート・0ms Decayの回帰テストを追加した。E8旧版の性能測定はロック待機中に中止し、境界修正後の762a59fだけを正式測定する。

生データは [combined5-coherent-attack/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/combined5-coherent-attack/audio.json)、[envelope-absolute-coherent-attack/audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-absolute-coherent-attack/audio.json)、`envelope-boundary-{original,fixed,segment}.csv`。再現入力は `coherent-attack-main.rs` と `envelope-absolute-compare.rs.in`。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-boundary.png|alt=Fractional-rate stage boundary]]

E8最終候補762a59fの標準57条件ではfloat64最大5.55×10⁻¹⁷、float32差0、ストレス12条件ではfloat64最大2.13×10⁻¹⁴、float32最大1.42×10⁻¹⁴。10秒Attackの巨大共振15条件は両精度で数値として全サンプル一致した。107単体テスト・fmt・clippyに成功した。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-segment-coherent-attack/absolute-error-f32.png|alt=E8 long attack float32 error]]

さらに、完全な元式を使う対照版と、5レート×4シナリオ×50万サンプル＝1000万サンプルを比較した。同時刻の複数ノートイベント・不正入力からの復帰・パラメーター変更・0ms段階・極小Decayを含み、値の全ビットとactive状態が完全一致した。[envelope-segment-precision.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-segment-precision.json) に全条件を記録する。速度は境界修正を両側へ適用した368a2a4→762a59fの23ケース・10ブロック（seed=61064）で測定した。有意短縮0、有意悪化14、差未検出9だった。sine-mono +4.83%、saw-bass +3.56%、triangle-pluck +3.86%、phase-mod-bell +3.28%。これは精度回復の費用として明示し、速度改善として扱わない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-segment-performance.png|alt=E8 absolute stage performance]]

E6のイベントAPIと系列処理を含むcbdd7d2へ移植したc11dcc2は、productionが60行追加・14行削除（正味46行増）、依存・追加割当は0。109単体テスト・fmt・clippyに成功した。元実装27ecc45との標準57条件の最大差はfloat64 5.55×10⁻¹⁷・float32 0、ストレス12条件は2.13×10⁻¹⁴・1.42×10⁻¹⁴。10秒Attackの巨大共振15条件は両精度で数値として全サンプル一致した。絶対誤差条件を回復するため、この基本版を統合候補へ採用する。`envelope-root-{audio,stress,coherent-attack}/audio.json` を保存した。

### E8の条件付き変換とインライン指定

E8で再び毎サンプル必要になる経過数のu64→f64変換を確認した。単純な `if count <= i64::MAX { signed cast } else { unsigned cast }` はLLVMによって元のunsigned変換へまとめられ、SSE2の6命令となった。稀な経路をcold関数へ分けると通常の変換は1命令になるが、update_sample全体に2回のpushと88バイトのスタック確保が追加された。

そこで、上位ビットが立つ場合だけ `(((count >> 1) | (count & 1)) as i64 as f64) × 2` とする純Rustの候補cddf16bを作成した。1bit縮小して符号付き範囲に入れ、捨てた下位ビットをsticky bitとして保持する。Rustの整数→浮動小数点変換は最近接・偶数丸めを規定する。高位側では、このsticky bitが中間点のどちら側かを保ち、最後の2倍は指数だけの変更となる。[Rust Reference](https://doc.rust-lang.org/reference/expressions/operator-expr.html#numeric-cast)

通常経路はtest/js/cvtsi2sdの3命令、追加の関数呼出し・スタック確保は0。全64個の2の冪の周辺と乱数、計10,524,288点で標準castと全ビット一致した。Envelopeの1000万サンプル比較も全ビット・active一致、108単体テスト・clippy成功。追加状態はなく、本体は11行増、回帰テストは19行増である。比較元はE8最終版762a59fに固定する。

別候補29143e8ではupdate_sampleにinline(always)だけを追加した。Voiceごとの2回のEnvelope呼出しが0になり、Voiceの静的命令数は2254→2388となった。107単体テストと1000万サンプルの比較に成功し、音声値は全ビット一致した。キャストの変更とは独立に測定した。

23ケース・10ブロックの結果、cast版（seed=61066）は有意短縮0・有意悪化16で、saw-bass +34.10%、square-lead +12.60%、slow-pad +9.58%、sine-mono +6.43%となった。inline版（seed=61067）はsine-mono −1.83%、three-osc-keys −2.65%、phase-mod-bell −1.99%、auto-phase-mod −1.66%が有意短縮したが、hard-leadは+0.387%有意悪化した。いずれも採用せず、上記の基本E8を使う。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-cast-performance.png|alt=E8 cast performance]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-inline-performance.png|alt=E8 inline performance]]

cast版の測定バイナリを改めて逆アセンブルすると、想定した符号付きcvtsi2sdは生成されていたが、その直前に出力XMMレジスターを0へする命令はなかった。レジスター依存やコード配置の影響は候補であり、命令数の削減を速度向上と同一視しない。測定に使用した命令列は `envelope-cast-measured-before.s` / `envelope-cast-measured-after.s` に保存した。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/prepared-code-size.png|alt=Generated instructions for prepared candidates]]

アセンブリ図はrustc 1.99.1・opt-level=3・codegen-units=1での静的命令数であり、retは変換部分の集計から除いた。性能計測は共通条件のcodegen-units=16を使用する。生データは [envelope-cast-sticky-precision.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-cast-sticky-precision.json)、`envelope-cast-update-assembly.txt`、[envelope-inline-assembly-counts.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-inline-assembly-counts.json)。

## F11：履歴の反復消去を変更点だけへ移す

Filter=Noneでは毎サンプル8個の積分器へ0を書き込んでいた。追加Stateを持たない524dd85では、先頭Svfの係数キャッシュが存在する場合だけ履歴を消去し、同時にキャッシュをNoneへ戻す。履歴を生成する前には必ずこのキャッシュを用意するため、キャッシュなしなら履歴も0と判断できる。次に有効化した際に係数を再計算する。バイパス中は入力の値や設定を検証しない。

変更はfilter.rsの+6/−1行、State増加0。標準57条件・ストレス12条件は21db175とfloat64/float32とも数値として全サンプル一致し、106単体テスト・fmt・clippyに成功した。21db175比の19ケース・10ブロック（seed=61068）ではphase-mod-bellが1.27%有意短縮し、他18ケースは差未検出、有意悪化0だった。sine-monoは+0.30%、saw-bassは−0.91%だが、いずれも差を検出していない。小さい追加候補として保持する。

系列処理とE8を含む0f73c89へ移植した5e9e975を、実際に系列生成を呼ぶ最新版harnessで19ケース・10ブロック（seed=61070）比較した。sine-mono −12.63%、phase-mod-bell −6.05%、auto-phase-mod −3.72%が有意短縮し、16条件は差未検出、有意悪化0だった。109テスト・clippy、ストレス12条件のfloat64/float32とも数値として全サンプル一致を確認し、統合候補へ採用する。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-bypass-root-performance.png|alt=F11 series-path performance]]

この比較は元のC5比較と異なるharnessを使うため、改善率を直接つなぎ合わせない。生データはfilter-bypass-root-paired.json。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-bypass-performance.png|alt=F11 bypass reset performance]]

比較用296cbb4では、FilterStateに有効段数0/1/2を保持し、Noneへの遷移だけでなく2段→1段の切替でも、その変更点だけで未使用履歴を消去する。+13/−5行、整列込み8バイト/Voice増。これも標準57条件・ストレス12条件で数値として全サンプル一致、106単体テスト成功だった。性能測定はまず追加Stateを持たない案へ限定する。

生データは `filter-bypass-{audio,stress}/audio.json` と `filter-stage-count-{audio,stress}/audio.json`。

## 呼出し境界によるコード量の確認

E5のHermite表を小さな独立関数へ分け、インデックスをu32にした13e94e0は、Voiceの静的命令数が2287（exp2）→2285となった。表を直接展開した版は2321だった。LUT修正版とのストレス12条件は数値として全サンプル一致、107単体テスト・clippyに成功した。

F8で有効なFilter処理だけを独立関数へ分けたd3a5031は、Noneの入口をVoice側に残したまま、Voiceの静的命令数2363→1928となった。追加は11行、F8元版44abdc7とのストレス12条件は数値として全サンプル一致、107単体テスト成功。図の命令数は前節と同じアセンブリ条件で確認した。呼出し費用とコード量の両方が変わるため、実行時間は別の比較で判断する。

生データは [cutoff-outlined-assembly-counts.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-outlined-assembly-counts.json)、[filter-outlined-assembly-counts.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-outlined-assembly-counts.json) と各候補の `*-stress/audio.json`。


## IIR残響の小振幅上界（数学・数値調査）

課題は、音量Envelope停止後のごく小さいフィルタ残響が、急速なCutoff/Q変更で再び大きくなるかどうかである。フィルタ残響を打ち切らないという現在の方針を維持し、この節は上界の調査結果として記録する。

1段の積分器状態をs₁,s₂、band出力をB、low出力をL、high出力をHとする。g=tan(πf/fs)>0、k=1/Q∈[a,b]=[0.1,2]。TPTの更新はs₁′=s₁+2gH、s₂′=s₂+2gBで、BとLはそれぞれ新旧状態の中点である。外部入力0の第1段ではH=−kB−Lなので、実数演算で

`E′−E = −4gkB² ≤ 0,  E=s₁²+s₂²`

が成り立つ。これはgとkをサンプルごとに変えても成立する。さらに交差積の差は `Δ(s₁s₂)=2g(B²−kBL−L²)`。これを時間方向に加算し、Youngの不等式と `|s₁s₂|≤E/2` を使うと、第1段の初期エネルギーE₁₀に対し

- `ΣgB² ≤ E₁₀/(4a) = 2.5 E₁₀`
- `ΣgL² ≤ [1+(2+b²)/(4a)] E₁₀ = 16 E₁₀`
- `ΣgH² ≤ 2b²ΣgB² + 2ΣgL² ≤ 52 E₁₀`

となる。LP/HP/BPを任意に切り替えて第2段へ渡しても、入力uの重み付きエネルギーは `Σgu²≤70.5 E₁₀`。第2段では `ΔE₂=4gB₂u−4gkB₂²≤gu²/a` なので、`E₂≤E₂₀+705E₁₀`。各出力の入力に対する直接倍率は1以下、状態ベクトルに対する係数のノルムは√5以下である。highではそのノルムが `√(1+(k+g)²)/(1+g(k+g))` で、gに関して単調減少し、g=0で√(1+k²)≤√5となる。片側の4積分器が最初にそれぞれ絶対値ε以下なら、第2段のhighに含まれる直接入力項も加え、出力差の保守的な実数上界は

`|出力差| ≤ (√7060 + √10) ε = 87.1861 ε`

となる。状態のクリアはこの上界を増やさない。同じ後続入力を両実装に入れた場合も、線形フィルタの状態差は同次方程式に従う。

32 Voiceの加算、最大Gain +48 dB、Master +12 dBを合わせ、Softの傾き上界1.000041を使うと、ε=10⁻¹⁴のとき実数上の出力差は2.791×10⁻⁸以下となる。2階ADAAは直前3入力の凸結合を非負の重みで平均するため、ClipperのLipschitz上界を利用できる。Gainは現在値だけでなく直前3点の最大値を使う。Hardの傾き上界は1、現行Softの区間多項式は最大1.00004068215832986である。Mixやフェードが同じ係数なら凸混合は差の最大を増やさないが、切替・履歴充填・フェードの進行は別に保つ必要がある。

これは実数演算の上界であり、float64の演算丸めや巨大振幅出力のfloat32丸めを含む保証ではない。閾値による停止実装は追加していない。

数値確認では、44.1/48/96 kHz×7設定系列×4状態の符号16通り＝336条件で、各4096サンプル、計1,376,256サンプルを生成した。Cutoff 20/20000 Hz、Q 0.5/10、フィルタタイプを毎サンプル切り替える系列、無作為系列、第2段の次エネルギーを18設定から最大化する貪欲系列を含む。実装のFTZ/DAZを有効化した。ε=10⁻¹⁴に対して最大出力は6.8621ε、第1段エネルギー増加は0、上のエネルギー恒等式の丸め残差は初期エネルギー比2.77×10⁻¹⁵以下だった。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-tail-bound.png|alt=Filter tail energy and output bound]]

全条件は `filter-tail-bound.json/csv`、時系列は [filter-tail-bound-trace.csv.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-tail-bound-trace.csv.gz)、再現は `filter_tail_bound.py` に保存する。


## E9：出力へ影響しないCutoff Envelopeの系列更新

Cutoff Amount=0またはFilter=Noneの一定区間では、Cutoff Envelopeの値を毎サンプル求めても音声へ反映されない。Envelopeには現在段の絶対時刻評価E8を用い、次の段境界より手前まで経過数をまとめて加算し、区間末尾の値を同じ式で評価するadvance_samplesを加えた。境界では既存の1サンプル更新を使う。新しい遅延フラグやStateは追加しない。

Voice系列の先頭は通常処理としてNote On/Off/stop・設定変更を反映し、残りだけまとめて進める。Filterの履歴と音声生成は全サンプル実行する。レートが不正な区間ではEnvelopeを進めない。将来Amountを増やしたりFilterを有効化したりしたときの開始状態を維持する。

c11dcc2を基点とした独立候補dc4d29dは、production正味32行増、State増加0。111単体テスト・fmt・clippyに成功した。0/1/2/31/32/33/127/255サンプルの区間、Note On/Off/stop、設定切替、無効レート、非整数レートの回帰テストでは音声と両Envelopeの全状態が一致した。密な試験は通常CPUテストで実行する。

一時的な精度プローブでは4レート×4シナリオ、320000区間、計116095120サンプルを処理し、Envelopeの全19word（浮動小数点の全ビット、経過数、段、残り数、イベント保留を含む）が一致した。10秒の全時間パラメーター、0ms・極小Decay、設定変更・不正入力からの復帰を含む。単発経路の標準＋control69条件、block127のstress12条件、系列境界9条件もfloat64/float32とも数値として全サンプル一致した。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-envelope-bulk-audio/absolute-error-f32.png|alt=Cutoff envelope bulk error]]

生データはenvelope-bulk-events-precision.json、cutoff-envelope-bulk-{audio,stress,batch}/audio.json。初回23ケース・10ブロック（seed=61069）は全23条件で差未検出だった。ただし、このharnessはSynthesizerの単発生成だけを呼び、追加した系列更新を実行していなかった。計数用ビルドでadvance_samplesの呼出しが全条件0であることを確認したため、単発経路への影響の比較として保存する。系列版harnessへ変更し、同じ比較元c11dcc2・候補dc4d29dのままseed=61071で追加評価する。初回結果を除外したり成功結果へ置き換えたりせず、両方を保存する。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-envelope-bulk-performance.png|alt=E9 scalar path control]]

系列版harnessでは4秒のsine-monoで6000回・186000サンプル分、saw-chordsで48000回・1488000サンプル分のまとめ更新を確認した。Cutoff Envelopeが音声へ影響するsaw-bassや、毎サンプル変更されるオートメーション条件では呼出し0を維持した。計数結果はenvelope-bulk-route-counts.json。計数ビルドを時間の比較には使わない。

系列harnessの23ケース・10ブロック（seed=61071）では10条件が有意短縮した。sine-mono −11.56%、triangle-pluck −2.38%、square-lead −2.72%、saw-chords −2.30%、three-osc-keys −2.74%、phase-mod-bell −3.88%、hard-lead −1.87%、auto-drive −1.24%、auto-mix −0.86%、auto-phase-mod −1.57%。一方soft-bassは+0.464%有意悪化（Holm p=0.00947）、12条件は差未検出だった。soft-bassはまとめ更新を実行しないため、分岐やコード配置の変化による間接差が候補だが、原因を特定したとは扱わない。この単独案は採用しない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/cutoff-envelope-bulk-series-performance.png|alt=E9 series-path performance]]

系列harnessで改めて生成した69音声条件もfloat64/float32とも数値として全サンプル一致した。結果はcutoff-envelope-bulk-series-audio/audio.json、性能はcutoff-envelope-bulk-series-paired.jsonに保存した。


## F12：一定CutoffのFilter系列処理

課題は、Cutoff Amount=0の一定区間でも、Filterの設定検証・係数cache比較・タイプ選択と、積分器の読み書きを毎サンプル繰り返していることである。Voiceが同じノート・設定の区間について発振器とAmpを先に生成し、Filter.process_samplesへ渡す案を作成した。先頭は既存の通常処理、残りの区間は同じ設定でまとめる。Filter=Noneも同じ入口でバイパスする。

Filterは空区間、None、不正設定を先に扱う。最初のサンプルは既存process_sampleを使い、有限入力を処理して要求設定と一致する係数が用意された位置からprepared区間へ入る。無入力・無履歴だけの系列では、新しい係数cacheを用意しない。選択する出力と段数は区間の外で決める。各サンプルでは音声の有限性と厳密な0だけを判定し、既存のSvfサンプル式を呼ぶ。微小な残響も全サンプル処理する。

最初の系列試作では、処理をループへ集めるだけでは積分器のload/storeが残った。そこでSvf配列の所有権を区間内のローカルFilterへ移し、処理後に戻した。新しい永続Stateはなく、Svfの式も複製しない。この小さい変更でLLVMが状態をレジスターへ保持し、実際のアセンブリでは大きな係数cacheのコピーや一時初期化も除去された。

Linux/Windows x86_64、rustc 1.99.1・opt-level=3・codegen-units=1の静的確認では、6種類のprepared loopすべてでStateのメモリ参照は0になった。Linuxの最初の系列試作では1段あたり10命令、2段あたり20命令がStateを参照していた。状態のロードと書戻しは区間の前後だけになった。Linuxの1段では係数用のスタック参照が2命令残り、Windowsでは0だった。これは命令列の観察であり、実行時間の改善値ではない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-series-state-memory.png|alt=Filter series state references]]

0699d82を基点とするa670811はproduction正味110行増（Filter84、Voice26）、State・unsafe・依存の追加0。110単体テスト・clippyに成功した。Filter単体では4レート×20000区間、計23750932サンプルを比較した。7タイプ、範囲外/NaN/Infの設定、片側だけの非有限入力、有限値の演算overflow、正負0、非正規化数を含み、出力の全ビットと係数cacheを含む36wordの全状態が一致した。

音源へ接続した系列control69条件、Amount=0/4800を切り替える系列境界9条件、32同位相Voice・3OscとMaster各+12 dB・LP2 Q10・10秒Attackの15条件もfloat64/float32とも数値として全サンプル一致した。系列harnessの23ケース・10ブロック（seed=61072）では8条件が有意短縮し、sine-mono −19.03%、square-lead −11.34%、phase-mod-bell −7.68%、hard-lead −10.29%だった。一方、triangle-pluck +15.65%、saw-chords +2.05%、three-osc-keys +6.50%が有意悪化した。12条件は差未検出。この形のままでは採用しない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-series-performance.png|alt=F12 series-path performance]]

TriangleとKeysは1段LP、Chordsは2段LPであり、段数だけでは悪化の有無を分離できない。1段の係数stack参照、Filterを独立した系列へ分離することによる命令並列性の変化、呼出し費用などを分けて確認する。Stateメモリ参照を除いたことだけを速度改善の根拠にしない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-series-coherent/absolute-error-f32.png|alt=Filter series coherent output]]

生データはfilter-series-precision.json、filter-series-{audio,batch,coherent}/audio.json、filter-series-assembly-counts.json。再現コードはfilter_series_precision.py、filter-series-batch-main.rs、coherent-attack-series-main.rsに保存する。


## F13：NoneのFilter呼出しを定常区間で省略

課題は、バイパス中もサンプルごとにFilterへ入り、型判定と係数cache確認を繰り返す点。区間先頭の通常サンプルで履歴消去を確実に完了させ、以降はFilter=NoneならOscillatorとAmpだけを生成する案を比較した。通常系列では内部生成関数のconst引数、PM系列ではAmp乗算だけのループを使う。

ba2b8f2を基点としたa424037はproduction正味18行増、テスト2行変更、State・unsafe・依存の追加0。110単体テスト・clippyに成功した。4レート×3位相設定、49152区間、1431552サンプルのscalar/series比較は、出力のto_bitsと全32VoiceのFilter内部36wordが一致した。区間長0/1/2/7/31/32/33/127、全波形・全Filterタイプ、変調の有無、Note On/Off、stop後の再発音、ディストーション変更を含む。通常の音源比較69条件と系列境界9条件は、float64/float32とも数値として全サンプル一致した。

23ケース・10ブロック（seed=61073）ではphase-mod-bellが2.54%有意短縮した一方、saw-bassが0.39%有意悪化した。21条件は差未検出。この構成は採用しない。通常生成関数の展開を変えず、効果を狙うPM系列だけへ省略を限定する小さい案を、独立した固定条件で比較する。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-none-series-performance.png|alt=F13 bypassed filter calls]]

共通の音声比較はNumPyの数値比較を用い、正負0を同一視する。「数値として全サンプル一致」はこの意味であり、専用Rustプローブのto_bitsによる「ビット一致」と区別する。


### F13の縮小案：PM系列だけのバイパス省略

6ba9ca8はba2b8f2へproduction6行だけを追加する。PM系列内でFilter=NoneならAmp乗算だけを行い、Filterの呼出しを省く。通常生成関数へconst引数を追加しない。最初の通常サンプルによる履歴消去、両Envelopeの進行、Note/設定境界の処理は継続する。110単体テスト・clippyと、前節と同じ1431552サンプル・49152区間のto_bitsによる出力／Filter状態一致を確認した。系列69音声条件ではfloat64/float32とも数値として全サンプル一致し、新版比較ツールのビット比較でも差0だった。

比較元を同じba2b8f2に固定し、23ケース・10ブロック（seed=61074）で再度独立に測定した。phase-mod-bellが1.95%有意短縮し、22条件は差未検出、有意悪化0だった。小さい追加候補として保持する。元F13の通常経路を含む版の結果と混ぜず、この6行版の独立効果として扱う。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-none-pm-performance.png|alt=F13 PM-only performance]]


## F14：Voiceが保証する周波数の有限性を再利用

課題はFilter入口で毎サンプル繰り返すHz・レートの有限値検証。Voiceが渡すHzはmin(f64::MAX)で有限値になり、レートはVoiceの更新時に有限性を検証している。e56972dでは、この2点だけを保証する専用入口を設け、元のFilter入口とconst引数の内部処理を共有した。Qの0.5〜10、レート下限、左右音声の有限性、積分器のoverflow検出は両入口で維持する。Voiceのsetterが任意のf64を受け取っても、不正Qでは元と同じく状態を保持して無音を返す。

production正味35行増、回帰テスト36行追加、State・unsafe・依存の追加0。111単体テスト・clippy成功。有限の極値Hz・レート、不正Q、片側のNaN/Inf、有限値のoverflow、段数とNone切替を含む23750932サンプル・80000区間で、通常入口と専用入口の出力to_bitsとFilter全36word状態が一致した。系列69条件の音源出力もfloat64/float32とも数値として全サンプル一致した。

Linux x86_64の単独Voiceプローブでは、generate_sampleの静的命令数2054→2039、分岐179→174、通常系列は1832→1819、PM系列は1997→1990となった。しかしba2b8f2との23ケース・10ブロック（seed=61075）では有意短縮0、auto-cutoff +1.32%、auto-pan +0.82%、auto-volume +1.10%の3条件が有意悪化し、20条件は差未検出だった。命令数減少を性能向上と同一視せず、この候補は採用しない。測定結果に合わせた変更・再選別は行わない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/filter-finite-performance.png|alt=F14 finite-frequency entry performance]]


## E10：PM系列のEnvelope処理をコンポーネント内へ集約

課題はPM系列内でAmpとCutoffのupdate_sampleを各サンプルごとに呼ぶ費用。4830985ではEnvelope.generate_samplesを設け、値生成後・状態更新前のactiveを数えて返す。既存の更新式を共有する内部メソッドを系列内へ展開し、Envelopeを区間だけローカル保持する。VoiceはAmpとCutoffそれぞれの系列を生成してから発振器へ進む。production正味21行増、境界回帰テスト49行追加、State・unsafe・依存の追加0。

111単体テスト・clippy成功。4レート×4シナリオ、320000区間・116095120サンプルで、単発処理との値to_bits・active数・全19word状態が一致した。0/奇数長、release完了、10秒の各段階、非整数レート、0ms・極小Decay、不正入力からの復帰、設定変更後のpending処理を含む。音源の1431552サンプル・49152区間のscalar/series出力to_bitsとFilter全状態も一致し、系列69音声条件は両精度で数値として全サンプル一致した。

アセンブリでは通常更新の呼出しをサンプルごとから区間ごとへ移せたが、ローカル状態は一部stackに残り、区間前後で136バイトずつコピーする。ba2b8f2との23ケース・10ブロック（seed=61076）では有意短縮0、sine-mono +10.01%、phase-mod-bell +2.47%の2条件が有意悪化し、21条件は差未検出だった。この構成は採用しない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-series-performance.png|alt=E10 envelope series performance]]

scalar update_sampleへ加えたinline(never)がインライン選択を変えた可能性も調べた。実際の測定バイナリでは通常Voiceの生成命令数とupdate_sampleの呼出し数は変化していない。さらに、この属性1行だけを除いたc5d144fを同じflags・harnessでビルドすると、4830985と.text全372992バイトが一致した（SHA256: 86ab7ef8f06a72ba1747cb3b8993f0a59fa259bcb406f9a2ea34fb57e70696a5）。この対照は実行コードが同じなので追加の時間測定を行わず、悪化をインライン有無によるものと断定しない。根拠はenvelope-series-measured-assembly.jsonとenvelope-series-default-inline-text.jsonに保存した。

## 条件付きcastの追加調査：明示ゼロ化

以前の符号付き高速castの悪化要因として、cvtsi2sdの出力レジスタに残る依存を検討した。SSE2 intrinsicでゼロ初期値を渡しても、LLVMは上位laneが使われないためゼロ化を除去する。xorpsとcvtsi2sdを明示するinline assemblyなら、Linux/Windows x86_64の両方でゼロ化が保持された。通常範囲は符号付き変換、u64上半分はsticky bitを残す縮小変換と2倍を用い、10524288値で標準castとto_bits一致した。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-cast-zero-instructions.png|alt=Conditional cast instruction sequences]]

図は通常のi64範囲で実行する静的命令数であり、速度差ではない。元の条件付きRust版の実測結果は棄却のまま保持する。このASM案は数値・命令列の調査結果として保持する。


## R29再評価：Voice 0のAHDSR実値を再利用

課題は、DetuneやSustainだけの変更でも同じAHDSRグループの時間値をすべてpow換算し直すこと。0faf609を比較元に、常に有効なVoice 0が保持する既存のAmp/Cutoff設定を借り、変更されたフィールドだけ実単位へ換算する。両グループが不変なら借用・コピーも省く。既存の所有関係を維持し、SynthesizerStateのサイズは変わらない。

初期設定の丸めには注意が必要だった。VoiceはAttackを実値10.0で初期化するが、この環境の既存の正規化値からの換算結果は10.000000000000005（3 ULP差）になる。借りた設定がDEFAULT_ENVELOPEと等しいときは、従来どおりグループ全体を既存の変換関数へ通す。これによって最初の配送の丸めを保ち、通常は次回以降に差分換算へ進む。新しいフラグやStateは追加しない。

0e90ec2はproduction正味48行増、回帰テスト28行追加、追加State・unsafe・依存0。111単体テスト・clippyに成功した。既定値／Sineの復帰、端点、変更なし、Polyphony縮小・拡大を混ぜた10万回の更新で、全32Voice×10フィールドが常に全換算する対照とto_bits一致した。正規化値−0も含めた別走査では877545回のフィールド比較で±0の符号差があったが、数値の差は0だった。数値として同じ正負0は変更判定で同一視されるためであり、先のビット一致試験の条件と区別する。

系列69音声条件、block127のstress12条件、既定AHDSRのまま32同位相Voice・3OscとMaster各+12 dB・LP2 Q10・基音一致Cutoffの15条件は、float64/float32とも数値・bitsが一致した。共振条件の基準ピーク最大値は107191.944だった。音声比較では±0の相違も0だった。

23ケース・10ブロック（seed=61077）の追加効果は、auto-phase-mod −1.01%、extra-auto-detune −2.91%、extra-auto-amp-sustain −3.46%が有意短縮し、有意悪化0、20条件は差未検出だった。saw-bassの平均+3.19%はばらつきが大きく差未検出であり、値を削除せず全統計表へ保存した。この候補を次の統合比較へ渡す。以前の異なる基点のR29結果とは独立に記録する。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-reuse-latest-performance.png|alt=R29 reuse of converted envelope parameters]]

## R24再評価：使用するテーブルだけの準備

未変調のDetune変更でADAA Bank準備が全命令の12.64%を占めたため、旧R24を発振器ごとの準備mask導入後の`8c9754d`で再評価した。候補`6e28b23`は通常波のSelectionまたはPM波のADAA Bankだけを更新し、Noiseは両方省略する。周波数キャッシュへPM有効状態を加え、切替時に必要な側を準備する。変更は1ファイル+9/−6行、OscillatorStateは856byteのまま。旧版のOptionキャッシュと異なり、最新の未準備レート0を表すtuple構成へ適用した。

未使用Bank/Selectionは古い値を保持するが、使用する直前に現在の設定へ更新される。位相・履歴・乱数・active等の生きた状態は維持する。5波形、Mod切替、Noise、Unison1〜7、Detune0〜100、Note/active切替、極端Hz/rate/NaNを含む30万sampleで、210万の出力値とliveStateを含む1530万wordがbit一致した。標準69条件・stress12条件（奇数block127）もf64/f32出力bit一致。111単体テストとClippyに成功した。

48kHz/256frame、23ケース×10block、burn-in10ms以上、cooldown5秒、seed61078、CPU0排他。結果はDetune15.90%短縮に対し、Sineが5.31%有意悪化したため見送る。残り21条件の差未検出を同等性とは扱わない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/lazy-bands-latest-performance.png|alt=R24最新比較]]

| ケース | 平均時間差 | Holm判定 |
|---|---:|---|
|sine-mono|+5.306%|有意悪化|
|saw-bass|-0.455%|差未検出|
|triangle-pluck|+0.691%|差未検出|
|square-lead|-0.334%|差未検出|
|saw-chords|-0.216%|差未検出|
|slow-pad|+0.106%|差未検出|
|three-osc-keys|+0.289%|差未検出|
|phase-mod-bell|-0.249%|差未検出|
|soft-bass|+0.170%|差未検出|
|hard-lead|+0.200%|差未検出|
|idle-pad|+0.310%|差未検出|
|auto-cutoff|+0.899%|差未検出|
|auto-resonance|+0.251%|差未検出|
|auto-drive|+0.033%|差未検出|
|auto-mix|+0.103%|差未検出|
|auto-pan|-0.110%|差未検出|
|auto-volume|+0.231%|差未検出|
|auto-width|-0.156%|差未検出|
|auto-phase-mod|+0.266%|差未検出|
|extra-auto-detune|-15.897%|有意短縮|
|extra-auto-amp-sustain|+0.051%|差未検出|
|extra-auto-osc-volume|+0.221%|差未検出|
|extra-auto-osc-tune|-1.679%|差未検出|

生データは[lazy-bands-latest-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/lazy-bands-latest-paired.json)、精度は[lazy-bands-latest-precision.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/lazy-bands-latest-precision.json)と`lazy-bands-latest-{audio,stress}/audio.json`。全統計量は統計ページR24節。完全src差分・単独差分・精度コードは再現archiveへ保存した。

## 通常音程での投機的な剰余呼出しの省略

`8c9754d`の帯域波では、ソースの`hz < rate`条件がLLVMによって剰余を先に求めた後の選択演算へ変換されていた。Detune連続変更のCallgrindでfmodが7,257,632回呼ばれたため、高周波だけの`hz % rate`を`#[cold] #[inline(never)]`の小さい純関数へ分離した。候補`b96a951`は1ファイル+8/−1行、実処理6行。追加State・依存・unsafeはない。

候補の命令列は高周波側だけhelperへ分岐する。Detuneプロファイルではfmod呼出しが0となり、プロセス全体の命令4.81%、読出し3.94%、書込み10.61%、条件分岐3.79%が減少した。これらは実時間と別のカウンターである。通常69条件とstress12条件でf64/f32出力bit一致。Nyquist以上・f64::MAX・巨大/非整数サンプルレートを含む30万sampleでは210万出力値とliveState計1530万wordがbit一致し、剰余が必要な経路も保持した。111テストとClippyに成功した。

23ケース×10block、seed61079、その他条件はR24再評価と同じ。Detuneは1.92%有意短縮したが、Sineが3.47%有意悪化したため見送る。追加再測定による結果の選別は行わない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/frequency-remainder-performance.png|alt=剰余helper比較]]

| ケース | 平均時間差 | Holm判定 |
|---|---:|---|
|sine-mono|+3.468%|有意悪化|
|saw-bass|-0.170%|差未検出|
|triangle-pluck|-0.042%|差未検出|
|square-lead|-0.296%|差未検出|
|saw-chords|-0.011%|差未検出|
|slow-pad|+0.139%|差未検出|
|three-osc-keys|-0.257%|差未検出|
|phase-mod-bell|+0.161%|差未検出|
|soft-bass|+0.354%|差未検出|
|hard-lead|-0.194%|差未検出|
|idle-pad|-0.798%|差未検出|
|auto-cutoff|-0.358%|差未検出|
|auto-resonance|+0.188%|差未検出|
|auto-drive|+0.212%|差未検出|
|auto-mix|-0.136%|差未検出|
|auto-pan|+0.218%|差未検出|
|auto-volume|+0.028%|差未検出|
|auto-width|+0.424%|差未検出|
|auto-phase-mod|-0.145%|差未検出|
|extra-auto-detune|-1.917%|有意短縮|
|extra-auto-amp-sustain|+0.362%|差未検出|
|extra-auto-osc-volume|-0.232%|差未検出|
|extra-auto-osc-tune|-0.120%|差未検出|

生データは[frequency-remainder-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/frequency-remainder-paired.json)、命令カウンターは[frequency-remainder-counters.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/frequency-remainder-counters.json)と圧縮Callgrind、機械語は`frequency-remainder-prepare-assembly.txt`。精度結果は[frequency-remainder-precision.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/frequency-remainder-precision.json)と`frequency-remainder-{audio,stress}/audio.json`。完全src差分と再現コードをarchiveへ保存した。

## Sustainだけの変更で境界再計算を省く候補

比較元`8c9754d`、候補`bc53699`。Sustain連続変更のプロファイルでEnvelopeのrefresh_valueが10.58%、set_inputが8.71%、ceilが1.44%を占めたため、時間・rate・peakが変わらず段の残りが2sample以上の場合に、値だけを生成時へ遅延再計算する候補を検証した。既存pendingの1bitを利用し、Stateは136byteのまま。本体純増43行と46行の回帰テストを追加した。

設定時にcurrentは書き換えず、同位置Note Onの開始値を保持する。値の評価は従来の絶対時刻式を共用し、Release開始値も現在のSustainで再評価する。他設定・段境界・Note通知が重なる場合は全再準備する。Sustain更新後に同じ位置で時間設定も変わった場合は、値更新をNote Offとして解釈しない。

7レート×6条件×80,000sample＝336万sampleで、出力・19wordのliveStateを生成直後と更新後に照合してbit一致。peakに±0を交える別336万sampleでも一致した。無効入力中にだけ残る候補専用のVALUE bitは状態比較から除いている。標準69条件・stress12条件のf64/f32出力はbit一致、112テストとClippyに成功した。

23ケース×10block、seed61080、48kHz/256frame、burn-in10ms以上、cooldown5秒、CPU0排他。対象のSustainが9.78%、Sineが4.06%有意悪化したため見送る。有意短縮は0ケース、他21ケースは差未検出。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-sustain-performance.png|alt=Sustain候補の実時間]]

| ケース | 平均時間差 | Holm判定 |
|---|---:|---|
|sine-mono|+4.056%|有意悪化|
|saw-bass|-0.162%|差未検出|
|triangle-pluck|-0.379%|差未検出|
|square-lead|-0.244%|差未検出|
|saw-chords|-0.330%|差未検出|
|slow-pad|-0.112%|差未検出|
|three-osc-keys|-0.036%|差未検出|
|phase-mod-bell|-0.079%|差未検出|
|soft-bass|+0.584%|差未検出|
|hard-lead|-0.557%|差未検出|
|idle-pad|+0.016%|差未検出|
|auto-cutoff|-0.044%|差未検出|
|auto-resonance|+0.053%|差未検出|
|auto-drive|+0.465%|差未検出|
|auto-mix|+0.459%|差未検出|
|auto-pan|+0.451%|差未検出|
|auto-volume|+0.143%|差未検出|
|auto-width|-0.107%|差未検出|
|auto-phase-mod|+0.217%|差未検出|
|extra-auto-detune|+1.814%|差未検出|
|extra-auto-amp-sustain|+9.779%|有意悪化|
|extra-auto-osc-volume|-0.105%|差未検出|
|extra-auto-osc-tune|+0.150%|差未検出|

同じSustain条件のCallgrindでは総命令2.44%、書込み10.75%が減った一方、set_inputの命令が345,607,224→499,983,760（44.7%増）となり、モデル上の分岐誤予測が39.93%増えた。境界計算を省くための入力照合とpending分岐にも費用があり、総命令の減少だけでは実時間改善を判断できない。誤予測はシミュレーターの値であり、実CPUの誤予測件数を測定した結果ではない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-sustain-profile.png|alt=Sustain候補の命令カウンター]]

生データは[envelope-sustain-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-sustain-paired.json)、全統計量は統計ページ。同条件の命令・関数内訳は[envelope-sustain-profile.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/envelope-sustain-profile.json)と前後の圧縮Callgrind。精度は`envelope-sustain-{precision,zero-precision}.json`と通常/stressのaudio.json。再現archiveへ完全src差分、最小差分、精度・図生成コードを保存した。

## Voiceの定常系列を同じ段別処理へ統一する対照

比較元`8c9754d`、候補`d6b0340`。Voiceの系列生成では最初の1sampleを通常経路で処理した後、PM時だけ発振器ごとの段別系列処理を使い、非PMでは1sample処理を繰り返していた。この分岐と非PMの繰返しを除き、全て同じ既存pipelineへ送る最小対照を検証した。Voice1ファイル+1/−9行、Stateと演算式は同じ。

標準69条件とstress12条件でf64/f32出力bit一致。既存の143万frame・49,152区間（0/1/2/7/31/32/33/127frame）でも出力とFilter状態がbit一致した。さらにgain=0/復帰、Noise、0/負値/Inf/NaNのサンプルレートを追加し、全VoiceのFilter積分器/係数、3Oscの位相/ADAA履歴/位相RNG/NoiseRNG、両Envelope、cutoff cache、input flagsを比較した別の143万frameもbit一致。111テストとClippyに成功した。

23ケース×10block、seed61081、48kHz/256frame、burn-in10ms以上、cooldown5秒、CPU0排他。Square9.76%、Hard9.56%、Soft1.08%、Pad0.42%が有意短縮した一方、Sine6.61%、Triangle14.98%が有意悪化したため全適用を見送る。その他17ケースは差未検出。コードを8行減らして系列へ統一できても、処理の組合せによって性能が変わり、全設定の改善にはならなかった。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/pipeline-all-performance.png|alt=全系列統一の比較]]

| ケース | 平均時間差 | Holm判定 |
|---|---:|---|
|sine-mono|+6.605%|有意悪化|
|saw-bass|-0.273%|差未検出|
|triangle-pluck|+14.979%|有意悪化|
|square-lead|-9.759%|有意短縮|
|saw-chords|+0.811%|差未検出|
|slow-pad|-0.424%|有意短縮|
|three-osc-keys|+0.676%|差未検出|
|phase-mod-bell|-0.483%|差未検出|
|soft-bass|-1.084%|有意短縮|
|hard-lead|-9.558%|有意短縮|
|idle-pad|+4.545%|差未検出|
|auto-cutoff|+0.173%|差未検出|
|auto-resonance|-6.000%|差未検出|
|auto-drive|-0.169%|差未検出|
|auto-mix|+0.145%|差未検出|
|auto-pan|-0.127%|差未検出|
|auto-volume|+0.021%|差未検出|
|auto-width|+0.734%|差未検出|
|auto-phase-mod|+0.583%|差未検出|
|extra-auto-detune|-0.349%|差未検出|
|extra-auto-amp-sustain|-0.218%|差未検出|
|extra-auto-osc-volume|-0.029%|差未検出|
|extra-auto-osc-tune|+0.048%|差未検出|

生データは[pipeline-all-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/pipeline-all-paired.json)、全統計量は統計ページ。精度は[pipeline-all-precision.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/pipeline-all-precision.json)、[pipeline-all-live-precision.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/pipeline-all-live-precision.json)、`pipeline-all-{audio,stress}/audio.json`。src差分、固定fixtureと追加State比較コードを再現archiveへ保存した。

## PMまたは実Unison数を条件とする系列選択

比較元`693ab23`、候補`218f3ef`。全系列統一では軽い単音に準備費用が増えたため、既存PM条件へ「Osc1の実Unison数が2以上」を1行だけ加える対照を検証した。Detune=0で実Unison数が1になる場合は従来経路を保つ。State・演算式は同じ。

標準23条件と、Sine/Triangle/Square/Saw × Unison2/3/7 × Poly1/4 × FilterNone/LP2の48条件を、測定前に別familyとして固定した。追加条件はDetune9cent、Width60%、Mod0、Cutoff4800cent、Q1、Amount0。Poly1は既存Mono演奏、Poly4はChord演奏で、AHDSR10/0/120/0.7/100、Master−6dB、PhaseZero、Osc2/3消音。Polyphonyと演奏内容を組にした通常利用条件であり、Polyphony単体の効果を分離する設計ではない。

両familyとも10block、48kHz/256frame、burn-in10ms以上、4秒分生成、cooldown5秒、CPU0排他。順序seedは標準61082、追加61083。Holm補正は23条件と48条件へ独立して適用した。

標準は3条件が有意短縮、2条件が有意悪化、18条件は差未検出。SquareとHardは約9.7%短縮したが、Saw chordsは1.41%、Mod automationは0.37%悪化した。追加48条件は12短縮・28悪化・8差未検出。Sineは全12条件で1.57〜12.62%悪化し、帯域波のUnison2/3+LP2は2.09〜12.38%短縮した一方、Unison7やFilterNoneで悪化が多かった。仕事量だけの選択でも一貫した改善にならず、この候補を見送る。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/pipeline-unison-performance.png|alt=標準23条件の系列選択]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/pipeline-unison-matrix-performance.png|alt=事前固定した全48条件]]

標準69音声条件（23×3rate）、stress12条件（block127）、追加48条件（48kHz/4秒）でf64/f32出力bit一致。143万frame/49,152区間のscalar/series比較でも出力とliveStateがbit一致した。gain0/復帰、Noise、各位相モード、Filter切替、PM切替、停止/再開、無効rate、44100.5Hz、0/1/2/7/31/32/33/127frameを含み、全VoiceのFilter、3Oscの位相/ADAA/両RNG、両Envelope、cutoff cache、input flagsを照合した。112テストとClippyに成功した。

### 標準23条件

| ケース | 平均時間差 | Holm判定 |
|---|---:|---|
|sine-mono|-2.617%|有意短縮|
|saw-bass|+0.240%|差未検出|
|triangle-pluck|+0.154%|差未検出|
|square-lead|-9.668%|有意短縮|
|saw-chords|+1.413%|有意悪化|
|slow-pad|+0.087%|差未検出|
|three-osc-keys|+0.007%|差未検出|
|phase-mod-bell|+0.036%|差未検出|
|soft-bass|-0.203%|差未検出|
|hard-lead|-9.657%|有意短縮|
|idle-pad|+0.134%|差未検出|
|auto-cutoff|+0.254%|差未検出|
|auto-resonance|-0.113%|差未検出|
|auto-drive|-0.373%|差未検出|
|auto-mix|+0.447%|差未検出|
|auto-pan|-0.463%|差未検出|
|auto-volume|-0.181%|差未検出|
|auto-width|-0.238%|差未検出|
|auto-phase-mod|+0.370%|有意悪化|
|extra-auto-detune|+0.125%|差未検出|
|extra-auto-amp-sustain|+0.392%|差未検出|
|extra-auto-osc-volume|+0.257%|差未検出|
|extra-auto-osc-tune|-0.136%|差未検出|

### 追加48条件

| ケース | 平均時間差 | Holm判定 |
|---|---:|---|
|unison-sine-u2-p1-none|+11.039%|有意悪化|
|unison-sine-u2-p1-lp2|+1.567%|有意悪化|
|unison-sine-u2-p4-none|+10.974%|有意悪化|
|unison-sine-u2-p4-lp2|+2.595%|有意悪化|
|unison-sine-u3-p1-none|+12.015%|有意悪化|
|unison-sine-u3-p1-lp2|+4.416%|有意悪化|
|unison-sine-u3-p4-none|+12.622%|有意悪化|
|unison-sine-u3-p4-lp2|+4.659%|有意悪化|
|unison-sine-u7-p1-none|+4.736%|有意悪化|
|unison-sine-u7-p1-lp2|+5.543%|有意悪化|
|unison-sine-u7-p4-none|+4.263%|有意悪化|
|unison-sine-u7-p4-lp2|+6.761%|有意悪化|
|unison-triangle-u2-p1-none|+5.316%|有意悪化|
|unison-triangle-u2-p1-lp2|-9.496%|有意短縮|
|unison-triangle-u2-p4-none|+3.596%|差未検出|
|unison-triangle-u2-p4-lp2|-7.766%|有意短縮|
|unison-triangle-u3-p1-none|+3.411%|有意悪化|
|unison-triangle-u3-p1-lp2|-5.809%|有意短縮|
|unison-triangle-u3-p4-none|+1.634%|有意悪化|
|unison-triangle-u3-p4-lp2|-2.092%|有意短縮|
|unison-triangle-u7-p1-none|+3.731%|有意悪化|
|unison-triangle-u7-p1-lp2|-0.065%|差未検出|
|unison-triangle-u7-p4-none|+2.590%|有意悪化|
|unison-triangle-u7-p4-lp2|+1.888%|有意悪化|
|unison-square-u2-p1-none|+5.396%|有意悪化|
|unison-square-u2-p1-lp2|-12.375%|有意短縮|
|unison-square-u2-p4-none|+5.044%|有意悪化|
|unison-square-u2-p4-lp2|-7.181%|有意短縮|
|unison-square-u3-p1-none|+2.333%|有意悪化|
|unison-square-u3-p1-lp2|-5.368%|有意短縮|
|unison-square-u3-p4-none|+0.558%|差未検出|
|unison-square-u3-p4-lp2|-2.200%|有意短縮|
|unison-square-u7-p1-none|+3.586%|有意悪化|
|unison-square-u7-p1-lp2|-0.299%|差未検出|
|unison-square-u7-p4-none|+2.661%|有意悪化|
|unison-square-u7-p4-lp2|+1.790%|有意悪化|
|unison-saw-u2-p1-none|+4.806%|有意悪化|
|unison-saw-u2-p1-lp2|-9.868%|有意短縮|
|unison-saw-u2-p4-none|-1.838%|差未検出|
|unison-saw-u2-p4-lp2|-8.577%|有意短縮|
|unison-saw-u3-p1-none|+0.336%|差未検出|
|unison-saw-u3-p1-lp2|-7.061%|有意短縮|
|unison-saw-u3-p4-none|-0.561%|差未検出|
|unison-saw-u3-p4-lp2|-3.433%|有意短縮|
|unison-saw-u7-p1-none|+2.079%|有意悪化|
|unison-saw-u7-p1-lp2|-0.442%|差未検出|
|unison-saw-u7-p4-none|+2.084%|有意悪化|
|unison-saw-u7-p4-lp2|+1.153%|有意悪化|

生データは[pipeline-unison-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/pipeline-unison-paired.json)と[pipeline-unison-matrix-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/pipeline-unison-matrix-paired.json)、全統計量は統計ページ。事前条件は[unison-workload-plan.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/unison-workload-plan.json)、固定fixtureは`unison-workload-standard.rs`。精度は[pipeline-unison-live-precision.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/pipeline-unison-live-precision.json)と3種類の音声比較JSON。最小差分・完全src差分・fixture・図生成コードを再現archiveへ保存した。

## 外側の処理区間を16・64sampleに変更する対照

比較元`ff680ff`（32sample）、16版`8d20afd`、64版`0365d80`。Synthの系列chunk/一時配列と、VST出力側作業配列を同じ長さへ変更した。各候補は2ファイルの定数7箇所の置換だけ。Voice内部のPM用32sample配列、Polyphony上限32、Clipper切替fade32sampleは同じ。

区間先頭の通常生成では入力を照合・準備するため、外側区間が長いほどその回数を減らせる一方、一時領域が増える。計数専用の一時コピーで、音源準備2秒後の測定相当4秒区間を確認した。数えたプログラムは実時間測定に使用していない。

| ケース | 16sampleの通常入口回数 | 32sample | 64sample |
|---|---:|---:|---:|
|sine-mono|12,000|6,000|3,000|
|phase-mod-bell|48,000|24,000|12,064|
|saw-chords|96,000|48,000|24,016|
|soft-bass|12,000|6,000|3,016|
|auto-cutoff|1,536,000|1,536,000|1,536,000|
|idle-pad|0|0|0|

23条件×10block、seed61084/61085、48kHz/256frame、4秒分生成、burn-in10ms以上、cooldown5秒、CPU0排他で、16/64をそれぞれ32と比較した。16版はSaw chords0.79%、PM7.76%が有意悪化し、有意改善0のため見送る。64版はSaw chords0.53%、Pad0.98%、idle3.48%が有意短縮し、有意悪化0だった。

ソースを変えず64版を独立20block（seed61086）で確認した結果、同じ3条件とHardが有意短縮した。Saw chords0.77%、Pad0.81%、Hard0.66%、idle3.53%、残り19条件は差未検出で、有意悪化0。全観測を残し、10blockと20blockを別々に報告する。Windowsで追加確認する候補とした。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/chunk-size-performance.png|alt=16/64sampleの初回比較]]

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/chunk64-confirmation-performance.png|alt=64sampleの独立20block確認]]

両候補とも標準69条件と元の系列境界9条件でf64/f32出力bit一致。さらに0/1/2/7/15/16/17/31/32/33/63/64/65/127sample区間を含む9条件でもbit一致した。112テストとClippyに成功した。

Windows MSVCの最適化DLLから5関数の完全な命令列とunwind情報を抽出し、stack予約量を確認した。各関数は表の予約量に加えて8レジスター64byteをpushする。これら5関数に`__chkstk`はない。これは関数ごとの量であり、呼出し全体の最大stack使用量を表す値ではない。

[[logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/chunk-size-windows-stack.png|alt=Windows関数別stack]]

| 関数 | 16sample | 32sample | 64sample |
|---|---:|---:|---:|
|synth::generate_samples|968|1768|3304|
|voice::generate_samples|552|552|552|
|voice::generate_pipeline_samples|1656|1656|1656|
|plugin::generate_samples|536|808|1320|
|plugin::process|3928|3928|3928|

共有cargo targetを異なるcheckoutから使った際に、候補ソースのmtimeが比較元ビルドより古いと既存成果物を再利用する例を検出した。Windows各版はsrc/lib.rsのmtimeを更新して実際のCompilingを確認し、DLL SHAと命令列のchunk定数を照合した。独自性能runnerと音声比較は固定ソースを一時コピーしてrustcでビルドする。

Windowsの実VST3 DLLでは19条件×10blockでPad0.49%が有意短縮したが、Drive1.24%、Mix0.95%が有意悪化した。続いて他の重い処理を停止した20block確認でも改善0、Sine3.38%（Holm p=0.00423）、Mix1.05%（p=0.00001296）が有意悪化したため64版も見送り、最終実装は32sampleを維持する。全観測を保持し、悪化条件や外れ値を削除していない。

WindowsではVST側の作業配列が`plugin::generate_samples`へインライン展開され、automationの1sample経路を使う場合にも関数入口のstack予約量が808→1320byteになる。stack/spill配置や命令配置の変化が悪化へ寄与する可能性はあるが、原因を分離した実測ではなく静的な所見に基づく推測である。

生データは[chunk16-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/chunk16-paired.json)、[chunk64-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/chunk64-paired.json)、[chunk64-confirmation-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/chunk64-confirmation-paired.json)。全統計量は統計ページ、事前条件は[chunk-size-plan.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/chunk-size-plan.json)。[chunk-prepare-counts.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/chunk-prepare-counts.json)に全23条件の呼出し数、[chunk-size-validation.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/E1-E2-envelope/chunk-size-validation.json)と各音声JSONに精度、`chunk{16,32,64}-windows-assembly.{json,txt}`にDLLハッシュ/stack/命令列を保存した。最小差分、完全src差分、追加境界fixture、抽出・計数・図生成コードは再現archiveに含める。

### 16sample・10block

| ケース | 平均時間差 | Holm判定 |
|---|---:|---|
|sine-mono|-6.236%|差未検出|
|saw-bass|-0.876%|差未検出|
|triangle-pluck|-0.225%|差未検出|
|square-lead|+0.149%|差未検出|
|saw-chords|+0.787%|有意悪化|
|slow-pad|+0.158%|差未検出|
|three-osc-keys|-0.146%|差未検出|
|phase-mod-bell|+7.758%|有意悪化|
|soft-bass|+0.764%|差未検出|
|hard-lead|+0.911%|差未検出|
|idle-pad|+0.270%|差未検出|
|auto-cutoff|-0.436%|差未検出|
|auto-resonance|-0.203%|差未検出|
|auto-drive|-0.244%|差未検出|
|auto-mix|-0.014%|差未検出|
|auto-pan|-0.478%|差未検出|
|auto-volume|-0.080%|差未検出|
|auto-width|+0.090%|差未検出|
|auto-phase-mod|+0.113%|差未検出|
|extra-auto-detune|+0.233%|差未検出|
|extra-auto-amp-sustain|+0.087%|差未検出|
|extra-auto-osc-volume|+0.513%|差未検出|
|extra-auto-osc-tune|-0.694%|差未検出|

### 64sample・10block

| ケース | 平均時間差 | Holm判定 |
|---|---:|---|
|sine-mono|+0.831%|差未検出|
|saw-bass|-0.302%|差未検出|
|triangle-pluck|-0.112%|差未検出|
|square-lead|-0.735%|差未検出|
|saw-chords|-0.527%|有意短縮|
|slow-pad|-0.981%|有意短縮|
|three-osc-keys|+0.047%|差未検出|
|phase-mod-bell|-0.636%|差未検出|
|soft-bass|-0.550%|差未検出|
|hard-lead|-0.673%|差未検出|
|idle-pad|-3.484%|有意短縮|
|auto-cutoff|-0.291%|差未検出|
|auto-resonance|+0.562%|差未検出|
|auto-drive|+0.157%|差未検出|
|auto-mix|-0.077%|差未検出|
|auto-pan|+0.305%|差未検出|
|auto-volume|+0.402%|差未検出|
|auto-width|-0.263%|差未検出|
|auto-phase-mod|+0.059%|差未検出|
|extra-auto-detune|+0.699%|差未検出|
|extra-auto-amp-sustain|+0.118%|差未検出|
|extra-auto-osc-volume|+0.071%|差未検出|
|extra-auto-osc-tune|-0.694%|差未検出|

### 64sample・20block確認

| ケース | 平均時間差 | Holm判定 |
|---|---:|---|
|sine-mono|+0.107%|差未検出|
|saw-bass|+0.945%|差未検出|
|triangle-pluck|-0.193%|差未検出|
|square-lead|-0.696%|差未検出|
|saw-chords|-0.774%|有意短縮|
|slow-pad|-0.808%|有意短縮|
|three-osc-keys|-1.659%|差未検出|
|phase-mod-bell|-0.286%|差未検出|
|soft-bass|-0.614%|差未検出|
|hard-lead|-0.658%|有意短縮|
|idle-pad|-3.530%|有意短縮|
|auto-cutoff|+0.118%|差未検出|
|auto-resonance|-0.265%|差未検出|
|auto-drive|+0.051%|差未検出|
|auto-mix|+0.027%|差未検出|
|auto-pan|-0.279%|差未検出|
|auto-volume|-0.425%|差未検出|
|auto-width|-0.028%|差未検出|
|auto-phase-mod|-0.085%|差未検出|
|extra-auto-detune|-0.142%|差未検出|
|extra-auto-amp-sustain|-0.593%|差未検出|
|extra-auto-osc-volume|+0.082%|差未検出|
|extra-auto-osc-tune|-0.079%|差未検出|
