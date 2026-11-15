# Limiter: 先読み、制御平滑化、ピークの保証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Limiter](Effects-Limiter-2026-11-05)

リミッターのサンプル上限と、再構成後の波形が持つtrue peakは別の条件である。今回の主比較は、同じサンプル上限に対して、遅延と制御信号の滑らかさをどう交換するかを調べる。

## 比較する4方式

| ID | 手法 | 遅延 | 主な状態 |
|---|---|---:|---|
| L0 Instant | 即時attack、一次release | 0 | 検出包絡 |
| L1 Max＋Box | 過去最大値→即時attack/release→矩形FIR平均 | D samples | 最大値queue・平均ring・音声delay |
| L2 Max＋Triangle | 過去最大値→即時attack/release→2段矩形平均 | D samples | 最大値queue・2平均ring・音声delay |
| L3 補償IIR | 目標値の補償→過去最大値→attack/release IIR | D samples | 最大値queue・検出包絡・音声delay |

L3は[Hämäläinen 2002](https://users.aalto.fi/~hamalap5/dafx2002/dafx_hamalainen.pdf)の補償法を参照した独立実装である。単純に音声を遅らせてIIR検出器へ任せる方式とは区別する。lookaheadは0/1/5msを比較し、左右は最大検出値による共通ゲインを基本とする。

## L1/L2のサンプル上限

入力の左右最大振幅を `p[n]`、上限を `C` とする。長さ `D+1` の最大値 `m[n]=max(p[n],…,p[n−D])` を計算し、検出包絡 `e[n]` は常に `e[n]≥m[n]` を満たすよう即時上昇・緩やかな下降とする。

次に、非負で総和1、支持が `0…D` のFIRを使って `s[n]=Σ h[j]e[n−j]` とする。各 `m[n−j]` の範囲に `p[n−D]` が含まれるため、実数演算では `s[n]≥p[n−D]`。したがって `y[n]=x[n−D] min(1,C/s[n])` はサンプル上限を超えない。これは今回の独立実装に対する導出である。浮動小数点の加算誤差は実測で別途評価する。

L1は長さ `D+1` の矩形平均。L2は長さ `floor(D/2)+1` と `D−floor(D/2)+1` の矩形平均を直列にする。どちらも支持長は同じで、L2の制御信号はより滑らかになる可能性がある。

最大値の更新は単方向の単調queueで行う。[Lemireの研究](https://arxiv.org/abs/cs/0610046)は関連する極値フィルタの比較資料とし、本実装に同論文の同時min/max比較回数の上限をそのまま当てはめない。

各要素は高々1回追加・削除されるため更新は償却O(1)だが、減少列の後に大きい値が来ると1サンプルで最大D個程度を削除するため、各サンプルの一定時間を保証する構成ではない。既存CPU表は測定区間全体の平均時間であり、この最悪1サンプルの費用とは区別する。

## L3の補償

`α`をattackの一次IIR係数、`β=α^(D+1)` とし、現在の包絡 `e[n−1]` を使って

`c[n]=max(p[n], (p[n]−β e[n−1])/(1−β))`

を計算する。`c` の `D+1` 点最大値をIIRへ入力する。試作は `1/(1−β)=1.01` を選び、孤立入力による包絡の過剰上昇を1%に抑える設計条件とした。結果としてattackの実効時定数もlookaheadと連動する。全方式のattackを同一値に設定した比較ではない。

## True peak

[ITU-R BS.1770-5 Annex 2](https://www.itu.int/rec/R-REC-BS.1770-5-202311-I/en)は再構成された波形の最大値を測る方法を定める。有限倍率の検出には過小読取りがあり、4倍検出だけで出力のtrue-peak上限を保証するものではない。ゲインの時変乗算も新しい高周波成分を作る。サンプル上限試験と独立した高倍率再構成を併用し、検出器の誤差と処理器の超過を分ける。

## 検出と平滑化を別々に選ぶ

振幅を平滑化して最後に逆数を取るL1/L2に対し、先に逆振幅を求めて正のFIRで平滑化する[逆振幅方式](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-Inverse-Domain-2026-11-05)も比較した。同じrelease値でも線形gainの回復曲線が異なる。

サンプル最大値を4倍FIRによるpeak推定へ置き換える[True-peak sidechain](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-TruePeak-Matched-2026-11-05)は検出方式の比較であり、BoxかTriangleかという制御側の選択とは独立している。有限FIRの誤差と時変gainによるpeakの増加を、別の高倍率再構成で検証した。
