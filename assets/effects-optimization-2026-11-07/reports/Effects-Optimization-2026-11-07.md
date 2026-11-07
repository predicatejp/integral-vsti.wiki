# 8種類のエフェクタ試作の最適化比較

[独立試作とパラメータ](Effect-Prototypes-2026-11-06)を基準に、音声誤差を許容範囲に保ちながら計算を削減する方法を比較した。エフェクトは全Voice合成後、Master Volume前に置く。

調査枠は2026-11-07 08:27〜14:27 JSTの6時間。比較対象は各draft PRの調査開始時点であり、エフェクトを持たない`main`との差を最適化率として扱わない。

## 採用結果

CompressorとLimiterの最適化を採用した。48 kHzの単体固定Onでは平均処理時間がそれぞれ26.48%、10.33%短縮した。音源全体のSaw chords Onでは2.32%、0.73%短縮した。採用した2種類の全102条件には、事前指定した対応t検定＋Holm補正で有意な悪化がなく、符号反転の感度分析でも有意な悪化を検出しなかった。有意差がないことを同等性の証明とはしない。

Reverb・Chorus・Phaserの最終候補は一部条件の有意な悪化により採用しない。Delay・EQ・Flangerも先行探索での悪化または改善の不確かさから元draftを維持する。下の表と図は不採用候補も含む測定結果であり、配布ZIPへ適用した改善一覧とは区別する。

公開ソースの変更量は調査開始時の各draftに対して、Compressorが追加40行・削除3行、Limiterが追加69行・削除24行、合計追加109行・削除27行（回帰試験を含む）。実行時の依存関係の追加はない。全8種類の公開commitと試聴ZIPは末尾の一覧で示す。

## 個別記録

- [Delay](Effects-Optimization-Delay-2026-11-07)
- [Reverb](Effects-Optimization-Reverb-2026-11-07)
- [Chorus](Effects-Optimization-Chorus-2026-11-07)
- [Flanger](Effects-Optimization-Flanger-2026-11-07)
- [Phaser](Effects-Optimization-Phaser-2026-11-07)
- [EQ](Effects-Optimization-EQ-2026-11-07)
- [Compressor](Effects-Optimization-Compressor-2026-11-07)
- [Limiter](Effects-Optimization-Limiter-2026-11-07)
- [共通のパラメータ配送・インライン化](Effects-Optimization-Shared-2026-11-07)
- [第2回の候補比較と全統計](Effects-Optimization-Round2-2026-11-07)

<!-- GENERATED:final-results:BEGIN -->
## 最終候補の測定結果（不採用を含む）

元draftに対する最終候補を425条件×16対応ブロックで再測定した。Holm補正後は短縮105条件、差を検出せず314条件、増加6条件。音源全体とエフェクト単体を分けて示す。

| エフェクト | 単体固定On、元 → 測定候補 ns/frame | 音源全体Saw chords On、元 → 測定候補 ns/frame | 最悪誤差RMS比 |
| --- | ---: | ---: | ---: |
| [Delay](Effects-Optimization-Delay-2026-11-07) | 元draft維持・A/A対照 | 元draft維持・A/A対照 | 波形一致 |
| [Reverb](Effects-Optimization-Reverb-2026-11-07) | 10.253 → 6.728 (-34.38%) | 197.768 → 194.209 (-1.80%) | -252.63 dB |
| [Chorus](Effects-Optimization-Chorus-2026-11-07) | 7.110 → 6.523 (-8.25%) | 193.045 → 192.475 (-0.30%) | -272.48 dB |
| [Flanger](Effects-Optimization-Flanger-2026-11-07) | 元draft維持・A/A対照 | 元draft維持・A/A対照 | 波形一致 |
| [Phaser](Effects-Optimization-Phaser-2026-11-07) | 10.272 → 9.921 (-3.42%) | 197.995 → 197.297 (-0.35%) | -275.24 dB |
| [EQ](Effects-Optimization-EQ-2026-11-07) | 元draft維持・A/A対照 | 元draft維持・A/A対照 | 波形一致 |
| [Compressor](Effects-Optimization-Compressor-2026-11-07) | 16.279 → 11.968 (-26.48%) | 204.031 → 199.295 (-2.32%) | -312.92 dB |
| [Limiter](Effects-Optimization-Limiter-2026-11-07) | 7.927 → 7.108 (-10.33%) | 196.801 → 195.363 (-0.73%) | -276.11 dB |

Delay・EQ・Flangerは元draftを維持し、同一バイナリを新旧ラベルで実行するA/A対照とした。これらの時間差は実装の改善・悪化として扱わない。採用候補の性能差と対照測定を分けて読む。
![Final component costs](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round4/figures/unit-fixed.png)

