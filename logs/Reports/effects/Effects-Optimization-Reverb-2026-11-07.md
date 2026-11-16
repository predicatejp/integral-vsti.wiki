# Reverbの計算・履歴管理の最適化

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

<!-- GENERATED:final-results:BEGIN -->
## 不採用となった最終候補と元draftの正式比較

この候補には一部条件で有意な性能悪化があり、公開ソースとZIPは元draftを維持する。以下は不採用候補の測定記録。

元draft `9d68a552eb56928dc6533c0db68ff21ca866c54d` と最終候補 `b9fb5bb590c7f017781e0f83be8aafe9ce371877` を新しい固定seedの16対応ブロックで比較した。初回候補間の探索結果とは分け、全425比較にHolm補正を適用した。

各値は平均±標本SD。時間はns/stereo frame、差は最終−元。CIは対応差のpointwise 95%信頼区間。

| 48 kHzの条件 | 元 | 最終 | 対応差 | 差の95% CI | t (df) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| コンポーネント固定On | 10.253 ± 0.123 | 6.728 ± 0.385 | -3.525 ± 0.450 | [-3.764, -3.285] | -31.323 (15) | 1.75e-12 |
| 音源全体・Saw chords On | 197.768 ± 0.177 | 194.209 ± 0.123 | -3.559 ± 0.216 | [-3.674, -3.444] | -66.056 (15) | 2.74e-17 |

[全425条件の統計表](Effects-Optimization-Statistics-2026-11-07)では各条件のブロック数と検定統計量を表示する。

正式比較の測定区間での最大絶対誤差は `4.01082e-13`。測定区間の相対誤差RMSの最悪値は -252.63 dB。個別の境界・尾部試験は下記の探索記録に分けて示す。

![Reverb formal comparison](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/figures/reverb-cases.png)

[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/measurements.csv) · [波形誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/audio-audit.json)

測定候補の調査開始時draftからの変更量は追加122行・削除61行（試験を含む）。
<!-- GENERATED:final-results:END -->

[最適化調査](Effects-Optimization-2026-11-07) / [Reverb試作](Effect-Prototypes-Reverb-2026-11-06) / [方式比較](Effects-Reverb-2026-11-05)

