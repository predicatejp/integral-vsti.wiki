# Chorusの方式

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Chorus](Effects-Chorus-2026-11-05)

Chorusは時間の揺れる複数の遅延音を原音へ重ね、少し異なるタイミングと音程を作る方式として比較する。大学講義で紹介されるmulti-tap fractional delayの構成を基本に、今回の試作では20msを中心に±2ms、LFO基準rateを0.7Hzとした。[Smythの講義](https://musicweb.ucsd.edu/~trsmyth/filtersDelayII/Chorus_Implementation.html)

各tapの読出し位置は `D_k[n]=D_0+A L_k[n]`。Wetは1/2/4 tapを使い、1 tapなら左右それぞれを同じ時刻から読み、2/4 tapでは偶数tapを左、奇数tapを右へ割り当てる。各出力ch内のtapを平均する。元のstereo入力は維持し、tap数だけで定常gainが増えない構成とする。

| 比較 | 狙い | 音響上の確認 |
|---|---|---|
| 1 tap sinusoid | 小さい処理で単純な揺れ | 周期性、mono入力時の左右相関 |
| 2 tap sinusoid | 左右で異なる揺れ | ステレオの広がり、mono合成 |
| 4 tap sinusoid | 複数のゆらぎの重なり | 側帯波の密度、ピーク、追加CPU |
| 2 / 4 tap smooth random | 明確な周期の弱い揺れ | 速度・深さの分布、mono合成、再現性 |

sinusoidのtap別rateは基準に[1,0.83,1.19,0.67]倍、開始位相はk/K周期とした。この係数は方式比較用の実験設定で、固有の最適値とするものではない。LFOは4096区間のsin tableを線形補間し、固定seedのrandomは区間ごとに[-1,1)の目標を選んで `3u²−2u³` で接続する。

周期とrandomでは「rate」という数値の意味が一致しない。random側は新しい目標へ向かう区間の頻度であり、sinusoidの一往復周波数ではない。両者の聴感や揺れを比べるときは、遅延の分布とその時間微分も示す。ランダム化したmodulationの検討例として、DAFx 1998の論文がある。[Fernández-Cid／Casajús-Quirós](https://dafx.de/paper-archive/1998/FER09.PS.pdf)

DM01／DM07で比較した基本構成はfeedbackを持たない。1本のfeedback delayで多数のechoを作る方式とは、tap間の独立性と繰返しの時間関係が違う。Dryは現在の入力を維持し、意図したWet遅延と補間器の制約を別に記録する。[DM13の操作応答](Effects-Modulation-Controls-2026-11-05)では、帰還を加えた派生条件も比較する。

tap平均は相関した音のgainを保つ一方、無相関tapを増やすとWet powerが下がる。[DM07](Effects-Chorus-Stereo-2026-11-05)では1/√N補正との対照を、noise・chord・80 Hz・同期tapで分けて比較した。

[補間](Effects-Delay-Interpolation-Methods-2026-11-05) · [比較](Effects-Chorus-Comparison-2026-11-05) · [参考資料](Effects-Chorus-References-2026-11-05)
