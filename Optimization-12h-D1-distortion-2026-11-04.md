# ディストーションの数式整理と小区間近似（第1報）

基準は main `27ecc45`。最終音声の許容値は、時間・音量を合わせ直さない最大絶対サンプル差 `0.001` 未満（−60 dBFS）。ディストーションは2階ADAA、各Voice・左右別に動作する。

## 改善したい処理

HardのADAA2は、直近3入力をソートし、三角形重みによる積分をクリップ境界で分割する。区間ごとの分岐と除算が多い。Softには近接入力の桁落ちを避ける同一セルの専用式と7点求積がある。これらを簡単な式へ置き換えられるか比較した。

## 実験1：Hardの正部分関数への分解

`clip(x)=x−max(x−1,0)+max(−x−1,0)` を使い、ADAA2を平均値と正部分関数の期待値へ分解する。分岐と積分区間は減るが、大きい入力では大きな値同士を引き算する。入力スケール `1e−9`〜`1e12`、各20万組・計220万組を比較すると、最大差は `2.34e−4` に拡大した。PolyphonyとMaster適用後に許容値を超える余地があるため不採用。

## 実験2：Hardの三角形分布の積分

ソート済み `a≤b≤c` に対し、生存関数は `a≤t≤b` で `1−(t−a)²/((b−a)(c−a))`、`b≤t≤c` で `(c−t)²/((c−b)(c−a))`。`E[clip(X)]=−1+∫[-1,1]P(X>t)dt` を用いる。入力がクリップ範囲の内側にある端は定数部分を省く。

区間内の位置を `[0,1]` に正規化して積分すると、大きい値の引き算を回避できる。同じ220万組で最大差は `7.78e−16`。既存の3テストも成功した。

[[assets/optimization-12h-2026-11-04/D1-distortion/hard-numerical-error.png|alt=Hardの数値差]]

## 実験3：Softの小区間を平均・分散で近似

三角形分布の平均 `μ=(a+b+c)/3` と分散 `v=((a−b)²+(a−c)²+(b−c)²)/36` から、幅 `c−a<0.05` のとき `E[tanh(X)]≈tanh(μ)×(1−sech²(μ)×v)` とする。表から`tanh`とその導関数を求める1回の参照へまとめ、同一セルの専用式と7点求積を削除した。変更は5行追加・35行削除。

400万組の入力で元実装との差は最大 `3.33e−7`。標準19ケース×3レート×6秒の57比較では `7.50e−8`、32Voice・Gain48dB・Master+12dB・急速オートメーション等の12比較では `2.54e−6`（約−112 dBFS）だった。

[[assets/optimization-12h-2026-11-04/D1-distortion/soft-taylor-audio-absolute-error.png|alt=小区間近似の標準音声誤差]]
[[assets/optimization-12h-2026-11-04/D1-distortion/soft-taylor-stress-audio-absolute-error.png|alt=小区間近似の負荷条件での音声誤差]]

## 処理時間

48 kHz、256サンプル、1試行は4秒分の音声生成。CPU0に固定し、10ブロック、各実行10ms以上のburn-in、ブロック間5秒のcooldownを設けた。各ブロック内でbefore/afterとケースの順番を無作為化し、対応のある両側t検定とケース間のHolm補正を使用した。図の棒は各ケースの95%信頼区間で、多重比較補正後の信頼区間ではない。`not_detected`は同等性の証明ではない。

[[assets/optimization-12h-2026-11-04/D1-distortion/runtime-screening.png|alt=処理時間の変化]]

### Hardの積分式：通常ケース

| Case | Before ns/sample | After ns/sample | Difference % | t (df=9) | Holm p |
|---|---:|---:|---:|---:|---:|
| soft-bass | 86.973 | 86.594 | -0.436% | -3.223 | 0.04173 |
| hard-lead | 72.704 | 73.230 | +0.724% | 1.715 | 0.36137 |
| auto-drive | 605.581 | 606.815 | +0.204% | 1.008 | 0.67978 |
| auto-mix | 607.281 | 607.194 | -0.014% | -0.050 | 0.96115 |

