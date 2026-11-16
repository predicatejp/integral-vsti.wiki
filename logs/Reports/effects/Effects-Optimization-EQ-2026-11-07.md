# EQの計算・状態配置の最適化

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

<!-- GENERATED:final-results:BEGIN -->
## 元draftを維持した対照測定

元draft `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d` と最終候補 `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d` を新しい固定seedの16対応ブロックで比較した。今回の最適化候補は採用せず、元draftを維持した。新旧ラベルには同じバイナリを使い、時間変動のA/A対照として測定した。表の差を最適化率として扱わない。全425比較にHolm補正を適用した。

各値は平均±標本SD。時間はns/stereo frame、差は最終−元。CIは対応差のpointwise 95%信頼区間。

| 48 kHzの条件 | 元 | 最終 | 対応差 | 差の95% CI | t (df) | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| コンポーネント固定On | 9.226 ± 1.494 | 8.844 ± 0.073 | -0.382 ± 1.510 | [-1.187, +0.422] | -1.013 (15) | 1 |
| 音源全体・Saw chords On | 197.291 ± 0.771 | 197.899 ± 2.432 | +0.608 ± 2.645 | [-0.801, +2.018] | 0.920 (15) | 1 |

[全425条件の統計表](Effects-Optimization-Statistics-2026-11-07)では各条件のブロック数と検定統計量を表示する。

正式比較の測定区間での最大絶対誤差は `0`。測定区間の相対誤差RMSの最悪値は 測定区間のRMS差0または参照無音。個別の境界・尾部試験は下記の探索記録に分けて示す。

![EQ formal comparison](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/figures/eq-cases.png)

[全統計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/comparisons.csv) · [全測定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/formal/measurements.csv) · [波形誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/round4/audio-audit.json)

調査開始時draftからの変更量は追加0行・削除0行（試験を含む）。
<!-- GENERATED:final-results:END -->

[最適化調査](Effects-Optimization-2026-11-07) / [EQ試作](Effect-Prototypes-EQ-2026-11-06) / [方式比較](Effects-EQ-2026-11-05)

