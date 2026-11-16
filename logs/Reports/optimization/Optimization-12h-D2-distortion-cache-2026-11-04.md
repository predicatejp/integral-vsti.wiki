# ディストーションの差商キャッシュとテーブル範囲

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

比較元は main `27ecc45`。標準スイートのSoft-bass、Hard-lead（対照）、auto-drive、auto-mixを用いた候補選別。48 kHz / 256 samples / 4秒分生成、10ブロック、各実行10ms以上のburn-in、ブロック間5秒、無作為順序、対応のある両側t検定・Holm補正。時間差の95%信頼区間はケースごとのものとする。全ブロックと前後・差の統計量は各JSONに格納する。

## 課題と手法1：ADAA2で重複する第1差商の再利用

`d_n = (F2(x_n)−F2(x_(n−1)))/(x_n−x_(n−1))` を保持すれば、次の出力を `2(d_n−d_(n−1))/(x_n−x_(n−2))` で計算できる。通常経路の除算は3回から2回に減り、入力の並べ替えを省ける。

外側の2点が近すぎる場合は、元のソート済み3点による安定式に戻す。戻る幅を0.05と0.001で比較した。近い2点の第1差商には既存の中点展開を使う。

### 数値誤差

閾値0.05は標準57比較で最大 `1.07e−13`、負荷条件12比較で `2.88e−10`。閾値0.001は負荷条件12比較で `6.42e−8`。いずれも最終音声の目標0.001を下回る。

450万組の入力について、外側2点を意図的に近づけたケースを含め、振幅を0.1から1e9へ拡大して測定した。振幅1e6での最大差は、閾値0.05で `6.49e−9`、0.001で `2.28e−7`。非常に大きな入力では、差商を引き算する際の桁落ちが再び増える。

[[logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/reuse-precision.png|alt=差商キャッシュの精度]]

### 処理時間：閾値0.05

| Case | Before mean ± SD (ns) | After mean ± SD (ns) | Change | t | Holm p |
|---|---:|---:|---:|---:|---:|
| soft-bass | 86.867 ± 1.002 | 89.529 ± 2.421 | +3.064% | 4.265 | 0.0041942 |
| hard-lead | 72.570 ± 0.799 | 72.333 ± 0.777 | -0.327% | -1.883 | 0.09238 |
| auto-drive | 608.004 ± 8.584 | 632.680 ± 5.314 | +4.058% | 16.922 | 1.1827e-07 |
| auto-mix | 606.819 ± 5.843 | 633.436 ± 5.385 | +4.386% | 21.428 | 1.9755e-08 |

### 処理時間：閾値0.001

| Case | Before mean ± SD (ns) | After mean ± SD (ns) | Change | t | Holm p |
|---|---:|---:|---:|---:|---:|
| soft-bass | 86.422 ± 0.280 | 84.882 ± 0.257 | -1.783% | -12.346 | 2.4161e-06 |
| hard-lead | 72.006 ± 0.197 | 72.101 ± 0.208 | +0.132% | 1.432 | 0.18603 |
| auto-drive | 602.556 ± 0.567 | 608.465 ± 1.252 | +0.981% | 11.842 | 2.5862e-06 |
| auto-mix | 603.177 ± 2.150 | 613.467 ± 12.435 | +1.706% | 2.530 | 0.06452 |

閾値0.05では低音の入力差が閾値を超えず、保持する第1差商と元の安定式を両方計算するため遅くなった。0.001ではSoft-bassが約1.8%速くなったが、auto-driveは約1.0%遅くなった。同一セル内を直接計算する元の経路に対し、差商を必ず更新する負担が残る。どちらも単独では採用しない。

## 課題と手法2：Softの飽和域と係数表

元実装は絶対入力16まで表を使い、それ以上でtanhを±1と扱う。境界を8へ縮めると、最大の生波形差は `1−tanh(8)≈2.25e−7`。ADAA2の重み付き平均にも同じ上限が適用され、32Voice・Master+12dBへ拡大しても約 `2.87e−5` に収まる。

係数表は1024区間×5係数×8bytes＝40KiBから、512区間の20KiBへ半減する。releaseアセンブリの静的領域でも40960bytes→20480bytesを確認した。最終音声の負荷条件12比較では最大差 `2.22e−6` だった。

| Case | Before mean ± SD (ns) | After mean ± SD (ns) | Change | t | Holm p |
|---|---:|---:|---:|---:|---:|
| soft-bass | 87.642 ± 0.709 | 87.351 ± 0.881 | -0.332% | -1.563 | 0.61039 |
| hard-lead | 73.137 ± 0.687 | 72.903 ± 0.744 | -0.320% | -1.457 | 0.61039 |
| auto-drive | 610.706 ± 7.141 | 611.098 ± 4.539 | +0.064% | 0.254 | 0.89739 |
| auto-mix | 610.574 ± 4.665 | 609.941 ± 5.176 | -0.104% | -0.792 | 0.89739 |

測定した通常ケースで速度差は検出できなかった。低入力で参照される表の領域は変更前後で同じため、表の総容量の削減がそのまま速度改善にはならなかった。係数表の容量半減という結果は残すが、CPU負荷削減策としては採用しない。

[[logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/runtime.png|alt=各候補の処理時間]]

## 再現資料

各候補の`.patch`は基準`27ecc45`へ適用する。既存の `scripts/bench-standard.py` で4ケースを選択し、seedは0.05版=120404、0.001版=120409、表範囲8版=120407を指定する。JSONにはソースとバイナリのsha256、CPU、rustc、全ブロックの生値を含む。

数値走査は、基準の `src/distortion/soft.rs` と `table.rs` をそれぞれ `soft-base/mod.rs` と `soft-base/table.rs` に配置し、`rustc -O reuse-accuracy.rs -o reuse-accuracy` でコンパイルして実行する。


添付データ：

- [recurrence-threshold-accuracy.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/recurrence-threshold-accuracy.log)
- [reuse-accuracy.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/reuse-accuracy.rs)
- [soft-range-audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/soft-range-audio.json)
- [soft-range-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/soft-range-paired.json)
- [soft-range.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/soft-range.patch)
- [soft-recurrence-audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/soft-recurrence-audio.json)
- [soft-recurrence-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/soft-recurrence-paired.json)
- [soft-recurrence-wide-audio.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/soft-recurrence-wide-audio.json)
- [soft-recurrence-wide-paired.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/soft-recurrence-wide-paired.json)
- [soft-recurrence-wide.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/soft-recurrence-wide.patch)
- [soft-recurrence.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/soft-recurrence.patch)
- [table-size.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D2-distortion-cache/table-size.txt)