### Hardの積分式：クリップを強くかけるケース

High-driveはGain24dBの単音、High-pitchは高音アルペジオ・Gain24dB、Chordsは和音・Gain12dB。Soft-chordsは変更のない対照。

| Case | Before ns/sample | After ns/sample | Difference % | t (df=9) | Holm p |
|---|---:|---:|---:|---:|---:|
| hard-high-drive | 73.798 | 72.649 | -1.557% | -5.274 | 0.0015338 |
| hard-high-pitch | 137.699 | 135.516 | -1.585% | -8.168 | 7.4952e-05 |
| hard-chords | 1026.509 | 1028.146 | +0.159% | 0.657 | 0.89604 |
| soft-chords | 1344.400 | 1347.170 | +0.206% | 0.793 | 0.89604 |

### Softの小区間近似

| Case | Before ns/sample | After ns/sample | Difference % | t (df=9) | Holm p |
|---|---:|---:|---:|---:|---:|
| soft-bass | 86.622 | 86.009 | -0.707% | -3.906 | 0.01435 |
| hard-lead | 72.230 | 72.363 | +0.184% | 0.696 | 0.50426 |
| auto-drive | 607.263 | 610.273 | +0.496% | 1.503 | 0.44722 |
| auto-mix | 606.266 | 608.650 | +0.393% | 1.578 | 0.44722 |

## 採否

- 正部分関数への分解は、巨大入力で差し引き誤差が増えるため不採用。
- 正規化したHard積分は数値的に安定だが、通常のHard-leadでは改善を検出できず、強いクリップでも約1.6%の改善に留まる。除算をさらにまとめる別案を評価する。
- Softの小区間近似は精度条件を満たすが、改善はSoft-bassの約0.7%に留まり、automationでは平均時間が0.4〜0.5%増加した。全体最適化の採用候補としては保留。

各条件の全ブロック、前後・差の平均/標準偏差/中央値/最小/最大、t値・p値・信頼区間は添付JSONに保持する。これら4ケースの測定は候補選別であり、採用する組合せは標準19ケース全体で再評価する。

## 再現資料

変更差分は `hard-cdf.patch` と `soft-taylor.patch`、強いクリップの追加ケースは `stress-cases.patch`。正規化CDFの数値比較は `rustc -O hard-accuracy.rs -o hard-accuracy && ./hard-accuracy`、Softの数値比較は `python3 reproduce-soft-accuracy.py <repository>` で再現できる。性能測定は基準 `27ecc45` から作った別worktreeへ各patchを適用し、既存の `scripts/bench-standard.py` を使う。通常ケースのseedはHard=120401、Soft=120402、追加ケースは120403。各JSONにはコンパイラー・CPU・計測条件・生成したソースのハッシュを記録した。


添付データ：

- [hard-accuracy.rs](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/hard-accuracy.rs)
- [hard-cdf-accuracy.log](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/hard-cdf-accuracy.log)
- [hard-cdf-paired.json](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/hard-cdf-paired.json)
- [hard-cdf-stress-paired.json](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/hard-cdf-stress-paired.json)
- [hard-cdf.patch](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/hard-cdf.patch)
- [hard-positivepart-accuracy.log](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/hard-positivepart-accuracy.log)
- [reproduce-soft-accuracy.py](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/reproduce-soft-accuracy.py)
- [soft-accuracy.rs](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/soft-accuracy.rs)
- [soft-taylor-accuracy.log](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/soft-taylor-accuracy.log)
- [soft-taylor-audio-audio.json](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/soft-taylor-audio-audio.json)
- [soft-taylor-paired.json](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/soft-taylor-paired.json)
- [soft-taylor-stress-audio-audio.json](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/soft-taylor-stress-audio-audio.json)
- [soft-taylor.patch](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/soft-taylor.patch)
- [stress-cases.patch](https://github.com/predicatejp/sample-vsti/wiki/assets/optimization-12h-2026-11-04/D1-distortion/stress-cases.patch)
