# MCFの長時間精度・状態座標（DM20-LONG）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [直接回転の精度](Effects-Modulation-LFO-Precision-2026-11-06)

同じ44.1/48/96 kHz × 0.1/0.7/5 Hz × 固定／64sampleごとのRate操作の18条件を1時間進め、f32/f64の両状態を毎秒記録する。初期位相は0.173周期。Rate操作は4秒周期の三角形で基準値の0.5〜2倍。すべての登録条件を残す。

## 更新式と状態

`epsilon=2 sin(omega/2)`、`omega=2π×increment`。サンプル更新は `s_new=s+epsilon*c`、`c_new=c−epsilon*s_new`。2式目は更新後のsを使う。現在のsを生成してから状態を更新する。

cは直交したcos状態ではなく、固定周波数で `cos(theta+omega/2)` に対応する。保存epsilonに対して `h=epsilon/2`、`half_cosine=sqrt(1−h²)` を定め、物理cosを `(c+s*h)/half_cosine` として復元する。半径と位相はこの物理cosで診断し、単なる `hypot(s,c)` を半径と解釈しない。正確な実数演算では、`|epsilon|<2` の範囲でこの座標の回転半径を保つ。

初期sとcは、f64で計算したsinφ・cosφから `s=sinφ`、`c=cosφ*half_cosine−sinφ*h` を計算し、最後に各保存型へ丸める。f32ではepsilon・s・cとサンプル中の乗加算がf32である。係数設計、h・half_cosine、診断はf64を使う。

## Rate変更

旧状態から物理cosをf64で復元し、新しい保存epsilonから得たh・half_cosineで `c_new=physical_cos*new_half_cosine−s*new_h` へ写像する。sは保持する。f32では新cを保存時に丸める。epsilonだけを変え、異なる座標のcをそのまま保持する方式とは異なる。

同じf64増分のサンプルごとの補償和を基準位相とする。最大誤差は毎秒のチェックポイント上の最大値である。保存epsilonから得る実効回転角 `2 asin(epsilon/2)` の位相誤差積算も記録する。初期状態の角度丸めと各演算の丸めはこの係数だけの位相誤差とは別に出力へ現れる。

## 独立照合と再現

18条件・各精度のframe 0〜4097をRustから出し、独立NumPy漸化式で4097更新・4098状態をbit照合する。Rate変更位置でのf64座標変換と保存型への丸めも照合する。長期記録は合計129,636行。MXCSRは0x1f80（最近傍丸め、FTZ/DAZ off）に固定し、終了時に復帰する。

```sh
sh delay_modulation/lfo_mcf_precision/build.sh
python3 delay_modulation/lfo_mcf_precision/analyze.py
python3 delay_modulation/lfo_mcf_precision/report.py
```

再現archiveはRust 1.99.1、Python 3.11、NumPy 2.4.6、Matplotlib 3.11.2で検証する。直接回転との比較には、同条件のDM19集計を指紋付きで保存したものを使う。処理時間の優劣はDM20の別の対応測定と分けて扱う。

一次資料はJulius O. Smith, *Physical Audio Signal Processing*, [Digital Sinusoid Generators](https://dsprelated.com/freebooks/pasp/Digital_Sinusoid_Generators.html)のmodified coupled form。状態座標の復元・Rate変更時の写像は、この更新式へ三角恒等式を適用して導出した。Rustと解析コードはAGPL-3.0-only、著作権者Yusuke Oda。
