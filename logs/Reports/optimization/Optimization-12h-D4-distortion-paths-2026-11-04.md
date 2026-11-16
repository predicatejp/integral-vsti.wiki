# Distortion: 差商・近接点・定数除算の計算経路比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

ADAA2では入力が近いと桁落ちを避ける補助経路が必要になる。この補助計算と毎サンプルのF2参照が通常発音の速度を左右するため、独立した6候補を基準 `27ecc45` と比較した。

## 測定結果

[[logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/timing.png|alt=6候補の時間差]]

| 手法 | Soft bass | Hard lead | Drive変更 | Mix変更 |
|---|---:|---:|---:|---:|
| SIMD wide path | -3.27% 短縮 | -0.38% 短縮 | +0.61% 増加 | +0.21% n.s. |
| Min/max sorting | +7.31% 増加 | +2.48% 増加 | +8.13% 増加 | +6.92% 増加 |
| Taylor 2 + lazy F2 | -14.24% n.s. | -3.56% n.s. | +0.30% n.s. | -0.06% n.s. |
| Taylor 3 + division | +2.53% 増加 | +0.29% n.s. | +1.72% 増加 | +2.12% 増加 |
| Taylor 3 + reciprocal | -0.48% 短縮 | +0.18% n.s. | -1.52% 短縮 | -1.72% 短縮 |
| Constant reciprocals | -0.19% 短縮 | -1.26% 短縮 | +0.14% n.s. | -0.04% n.s. |

CPU 0に固定し、測定を排他化。各比較は無作為順の10ブロック、測定ごと10ms以上のburn-in、ブロック間5秒cooldown。対応のある両側t検定とHolm補正（α=0.05）で判定した。n.s.は差の未検出を表す。図の区間は個別の対応差の95%信頼区間。全試行を保持し、外れ値は削除していない。差の分布や系列相関の診断値もJSONに保存した。

## 1. 左右の広い差商をSIMD化

前回計算した1階差商を保持し、十分に広い区間の左右2チャンネルを配列でまとめた。逆アセンブルでは`DIVPD`が2命令生成され、倍精度2レーンで差商を処理することを確認した。

Soft bassは3.27%短縮したがDrive変更では0.61%有意に増加した。分岐とfallback、および差商Stateの追加に対して一貫した改善が得られないため、この構成は採用しない。stress比較12条件の最大絶対差は6.41e-8。

## 2. ソートをmin/maxへ変更

F2の単調性を使い、3組のペアを交換するソートを、入力とF2それぞれのmin/maxソートへ置き換えた。すべての測定条件が2.5〜8.1%増加し、採用しない。条件分岐を減らすこと自体を高速化の判断基準にはできない。stress12条件の最大絶対差は0。

## 3. 近接点のTaylor近似とF2の遅延評価

入力3点が近い間は、平均μにおけるtanhとその導関数を用いてADAA2の三角形重み付き平均を求める。この経路ではF2を計算せず、過去2点のF2が有効かどうかを4個のboolで保持する。広い区間に移った場合だけ不足する履歴を再計算する。

2次近似はspan<0.05とし、`tanh(μ) - tanh(μ)·sech²(μ)·variance`を使用した。計測には大きい単一試行のばらつきが含まれ、対応検定で速度差を検出しなかった。stress最大絶対差は2.53e-6。

3次近似はspan<0.25とし、三角形分布の3次中心モーメントを加えた。`v=E[(X−μ)²]`、`p=(a−μ)(b−μ)(c−μ)`、`t=tanh(μ)`、`d=1−t²`とすると、`t − t·d·v − d·(1−3t²)·p/30`。この式の通常除算版はSoftの3条件で1.7〜2.5%増加した。数学定数の除算を明示的な逆数乗算にした版ではSoft bassを0.48%、Drive/Mix変更を1.52/1.72%短縮した。stress最大絶対差は3.07e-5。

平均を `a+((b−a)+(c−a))/3` に置き換え、式を因数分解した派生形の500万組の入力走査では局所最大誤差4.65e-6。この派生形のソースと数値走査ログも保存した。最大32Voiceを同符号で合成してMaster=+12dBとした保守的な増幅では5.93e-4に相当する。これは測定された局所誤差に対する換算値であり、未走査の全入力を証明する値ではない。

改善が小さく、4個の有効フラグと履歴再計算が必要なため保留する。履歴共有案と組み合わせる場合は有効フラグも左右へコピーする必要がある。

## 4. 既存の定数除算だけを逆数乗算へ変更

基準実装のHardの平均 `/3`、積分補正 `/12`、Softのsecant補正 `/24`、近接点平均 `/3` を明示的な逆数乗算へ変更した。厳密なIEEE演算順序の下でLLVMが除算を残す箇所を逆アセンブルで確認してから適用した。

Hard leadが1.26%、Soft bassが0.19%短縮した。単体では高GainのHardが5.44%短縮し、Soft側の短縮は検出しなかった。stress12条件の最大絶対差は1.42e-14。新Stateや分岐を追加しない候補として残す。Hard積分式を直接簡略化する候補とは変更箇所が重複するため、両方を重複計上しない。

## 再現資料

各JSONにはソース・バイナリ・ハーネスのSHA256、コンパイラ、フラグ、全試行、順序、統計量を含む。差分はすべて基準 `27ecc45` に対する独立候補であり、相互に累積適用して測定したものではない。

- SIMD wide path: [ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-pair.patch)、[全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-pair-paired.json)
- Min/max sorting: [ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/sort.patch)、[全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/sort-paired.json)
- Taylor 2 + lazy F2: [ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-lazy.patch)、[全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-lazy-paired.json)
- Taylor 3 + division: [ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-lazy3.patch)、[全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-lazy3-paired.json)
- Taylor 3 + reciprocal: [ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-lazy3-mul.patch)、[全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-lazy3-mul-paired.json)
- Constant reciprocals: [ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/constants.patch)、[全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/constants-paired.json)
- [定数乗算の単体測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/constants-component-paired.json)

- [3次Taylor数値走査用の派生形](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-lazy3-stable.patch)、[走査結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-lazy3-accuracy.log)

3次Taylorの数値走査は、基準と`soft-lazy3-stable.patch`適用後のリポジトリを引数にして、[再現スクリプト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/reproduce-taylor-accuracy.py)を`python3 reproduce-taylor-accuracy.py BEFORE AFTER`で実行する。[Rustハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D4-distortion-paths/assets/distortion-paths/soft-lazy3-accuracy.rs)を同じディレクトリへ保存する。
