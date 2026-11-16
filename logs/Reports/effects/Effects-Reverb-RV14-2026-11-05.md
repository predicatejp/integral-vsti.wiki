# RV14: 測定窓とIR長による指標の変化

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [リバーブ](Effects-Reverb-2026-11-05) / RV14

## 課題

残響時間と反射密度の比較が、有限のIR長、窓長、閾値の選択へどの程度依存するかを確認する。DSPの方式や設定を変えず、同じ応答へ異なる測定条件を適用する。

## IR長とT20

プレートの固定/変調、decay=0.6/0.92、48 kHzで48秒のIRを生成した。その先頭12/24/48秒を使い、逆方向のエネルギー積分と−5〜−25 dBの回帰によるT20外挿を比較する。オクターブ帯域は左ch、全帯域は左右平均二乗から算出する。

有限長での逆積分は `E_T(t)=∫[t,T] h²(u)du`。実際に残るT以降のエネルギーを除くため、切取りが短いと減衰の傾きを変え得る。48秒を比較の参照にするが、無限長応答と同一と仮定するものではない。

[[logs/assets/effects-2026-11-05/reverb/rv14/decay-duration-sensitivity.png|alt=T20 sensitivity to 12 24 48 second impulse-response duration]]

| 構成 | 全帯域T20→T60: 12秒 / 24秒 / 48秒 (s) | 12秒の帯域T60差最大（48秒比） | 24秒の帯域T60差最大（48秒比） |
| --- | ---: | ---: | ---: |
| plate_fixed_60 | 2.121506 / 2.121506 / 2.121506 | 0% | 0% |
| plate_fixed_92 | 13.150837 / 13.156876 / 13.156877 | 0.223798% | 2.73976e-05% |
| plate_mod_60 | 2.158928 / 2.158928 / 2.158928 | 0% | 0% |
| plate_mod_92 | 12.971390 / 12.975383 / 12.975383 | 0.167512% | 1.37795e-05% |

[[logs/assets/effects-2026-11-05/reverb/rv14/decay-duration-relative-error.png|alt=Finite IR duration relative T20 differences]]

この条件では12秒から48秒へ延長したときの帯域別T20差は最大約0.224%、24秒からの差は約0.0000274%。一方、反射密度の最初の閾値通過は下表のように窓長へ強く依存する。

回帰R²と各帯域の値は全指標へ保存した。回帰が直線に近いことと、有限長による偏りが小さいことは別々に確認する。

## 反射密度の窓と閾値

RV11と同じ左入力のIRを使い、4/8/16線×2行列×入力AP0/4について、窓10/20/40 ms、hop5 ms、閾値0.8/0.9/1.0を比較した。最初の通過時刻に加え、20回連続するhop位置で閾値以上となる区間の開始時刻も記録した。20位置の最初と最後の中心時刻差は95 msである。観測範囲内に条件を満たさない場合はnullとする。

[[logs/assets/effects-2026-11-05/reverb/rv14/density-window-sensitivity.png|alt=Normalized echo density for 10 20 40 ms windows]]

| 構成 | 窓 (ms) | AP0 最初の0.9通過 (ms) | AP4 最初の0.9通過 (ms) | AP0 / AP4 20位置連続区間の開始 (ms) |
| --- | ---: | ---: | ---: | ---: |
| 4_house | 10 | 575 | 200 | — / 215 |
| 4_house | 20 | 815 | 205 | — / 205 |
| 4_house | 40 | 815 | 205 | — / 205 |
| 4_hadamard | 10 | 550 | 185 | — / 625 |
| 4_hadamard | 20 | 750 | 210 | — / 420 |
| 4_hadamard | 40 | 800 | 200 | 1185 / 215 |
| 8_house | 10 | 400 | 125 | — / 405 |
| 8_house | 20 | 495 | 130 | 1075 / 190 |
| 8_house | 40 | 495 | 145 | 930 / 155 |
| 8_hadamard | 10 | 355 | 125 | 555 / 290 |
| 8_hadamard | 20 | 360 | 125 | 360 / 125 |
| 8_hadamard | 40 | 370 | 130 | 370 / 140 |
| 16_house | 10 | 265 | 105 | 980 / 170 |
| 16_house | 20 | 420 | 115 | 815 / 165 |
| 16_house | 40 | 430 | 170 | 800 / 170 |
| 16_hadamard | 10 | 190 | 115 | 340 / 380 |
| 16_hadamard | 20 | 215 | 115 | 275 / 115 |
| 16_hadamard | 40 | 265 | 115 | 265 / 115 |

NEDは窓内RMSを超えるサンプル割合を `erfc(1/√2)` で割った振幅統計であり、物理的な反射の本数を直接数えるものではない。ゼロ平均Gaussianの期待値は1。一方、整数周期を十分に含む純正弦波ではRMSを超える時間割合は1/2なので、理論上の値は約1.576となる。したがって、1を超えた大きさを「より良い拡散」の順位へ置き換えない。

元の比較では測定窓と閾値を固定し、ここでは同じ音に対する指標の感度を示した。最初の通過時刻は経過曲線、スペクトル、聴取例と合わせて使う。normalized echo densityの発想は [Abel & Huang (2006)](https://aes.org/publications/elibrary/elibrary-page/?id=13819) を参照。窓や連続通過条件は本実験の具体的な選択である。

## 再現資料

- [条件](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv14/conditions.json)、[全帯域・帯域別T20とR²](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv14/decay-duration-metrics.json)、[10 ms間隔のEDC](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv14/decay-curves.npz)
- [全窓/閾値の通過時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv14/density-window-metrics.json)、[全NED経過](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv14/density-window-curves.npz)
- [ソース・図生成・環境・再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/reverb/rv14/reproduction.tar.gz)