![Final standard On cases](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round4/figures/standard-on-heatmap.png)

![Final standard Off cases](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round4/figures/standard-off-heatmap.png)

### 増加した全条件

| 条件 | 元 ns/frame | 最終 ns/frame | 対応差 ns/frame | 変化率 | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: |
| `standard/reverb/48000/off/sine-mono` | 13.072 | 14.440 | +1.368 | +10.46% | 5.45e-07 |
| `standard/reverb/48000/off/square-lead` | 33.300 | 33.438 | +0.138 | +0.41% | 0.00166 |
| `standard/reverb/48000/off/hard-lead` | 36.149 | 36.276 | +0.128 | +0.35% | 0.00675 |
| `standard/chorus/48000/on/sine-mono` | 18.688 | 19.473 | +0.785 | +4.20% | 2.57e-05 |
| `standard/phaser/48000/off/triangle-pluck` | 55.587 | 55.771 | +0.184 | +0.33% | 0.00037 |
| `standard/phaser/48000/off/phase-mod-bell` | 77.914 | 78.388 | +0.475 | +0.61% | 1.24e-05 |

[最終全統計](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round4/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round4/formal/measurements.csv) · [実行順序と計画](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round4/formal/plan.json) · [音声照合](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round4/audio-audit.json)

<!-- GENERATED:final-results:END -->


## 判定方法

一般音声は参照波形のRMSに対する誤差RMSが−80 dB以下であることを要求し、最大絶対誤差も記録した。参照が無音なら相対値を使わず無音を確認する。バイパス、遅延、イベント時刻、reset、Limiter上限は音声誤差とは別の契約として検証した。新旧へ同じ入力・操作列を与え、レート、極端な設定、連続操作、急変、長い尾部を含めた。

探索は独立候補の比較に使い、採否には通常演奏を含む別の測定を行った。少ない命令、f32、inline指定のいずれも、実行時間を自動的に短縮するとは扱わない。悪化条件を別条件の改善率で相殺せず、式・データ配置・コード量の変化を併せて判断する。

### 初回の正式比較

425条件を各20ブロック、計17,000実行で比較した。各ブロック内の全条件×新旧を無作為な順序へ並べ、seedと全順序を測定前に固定した。Intel Core i9-14900KのCPU 2に固定し、他の計測・コンパイルを止めた。ブロック間は5秒空け、各実行で実時間100 ms以上、かつ初期化・2秒相当の音源準備・4秒相当の生成を最低1周処理してから測定した。時間の単位はns／ステレオ1フレーム。

| 対象 | 条件数 | 内容 |
| --- | ---: | --- |
| 音源全体、48 kHz | 330 | 元の標準19演奏×Off/On×8種、追加FX操作26条件 |
| 音源全体、96 kHz | 50 | Sawコード・Slow pad・位相変調ベル×8種、追加FX操作26条件 |
| 音源全体、44.1 kHz | 24 | 同じ3演奏×8種 |
| Delay同期比較、48 kHz | 4 | Free/Sync、固定/時間変更。固定時は250 msと120 BPM・1/8 |
| コンポーネント単体、48 kHz | 17 | 各Off/固定On、DelayはFreeとSyncを分ける |

音源全体の標準演奏は元のMaster=−6 dBを維持する。単体と同期比較は元の試作比較に使ったMaster=0 dBのコード進行を共通入力とする。この2種類の時間を混ぜて平均しない。すべての正式条件は計時前に出力波形の照合を通した。

### 統計

同じブロック内の新旧を対応付け、各ケースの平均・標本SD・中央値・最小・最大と、対応差の統計量を残した。両側の対応t検定、自由度、p値、差の95%信頼区間を計算し、選択した425比較全体へHolm補正（有意水準5%）を適用した。図の95%区間はpointwiseで、Holm補正後の判定とは区別する。 百分率図の点と区間は、対応差とその95%信頼区間を変更前の観測平均で割った値として表示する。

クールタイムと無作為化は偏りを減らす操作であり、独立性の証明とはしない。差のShapiro–Wilk診断とラグ1相関も保存し、有意差がない結果を同等性の証明には使わない。ケース・ブロック数・seedは測定前に固定し、途中の検定による打切り、外れ値の除去、都合の良い旧測定値の流用は行わない。