[Reverb試作PR #72](https://github.com/predicatejp/integral-vsti/pull/72)のFDN8について、遅延線の管理と係数更新を比較した。比較基点は `9d68a552eb56928dc6533c0db68ff21ca866c54d`。初回の統合候補は `d807c6d07e5711c9ffcebb3d73343d269969062c`。

以下の速度値はコンポーネント単体の探索実験であり、全音源の正式回帰試験と区別する。

## 候補の測定と公開構成

公開するReverbは元draft `9d68a552eb56928dc6533c0db68ff21ca866c54d` を維持する。第4回の変更候補はOffの正弦波・矩形波・Hard leadで有意な増加が残り、他条件の短縮で相殺せず不採用とした。判定の全条件は[独立レビュー](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/round4-independent-review.md.txt)へ記録した。

第4回で測定した候補は `b9fb5bb590c7f017781e0f83be8aafe9ce371877`。f64の共通リング、二組の符号和による出力射影、DecayのPadé[3/3]/4を組み合わせる。SynthesizerStateの宣言順を固定してReverbを末尾に置き、Clipper=Noneの系列処理ではReverbのOn/Off判定を後段ループの外で行う。Off時もDryの1サンプル遅延とMasterの適用時刻を維持する。

パラメータの実単位換算と保存値の検証は元draftの処理を使う。後述の追加対数軸をexp2へ置き換えた結果は探索対象の記録であり、この第4回候補の構成とは分ける。元draftとの最終確認は425条件×16対応ブロックで行った。

## 課題と初回の統合候補

元の実装は8本の遅延線に、それぞれ読書き位置とリセット後の充填カウンターを持つ。サンプルごとに8組を進め、Decay操作時には8個の汎用累乗を計算する。

初回候補では8列を1個の2の冪リングへ置き、書込み位置と有効履歴長を1個ずつにした。列 `i` の読出しは `(write − length[i]) & (capacity − 1)`。各列の整数遅延長、初回到着時刻、Size変更時の尾部リセットは維持する。有効履歴長は `capacity` まで保持するため、最長遅延がリング容量そのものになる場合も1周前の値を読み出せる。

Householderの帰還は従来と同じ `v[i] − Σv/4`。ステレオ出力の符号和だけを次の等価式へまとめた。

```text
A = (d0 − d2) + (d4 − d6)
B = (d1 − d3) + (d5 − d7)
Wet = [A + B, A − B] / √8
```

Decay係数は `g = exp(x)`、`x = −3 ln(10) L / (Fs T60)`。有効設定で `−11.28 ≤ x ≤ 0` となることを使い、`z=x/16` のPadé近似を4回二乗する。

```text
E = 120 + 12z²
O = z(60 + z²)
q = (E + O) / (E − O)
g ≈ q¹⁶
```

この範囲では分子・分母が正で、`0 < g ≤ 1` を維持する。Dampingの指数関数は初回候補で維持した。初回候補のGUI/VST3の追加対数軸は、同じ曲線を表す `exp2` へ換算した。

## 独立候補の比較

[各探索実験の比較図](Effects-Optimization-Reverb-Experiments-2026-11-07)に、全探索群の課題・比較図・生値の対応をまとめた。採用しなかった候補と初期診断も区別して掲載する。

|課題|比較した手法|探索からの判断|
|---|---|---|
|Decay操作時の汎用累乗|共通倍率＋`exp`、Padéの縮小率16/8/4|同じbinaryの適合再測定ではDecay操作がexpで−48.9%、Padé16で−71.4%。初回統合候補はPadé16を使用|
|サンプルごとのカウンター更新|独立した8本のリング、共通リング|共通リングは固定処理を約36.9%短縮し、状態も少なくなる|
|出力射影の加減算|元の符号配列、二組の符号和、別の加算順序|二組の符号和は定数配列を除ける。加算順序変更による丸めを音声比較で確認|
|Delay長/Fsに依存する指数の再計算|8個の指数をStateへキャッシュ|Decay操作の短縮は得られたが、初回は共通リングと小さい係数式を優先|
|メモリと演算精度|FDN内部f32、外部入出力f64|48 kHz固定処理はf64リングの約6.26に対し約5.71 ns/frame。通常音声誤差は小さいが、極小尾部の差を伴うため初回はf64|
|Damping操作時の指数関数|縮小率8のPadé|更新時に追加短縮がある。初回は短い既存式を維持し、追加候補として記録|
|計算式のさらなる削減|共通リング上のPadé8/4|Decay操作は約13.36/12.82 ns/frame。追加比較の候補|

全候補の対応、採否の理由は[候補一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/CANDIDATES.md.txt)、全観測と統計量は[比較集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json)に保存した。

## 探索時の処理時間

48 kHzで4秒相当のステレオ音声を生成し、初期状態からの処理を計時した。各実行で同じ4秒分を最低1周と実時間200 msのburn-inを行い、10ブロックの各ブロック内で全条件・変更前後をシャッフルした。下表のバッチはブロック間5秒、同じCPUへ固定し、計時の共通ロックを使っている。

|条件|変更前 ns/stereo frame|初回候補 ns/stereo frame|平均の変化|
|---|---:|---:|---:|
|固定設定、Decay=2秒・Damping=6 kHz・Size=100%・Wet=100%|9.924|6.265|−36.9%|
|Decayを1.2〜3秒へ連続変更|61.927|13.644|−78.0%|
|Dampingを500〜20,000 Hzへ連続変更|14.037|11.533|−17.8%|

![Reverbの探索速度と対応差の95%信頼区間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/reverb-screen.png)

図の信頼区間はブロック対応差のpointwise 95%区間。各バッチの全値を残しており、外れ値の除去や試行の選別は行わない。候補の探索中には別CPUで正確性検証・コンパイルも行っているため、正式な静穏比較の代用にはしない。最初の予備18比較だけはクールタイム2秒だったため、採否用の統計表とHolm補正の族から除外して診断表へ分けた。その値は上表に使っていない。同じ初期5候補・binaryを5秒クールタイムで再測定した18比較は、別rawと事前登録へ保存し採否用統計へ加えた。実burn-inは最低17周、ブロック間隔は最低5.000077秒だった。全後続バッチの実測間隔・ブロック数・burn-in周回数は[プロトコル監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)で照合した。

## 追加の小変更と高レート比較

第1候補を対照に、空でないリングのassert、遅延長のu32化、DecayのTaylor5/16・Taylor4/32・Padé3/3の4分割を独立比較した。10ブロック、100 ms以上と最低1周のburn-in、5秒のクールタイムを使い、19比較を1族としてHolm補正した。

Decay操作はPadéの4分割で13.954→12.820 ns/frame（−8.13%、Holm p=0.0072）となった。最初のTaylor4式は13.763→14.665 ns/frame（+6.55%、p=0.0010）で遅くなった。アセンブリでは定数の6や24で割る式が除算のまま残っていたため、この版を除算除去の効果とは扱わない。Taylor5・assert・u32化にも、このバッチでは追加短縮の明確な根拠は得られなかった。定数逆数を明示した版は後述の第4段階で別候補として測定した。

Taylor4/32は225通りの固定設定で最悪RMS比−135.73 dB、Padéの4分割は−114.90 dBだった。帰還倍率の最大絶対誤差はそれぞれ1.91×10⁻⁷、2.05×10⁻⁶。係数が正かつ1以下であることと、丸めを含む音声誤差を別々に検査した。

![Reverbの追加候補](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/reverb-stage2.png)

高レートの別比較では元の独立8遅延線を対照とした。f64共通リングは48/192/384 kHzでそれぞれ9.975→6.366、10.120→6.687、10.172→7.180 ns/frame（−36.18% / −33.92% / −29.41%）。キャッシュ範囲を超える高レートでも、この測定では短縮を維持した。9比較のHolm補正後も全て有意だった。

![高レートでのリング比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/reverb-high-rate.png)

[追加比較の全観測・統計・音声条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/README.md.txt)に各値と対照を保存した。

さらにPadé[2/2]の8分割と、Padé[3/3]の4分割を同じバッチで直接比較した。Decay操作の差は−0.291 ns/frame、pointwise 95%CIは[−0.740,+0.158]、3比較のHolm p=0.429で、追加短縮の根拠は明確でなかった。事前の選択方針に従い、精度余裕が大きく二乗2回で済む **Padé[3/3]/4** を第2統合候補として選んだ。Reverbコンポーネントの更新commitは `530c40975ff286086bb011c0808ce6aaa329e917`。

この最終係数候補では、通常・急変・切替・尾部の50条件で最悪RMS比−117.86 dB、225通りの固定設定で−114.90 dB、最大絶対音声誤差3.68×10⁻⁷だった。係数検証は強減衰で小さくなる値の相対差と区別し、0〜1の領域と最大絶対係数誤差2.1×10⁻⁶をテストする。全5テストとClippyが成功した。式の変更はStateを増やさず、4回の二乗を2回へ減らす。

[直接比較の全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage5/README.md.txt)、[領域証明・既存テストとの基準の違い](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage5/domain-and-tests.md.txt)を記録した。

充填済みの場合だけ読出し判定を分離する案はfixedで約59.5%遅くなり、コードも増えるため採用しない。定数逆数を明示して除算を1命令へ減らしたTaylorも追加改善が明確ではなかった。これらの[第3段階](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage3/README.md.txt)・[第4段階](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage4/README.md.txt)も全観測を保存した。

## 精度・メモリ・境界条件

初回候補は44.1/48/96/192 kHzの40条件で比較した。固定・連続操作・急変・Off/On・無音・30秒尾部を含み、最悪の誤差RMS/参照RMSは **−191.21 dB**、最大絶対誤差は **5.10×10⁻¹¹**。無音とバイパスの差は0。より短いPadé8/4は最悪でそれぞれ約−154.86/−117.86 dBだった。

共通リングはカウンターを減らす一方、全列が同じ容量になる。

|Fs|元のf64履歴 bytes|共通リングf64 bytes|共通リングf32 bytes|
|---|---:|---:|---:|
|44.1 kHz|297,888|524,288|262,144|
|48 kHz|324,192|524,288|262,144|
|96 kHz|648,384|1,048,576|524,288|
|192 kHz|1,296,768|2,097,152|1,048,576|
|384 kHz|2,593,536|4,194,304|2,097,152|

資源上限は8列合計16 MiB。従来と同じ `ceil(3917 × Fs / 48000 × 2) ≤ 262144` が受理条件となり、262144も2の冪なので丸め上げても上限内に収まる。通常レート・最大レート付近の±1/±2 ULP・途中の容量境界・不正値の36条件で、新旧のprepare成否が一致した。

最長遅延が容量8192/16384/32768/65536と一致する場合、Size切替、prepare失敗後を合計1,597,440フレーム比較し、同じ係数を使った独立リング版とビット一致した。最長遅延の初回読出しとresetを製品の恒久テストにも追加している。

f32版は225条件の12秒試験で全区間の最悪RMS比−124.17 dBだった。さらにT60=10秒の120秒尾部27条件では、全区間−124.19 dB、尾部−122.24 dB、最大絶対誤差6.95×10⁻⁷。全3240個の1秒窓のうち304個は相対誤差が−80 dBを超えた。累積丸めや極小値のFTZによるもので、その中で最大の参照RMSは3.52×10⁻²⁸（−549.07 dBFS）。このため、任意の極小尾部まで相対誤差要件を満たすとは扱わない。

## 検証と再現資料

初回候補でReverbの5テストとパラメータの9テストが成功した。追加対数軸は正規化値100001点×全追加パラメータを検査し、換算の最大相対差は約9.1×10⁻¹⁶。

- [実験手順・全比較表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/README.md.txt)
- [候補生成スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/make_variants.py) / [共通リング生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/make_ring.py)
- [計測プログラム](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/harness.rs) / [対応比較runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen.py)
- [音声検査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/evaluate.py) / [長尾部の全1秒窓](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/long-tail-windows.csv)
- [リング境界検査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/ring-boundary.json) / [prepare境界](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/prepare-boundary.csv) / [履歴容量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/memory.json)

各`screen-*.json`が全計時値、対応する`screen-*-plan.json`が事前の順序・seed・binary SHA、`build/<候補>/`がそのbinaryと固定したsourceに対応する。

## 統合時の追加探索

Clipper=Noneの後段ループで追加FXのOn/Off判定をループ外へ移す案を比較した。元draft比の短縮がある一方、round2比では位相変調の3条件に+0.935〜+1.238%の増加が残った。両方を記録した。第4回ではこのループ分離を維持し、パラメータ換算を元draftへ戻した候補を測定した。最終的には元draft比の悪化が残ったため、公開構成には元draftを用いる。

![Reverbの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/reverb-cpu.png)

左は元draft比、右はround2比。全164比較を1つの族とするHolm補正、10対応ブロック。横軸の負値は短縮、灰色は差未検出を表す。

[共通の比較条件・有意な悪化全6件・最終確認の方針](Effects-Optimization-Shared-2026-11-07#追加探索)・[全比較と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/RESULTS.md.txt)。

<!-- GENERATED:artifacts:BEGIN -->
## 試聴用バイナリと操作盤

バージョンは`dev-9d68a552eb56928dc6533c0db68ff21ca866c54d`。

![Reverb GUI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/gui/reverb-gui-panel.png)

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[検証ログと各stageのcommit](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/results.json) · [ZIP・GUIのSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/reports/final-validation/artifacts.json)
<!-- GENERATED:artifacts:END -->