[EQ試作PR #73](https://github.com/predicatejp/integral-vsti/pull/73)のLow shelf → Peak → High shelfを対象に、左右の状態配置と係数更新を比較した。比較基点は `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d`。初回の統合候補は `81479df185b9836a42d8a1f3e0b3c16d2d2031d4`。

以下はコンポーネント単体の探索実験であり、全音源の正式回帰試験と区別する。

## 最終確認候補（第4回）

第4回は元draft `5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d` を維持する。後述する左右状態の並べ替え、係数キャッシュ、有理近似、exp2への換算は比較候補の記録であり、現在の試作は元draftのDSP・パラメータ換算・保存値検証を用いる。

追加探索でもOff時の増加が残ったため、単体処理の短縮で相殺せず元draftを選んだ。第4回の全425条件×16対応ブロックでは、EQは同一binaryを変更前・変更後へ割り当てるA/A対照とする。測定の揺れと実装変更による差を区別するための対照である。

## 課題と初回の統合候補

元のEQは各帯域の左右を別々の2積分器状態として持つ。初回候補では状態を`[帯域][積分器][左右]`へ並べ替え、同じ演算を行う左右を隣接させた。状態の個数・精度・TPTの座標は同じで、コンパイラが左右の演算をまとめやすくなる。

また、Peakの出力係数は常に`m0=1`、`m2=0`なので、出力を`x + m1*v1`へまとめた。Frequencyに依存するプリワープとGainに依存する振幅倍率を別々に保持し、無関係なパラメータの操作でtanや累乗を再計算しない。

プリワープは `x=πf/Fs` とし、次の有理式を使う。

```text
tan(x) ≈ x(135135 − 17325x² + 378x⁴ − x⁶)
           / (135135 − 62370x² + 3150x⁴ − 28x⁶)
```

有効な角度範囲で分母は正、分子は非負となる。最低レートの20〜20,000 Hzで検査したtanに対する最大相対差は4.47×10⁻⁹。TPTへ渡す非負の`g`を維持する。この範囲では20,000 Hzが常に`0.49Fs`未満なので、同じ制限を毎回minで適用する必要もない。`π/Fs`はprepare時に計算する。

Gainの`10^(dB/40)`と追加のFrequency/Q対数軸は、同じ曲線を表すexp2式へ変更した。

## 独立候補の比較

[各探索実験の比較図](Effects-Optimization-EQ-Experiments-2026-11-07)に、全探索群の課題・比較図・生値の対応をまとめた。採用しなかった候補と初期診断も区別して掲載する。

|課題|比較した手法|探索からの判断|
|---|---|---|
|変更と無関係な係数の再計算|Frequency/Gainの中間値を個別キャッシュ|Frequency・Gain・Q操作の再計算を削減。初回候補へ選択|
|Peak出力の既知の係数|1倍と0倍の項を除去|元のサンプル出力と一致。初回候補へ選択|
|左右で同じ演算の配置|左右を隣接させる状態配置|同じbinaryの適合再測定でcache+Peak+配置変更の固定処理8.531→4.877 ns/frame。近似も組み合わせた候補は8.449→4.872。状態数は増えない|
|Frequency操作時のtan|有理近似、π/Fsの保持|音声誤差は最悪約−163 dB。初回候補へ選択|
|Gain操作時の累乗|exp2、Padé近似|exp2で約28→16 ns/frame。Padéはさらに約1 ns短い探索値だったが、初回は短いexp2式を選択|
|Shelfのsqrt(A)再計算|sqrt(A)を保持しAを二乗で得る|追加の短縮が明確でなく、Aの保持を維持|
|積分器更新の等価式|`v2=s2+g*v1`、さらに`v1=a1*(s1+g*v3)`へ集約|命令数は減るが処理時間が増えた。初回候補では並列に計算できる元の式を維持|

等価式の候補では、最初の構成からサンプル関数が110→95→89命令、565→467→421 bytesへ減った。一方、固定処理は約4.87→4.93→5.54 ns/frameとなり、Frequency/Gain/Q操作も遅くなった。`v1→v2`の依存が増えることが一因と考えられる。命令数や式の短さだけでは高速化を判断できない例となった。

全候補は[候補一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/CANDIDATES.md.txt)、数値と対応差は[比較集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/comparison-summary.json)、命令列の概要は[アセンブリ集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/assembly-summary.json)に保存した。

## 探索時の処理時間

48 kHzで4秒相当のステレオ音声を生成する。各実行で同じ4秒分を最低1周と実時間200 msのburn-inを行い、10ブロックの各ブロック内で全条件・変更前後をシャッフルした。下表のバッチはブロック間5秒、同じCPUへ固定し、計時の共通ロックを使用した。

固定設定は周波数120/1000/6000 Hz、Gain +3/−4/+2 dB、Mid Q=1。連続変更はMidの1項目だけに加える。

|条件|変更前 ns/stereo frame|初回候補 ns/stereo frame|平均の変化|
|---|---:|---:|---:|
|固定設定|8.449|4.872|−42.3%|
|Mid Frequencyを600〜2400 Hzへ連続変更|27.556|15.749|−42.8%|
|Mid Gainを−18〜+18 dBへ連続変更|28.115|16.054|−42.9%|
|Mid Qを0.1〜10へ連続変更|28.363|15.480|−45.4%|

![EQの探索速度と対応差の95%信頼区間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/eq-screen.png)

図の信頼区間はブロック対応差のpointwise 95%区間。各バッチの全観測を残し、外れ値の除去・試行の選別は行わない。候補の探索中には別CPUで正確性検証・コンパイルも行っているため、正式な静穏比較の代用にはしない。初期の18比較だけはクールタイム2秒だったため、採否用の統計表とHolm補正の族から除外して診断表へ分けた。その値は上表に使っていない。同じ初期5候補・binaryを5秒クールタイムで再測定した18比較は、別rawと事前登録へ保存し採否用統計へ加えた。実burn-inは最低17周、ブロック間隔は最低5.000077秒だった。全後続バッチは[プロトコル監査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/protocol-audit.json)で最低ブロック数・実測間隔・burn-in周回を確認した。

## 除算の持越しによる追加候補

プリワープを`P/Q`にせず分子・分母のまま保持し、SVF係数を `[Q²,PQ,P²] / (Q²+P²+kPQ)` として最後に正規化する案も比較した。Low shelfはQをsqrt(A)倍、High shelfはPをsqrt(A)倍にする。従来の式と同じであり、状態更新式は変えない。

追加キャッシュは3個のf64。元の試作との55条件の音声比較は最悪−163.26 dB、最大絶対誤差3.49×10⁻⁸だった。一方、第1候補に対する固定・Frequency・Gain・Q操作の処理時間は平均で+0.42% / +1.85% / +1.44% / +2.43%。いずれも追加改善の根拠が得られず、この案は採用しない。

![EQの正規化方法の追加比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/eq-stage2.png)

[追加比較の全統計と音声条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/stage2/README.md.txt)には、10ブロックの対応値、pointwise信頼区間、19比較のHolm補正を記録した。

## 精度・状態・操作の確認

初回候補は44.1/48/96/192 kHzの44条件で比較した。固定・全帯域の連続操作・7サンプルごとの上下端切替・Q操作・Off/On・無音・flat・30秒尾部を含む。最悪の誤差RMS/参照RMSは **−163.26 dB**、最大絶対誤差は **3.49×10⁻⁸**。キャッシュと状態配置だけの候補は出力差0だった。

各サンプルでは旧積分器状態から`v1`と`v2`を求めてから、`state=2v−state`へ更新する。係数変更時にもこの座標を保持するため、時変フィルタを固定係数専用の表現へ置き換えてはいない。Off/Onで履歴をリセットする規約と、flat時の入力一致も維持する。

追加の状態はFrequencyとGainの中間値各3個、π/Fsの1個で、合計7個のf64。音声処理中の動的確保は生じない。プリワープの正値・近似精度は最低レートで20〜20,000 Hzを10001点検査する恒久テストにした。

初回候補でEQの4テストとパラメータの9テストが成功した。追加対数軸は正規化値100001点×全追加パラメータで検査し、最大相対差は約9.0×10⁻¹⁶。パラメータ構造体への換算自体は約28.88→17.53 ns/updateであり、この値は音声1フレームの処理時間と区別する。

## 再現資料

- [実験手順・全比較表](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/README.md.txt)
- [候補生成スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/make_variants.py) / [Gain候補](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/make_eq_gain.py)
- [計測プログラム](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/harness.rs) / [対応比較runner](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/screen.py)
- [音声検査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/evaluate.py) / [パラメータ換算検査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/parameter-error.json)
- [集計スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/analyze.py) / [図の生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/reverb-eq/plot.py)

各`screen-*.json`が全計時値、対応する`screen-*-plan.json`が事前の順序・seed・binary SHA、`build/<候補>/`がそのbinaryと固定したsourceに対応する。

## 統合時の追加探索

Clipper=Noneの後段ループで追加FXのOn/Off判定をループ外へ移す案を比較した。On正弦波は元draft比−23.090%だったが、Off位相変調は+0.723%で有意に増加した。この増加を別条件の短縮で相殺せず、最終確認には元draftを維持する。

![EQの追加探索](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/eq-cpu.png)

左は元draft比、右はround2比。全164比較を1つの族とするHolm補正、10対応ブロック。横軸の負値は短縮、灰色は差未検出を表す。

[共通の比較条件・有意な悪化全6件・最終確認の方針](Effects-Optimization-Shared-2026-11-07#追加探索)・[全比較と統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-optimization-2026-11-07/experiments/integration-final/RESULTS.md.txt)。

<!-- GENERATED:artifacts:BEGIN -->
## 試聴用バイナリと操作盤

ビルドのバージョンは`dev-71f2eb5079f2e47916f276203165e8ab17d5bc4b`。

2026-11-07のUI更新を反映し、右上にEQ、右下にMasterを配置した1018×672 pxの操作盤です。

![EQ GUI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-detents-2026-11-07/gui-panel.png)

全ノブの全tickについて両方向の到達性、EQ Gainの吸着位置、端点操作、大移動と分割入力の一致を確認しました。

ローカルでRust fmt・all-targets test（117件）・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。GUIは全42パラメーターの操作、編集通知、オーバーレイの画面内表示、フォーカス復帰、保存・復元、再表示を検証しています。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[UI更新の検証・ZIPとGUIのSHA-256](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/eq-detents-2026-11-07/validation.json)
<!-- GENERATED:artifacts:END -->
