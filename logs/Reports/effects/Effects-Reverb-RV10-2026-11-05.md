# RV10: 時変減衰フィルタの状態表現

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV10

## 課題

固定設定の1極LPFが同じ周波数応答を持っていても、係数変更時に保持する状態の意味は同じとは限らない。通常のEMAと、エネルギーの尺度を固定できる正規化状態を比較し、固定時の一致・動的な音響差・処理時間を測る。

## 式と条件

通常のEMAを `y=(1−p)x+p s; s′=y` とする。0<p<1を固定して `u=s sqrt(p/(1−p))` と変換すると、次の式が得られる。

```text
a = 1 − p
b = sqrt(p(1−p))
y  = a x + b u
u′ = b x + p u
```

0≤p≤1では更新行列は `[sqrt(a),sqrt(p)]` の外積であり、`x²+u²−y²−u′² = (sqrt(p)x−sqrt(a)u)² ≥ 0`。したがって、uをそのまま保存してpを変えると、各更新について同じ尺度のエネルギー不等式が成り立つ。

入力allpassを含まないFDNで、固定長の遅延、直交行列、絶対値1以下の帰還利得へ接続した場合、外部入力0のとき、遅延線全体の二乗和＋正規化状態uの二乗和は増加しない。これは実数演算における内部状態の性質であり、出力tapの瞬間ピークの上限を意味しない。固定係数での変換はp=0/1に逆写像の特異点を持つが、上の更新式そのものは端点でも定義できる。

通常EMAの状態sを保存したままpを変える方式とは、時間変化時の応答が異なる。通常EMAを同じ尺度へ換算した `p/(1−p) × s²` は、p変更時に尺度そのものが変わるため、この値のジャンプを新しい物理エネルギーの注入と読み替えない。

## 音響・状態の照合

固定設定は4/8/16線×2行列の6構成で比較し、最大絶対波形差は1.39e-16。44.1/48/96 kHzとサンプル系列の分割による一致も照合した。0と1を含むpの単体テストでは、上の散逸量の式を確認した。

動的条件は48 kHz、低域T60=2秒、高域8 kHzのT60を固定0.5秒、0.1/1.8秒を0.25秒ごとに切替、または0.5 Hzの連続掃引とした。64サンプルごとに係数を設計する。1秒の同一合成音から3秒の無入力尾部まで比較する。

エネルギー照合は全状態を数えられる入力allpassなしの24条件で行い、正規化方式の無入力ブロックにおける最大相対変化は-0.000914だった。係数変更だけでuが変わらないことも確認した。

[[logs/assets/effects-2026-11-05/reverb/rv10/time-varying-damping-energy.png|alt=Time-varying damping internal energy]]

音声比較は入力allpass2段を含む36条件。固定応答の一致と、動的な状態解釈の違いを分けて示す。音量を方式別に揃える正規化は行っていない。

[[logs/assets/effects-2026-11-05/reverb/rv10/time-varying-damping-audio.png|alt=Raw and normalized damping tail levels]]

## 処理時間

各条件のraw対normalを比較した。変調ありのケースは、64サンプルごとの係数設計も計時へ含む。固定と動的では関数呼出しの頻度も異なるため、固定対動的の差を係数設計だけの費用とは扱わない。48 kHz、2ch f64、256 frame、準備2秒＋測定4秒分、実時間3秒以上のburn-in、10無作為化ブロック、間隔5秒。12比較へHolm補正。

[[logs/assets/effects-2026-11-05/reverb/rv10/passive-damping-cost.png|alt=Normalized damping additional processing cost]]

| 条件 | Raw平均±SD ns/frame | 正規化平均±SD ns/frame | 差% | 差95%CI ns/frame | t (df=9) | Holm p |
| --- | ---: | ---: | ---: | --- | ---: | ---: |
| 8_house_fixed | 13.408 ± 0.197 | 15.100 ± 0.134 | +12.62 | [+1.494, +1.890] | 19.352 | 6.279e-08 |
| 8_house_step | 15.626 ± 0.136 | 17.477 ± 0.061 | +11.85 | [+1.745, +1.958] | 39.330 | 2.429e-10 |
| 8_house_sweep | 15.825 ± 0.088 | 17.755 ± 0.188 | +12.19 | [+1.785, +2.075] | 30.153 | 2.374e-09 |
| 8_hadamard_fixed | 14.007 ± 0.142 | 15.776 ± 0.166 | +12.63 | [+1.624, +1.914] | 27.623 | 4.665e-09 |
| 8_hadamard_step | 16.299 ± 0.105 | 18.197 ± 0.060 | +11.64 | [+1.809, +1.987] | 48.288 | 4.213e-11 |
| 8_hadamard_sweep | 16.506 ± 0.073 | 18.597 ± 0.262 | +12.67 | [+1.888, +2.294] | 23.304 | 1.879e-08 |
| 16_house_fixed | 28.253 ± 0.242 | 32.559 ± 0.564 | +15.24 | [+3.811, +4.800] | 19.681 | 6.279e-08 |
| 16_house_step | 32.778 ± 0.556 | 37.448 ± 0.633 | +14.25 | [+3.956, +5.385] | 14.786 | 2.521e-07 |
| 16_house_sweep | 33.102 ± 0.530 | 37.495 ± 0.564 | +13.27 | [+3.722, +5.064] | 14.809 | 2.521e-07 |
| 16_hadamard_fixed | 31.553 ± 0.195 | 35.577 ± 0.595 | +12.75 | [+3.585, +4.464] | 20.728 | 4.635e-08 |
| 16_hadamard_step | 36.344 ± 0.465 | 40.553 ± 0.512 | +11.58 | [+3.637, +4.782] | 16.632 | 1.496e-07 |
| 16_hadamard_sweep | 36.725 ± 0.445 | 40.875 ± 0.644 | +11.30 | [+3.599, +4.702] | 17.025 | 1.496e-07 |

状態表現の選択は、固定特性だけでなく、パラメータ操作時の応答と安定性の説明に必要な条件を含めて行う。正規化方式の動的応答を通常EMAの完全な置換として扱わない。

## 再現資料

- [条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv10/conditions.json)、[音響指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv10/audio-metrics.json)、[エネルギー指標](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv10/energy-metrics.json)、[全エネルギー経過](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv10/energy-traces.npz)
- 全波形: [4線](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv10/audio-n4.npz)、[8線](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv10/audio-n8.npz)、[16線](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv10/audio-n16.npz)
- [性能の全生値・統計量・順序](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv10/performance.json)、[事前plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv10/performance-plan.json)、[ソースと再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv10/reproduction.tar.gz)