対応t検定と信頼区間は[SciPy公式仕様](https://docs.scipy.org/doc/scipy/reference/generated/scipy.stats.ttest_rel.html)、対応を保つ置換検定は[SciPy公式仕様](https://docs.scipy.org/doc/scipy/reference/generated/scipy.stats.permutation_test.html)、Holmの位置付けは[statsmodelsの多重検定資料](https://www.statsmodels.org/stable/generated/statsmodels.stats.multitest.multipletests.html)を参照した。検証環境はSciPy 1.17.1、NumPy 2.4.6、Matplotlib 3.10.8。

第2回の正式425条件では、一次の対応t検定＋Holm補正が短縮183・差未検出222・増加20条件、符号反転の感度分析＋Holm補正が短縮191・差未検出212・増加22条件だった。両判定の分類が一致しない条件は20件あり、一次判定を維持して感度分析を併記する。全生値からの独立再計算と判定の対応は[第2回の独立レビュー](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/reports/round2-independent-review.md)に記録した。

最終比較は16対応ブロック、13,600実行で完了した。一次判定は短縮105・差未検出314・増加6条件。全65,536通りの対応差の符号反転を列挙した感度分析では短縮115・差未検出301・増加9条件だった。一次判定は置き換えず、追加で悪化が検出された3条件も不採用のChorus・Phaserに含まれる。[感度分析の全数値](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round4/formal/permutation-sensitivity.json)。[生値からの独立再計算](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/reports/round4-independent-review.md)で、全統計量・実行順序・クールタイム・burn-inを照合した。

## 初回比較で判明した改善と悪化

最初の候補をそのまま最終案にはしなかった。425条件中167条件で短縮、22条件で増加が検出され、236条件は有意差を検出しなかった。特にOffの単音ではReverb +10.40%、Chorus +9.85%、Limiter +7.93%だった。OffではエフェクトDSPを実行しないため、これらをアルゴリズムの処理量だけで説明せず、音源Stateの配置と生成コードを切り分けた。

![初回のOff条件](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round1/figures/standard-off-heatmap.png)

単体の固定OnではReverb約32%、EQ・Compressor約43%の短縮があった。これらはエフェクト単体の数値であり、音源全体のCPU負荷低減率とは区別する。

![初回の単体固定条件](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round1/figures/unit-fixed.png)

### 悪化を検出した全条件

| 条件 | 元の平均 ns/frame | 初回候補の平均 | 対応差 ns/frame | 変化率 | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: |
| `standard/delay/48000/fx/auto-feedback` | 244.667 | 248.746 | +4.079 | +1.667% | 9.91e-06 |
| `standard/delay/96000/fx/auto-mix` | 245.986 | 249.627 | +3.641 | +1.480% | 5.74e-09 |
| `standard/reverb/48000/off/sine-mono` | 12.937 | 14.283 | +1.346 | +10.401% | 1.84e-13 |
| `standard/reverb/48000/off/triangle-pluck` | 55.649 | 55.872 | +0.223 | +0.401% | 0.00109 |
| `standard/reverb/48000/off/square-lead` | 33.318 | 33.625 | +0.307 | +0.921% | 7.94e-10 |
| `standard/reverb/48000/off/saw-chords` | 187.295 | 187.902 | +0.607 | +0.324% | 0.000413 |
| `standard/reverb/48000/off/slow-pad` | 280.953 | 282.091 | +1.138 | +0.405% | 2.21e-07 |
| `standard/reverb/48000/off/hard-lead` | 36.174 | 36.388 | +0.214 | +0.591% | 0.00552 |
| `standard/reverb/48000/off/idle-pad` | 0.785 | 0.965 | +0.180 | +22.892% | 5.15e-10 |
| `standard/chorus/48000/off/sine-mono` | 13.085 | 14.374 | +1.289 | +9.848% | 2.09e-09 |
| `standard/chorus/48000/off/saw-chords` | 187.158 | 187.698 | +0.541 | +0.289% | 6.1e-05 |
| `standard/chorus/48000/on/sine-mono` | 18.721 | 19.011 | +0.290 | +1.548% | 0.01 |
| `standard/flanger/48000/off/phase-mod-bell` | 77.905 | 78.451 | +0.546 | +0.700% | 3.39e-08 |
| `standard/flanger/48000/off/auto-phase-mod` | 156.068 | 157.272 | +1.205 | +0.772% | 0.00119 |
| `standard/flanger/44100/on/phase-mod-bell` | 81.690 | 82.406 | +0.716 | +0.876% | 6.1e-08 |
| `standard/phaser/48000/off/phase-mod-bell` | 77.883 | 78.538 | +0.656 | +0.842% | 4.18e-07 |
| `standard/phaser/48000/off/auto-mix` | 456.689 | 459.553 | +2.863 | +0.627% | 1.63e-07 |
| `standard/phaser/48000/off/auto-volume` | 234.777 | 235.828 | +1.051 | +0.448% | 0.0143 |
| `standard/eq/48000/off/phase-mod-bell` | 77.938 | 78.256 | +0.318 | +0.408% | 2.49e-05 |
| `standard/compressor/48000/on/idle-pad` | 4.158 | 4.249 | +0.091 | +2.183% | 6.17e-08 |
| `standard/limiter/48000/off/sine-mono` | 19.137 | 20.654 | +1.518 | +7.931% | 1.76e-12 |
| `standard/limiter/48000/on/sine-mono` | 19.367 | 20.897 | +1.530 | +7.902% | 6.83e-16 |

### 非正規性に対する感度分析

対応差のShapiro–Wilk検定は305/425条件でp<0.05、ラグ1相関の絶対値が0.5を超えたのは5条件だった。20ブロックのt検定だけに結論を依存させないため、対応を維持した符号反転置換検定を131,071回、固定seedで追加した。これは元の一次判定を都合よく置き換えるための検定ではない。

置換検定でも425条件全体にHolm補正を適用すると、短縮176・差を検出せず223・増加26条件となった。一次判定で増加した22条件はすべて増加のままだった。追加4条件も記録し、悪化の確認対象へ含めた。無作為化とクールタイムは温度・順序の偏りを減らすが、CPUの長時間変動を消す保証ではない。配置や式を探索データで選んだ後は、独立した固定計画で元draftと再比較する。

[初回の全統計](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round1/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round1/formal/measurements.csv) · [感度分析](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/round1/formal/permutation-sensitivity.json)


<!-- GENERATED:artifacts:BEGIN -->
## 更新したdraft PRと試聴ZIP

各ZIPは同名のVST3バンドルなので、試作ごとに差し替えて使用する。全Voice合成後・Master前に選んだエフェクトを配置し、右側パネルに全設定を表示する。

| 試作 | draft PR（base: main） | Windows x86_64 | commit |
| --- | --- | --- | --- |
| [Delay](Effects-Optimization-Delay-2026-11-07) | [#71](https://github.com/predicatejp/sample-vsti/pull/71) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr71-de8708e21f2f138f10826a200f1f60a028b159ad.zip) | `de8708e21f2f` |
| [Reverb](Effects-Optimization-Reverb-2026-11-07) | [#72](https://github.com/predicatejp/sample-vsti/pull/72) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr72-9d68a552eb56928dc6533c0db68ff21ca866c54d.zip) | `9d68a552eb56` |
| [Chorus](Effects-Optimization-Chorus-2026-11-07) | [#74](https://github.com/predicatejp/sample-vsti/pull/74) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr74-4d41f278ac8f74e954b87c836ba86e47e8cc7ed5.zip) | `4d41f278ac8f` |
| [Flanger](Effects-Optimization-Flanger-2026-11-07) | [#75](https://github.com/predicatejp/sample-vsti/pull/75) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr75-a4aa3ead8f1e095fea73a246b6d4e909153adea6.zip) | `a4aa3ead8f1e` |
| [Phaser](Effects-Optimization-Phaser-2026-11-07) | [#76](https://github.com/predicatejp/sample-vsti/pull/76) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr76-840a80525bc63f3fd16a4462b43c2f11601d0a81.zip) | `840a80525bc6` |
| [EQ](Effects-Optimization-EQ-2026-11-07) | [#73](https://github.com/predicatejp/sample-vsti/pull/73) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr73-5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d.zip) | `5c754c2cc5f7` |
| [Compressor](Effects-Optimization-Compressor-2026-11-07) | [#77](https://github.com/predicatejp/sample-vsti/pull/77) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr77-195411ef12caccae0d6f8dad9edf652c52ad1e40.zip) | `195411ef12ca` |
| [Limiter](Effects-Optimization-Limiter-2026-11-07) | [#78](https://github.com/predicatejp/sample-vsti/pull/78) | [ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr78-b38b50366e6b18d84c26bd053df2bfe69b8bd79b.zip) | `b38b50366e6b` |

8種類すべてでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）の生成が成功した。ZIP内部の`Contents/x86_64-win/SampleVsti.vst3`はPE AMD64で、版・build-info.json・PR先頭commitを揃えた。

[検証結果](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/reports/final-validation/results.json) · [成果物のSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/reports/final-validation/artifacts.json) · [全実験のソース・生値・図・再現手順](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/reproduction.tar.gz)
<!-- GENERATED:artifacts:END -->
