# HardクリップのADAA2積分式の整理

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

基準 `27ecc45` に対し、最終候補 `782c93d`（テスト修正 `3de68d4`・`7f49c3a`） はHard ADAA2単体を1.14〜27.87%短縮した。左右の計算共有は適用せず、この積分式変更だけを測定した。標準・stressの69音声比較で最大絶対差は2.13e-14、非正規化数をflushする設定で1e−310〜1e154の360万組を比較して最大1.11e-15だった。

## 改善する課題

従来は三角形分布の左右の半分それぞれを−1と+1で区切り、各区間のクリップ値・傾き・三角形重みを積分していた。ソート済み3入力を`a≤b≤c`とすると、同じ値は生存関数の積分として表せる。

`E[clip(X)] = −1 + ∫[-1,1] P(X>t) dt`

`P(X>t) = 1 − (t−a)²/((b−a)(c−a))` （a≤t≤b）

`P(X>t) = (c−t)²/((c−b)(c−a))` （b≤t≤c）

[[logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/integral.png|alt=従来の三角形重みと生存関数による積分]]

実際に積分する両端を`lo=max(a,−1)`、`hi=min(c,1)`、中点を`mid=clamp(b,lo,hi)`とし、最大2個の区間だけを計算する。端点の値が等しい場合を含め、全点がクリップ内なら平均、全点が片側の外なら±1を返す。

左区間では`x=(lo−a)/(b−a)`、`y=(mid−a)/(b−a)`とし、寄与を`(mid−lo)·[1−(x²+xy+y²)·(b−a)/(c−a)/3]`と計算する。右区間も同じ形で積分する。`1/(c−a)`と区間幅の逆数を共有する。x,yは有効区間で0〜1となり、大きい入力の二乗や、大きい値同士の差し引きを作らない。

productionは23行追加・27行削除、回帰テストは26行追加。Stateはそのまま使用する。

## 処理時間

[[logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/timing.png|alt=Hard単体の処理時間変化]]

| 条件 | 変更前 ns/sample | 変更後 ns/sample | 時間差 | t (df=19) | Holm p |
|---|---:|---:|---:|---:|---:|
| hard-linear | 6.6787 | 6.6025 | -1.142% | -3.009 | 0.007217 |
| hard-mono | 7.4239 | 6.5012 | -12.428% | -13.016 | 1.298e-10 |
| hard-stereo | 7.2705 | 6.5306 | -10.177% | -24.481 | 2.354e-15 |
| hard-fast-drive | 9.2518 | 6.6733 | -27.870% | -80.299 | 6.398e-25 |

Intel Core i9-14900K、CPU0、48kHz。各測定は8秒分の音声を生成する。20ブロック、測定ごと10ms以上のburn-in、ブロック間5秒cooldown、ブロック内の前後・各ケース順を無作為化した。対応のある両側t検定とHolm補正（α=0.05）。図の区間は個別の対応差の95%信頼区間。linearはGain0dB、mono/stereoはGain24dB、fast-driveは2351Hz・Gain48dBの左右別信号。

## 数値検証と棄却した中間式

- 標準19ケース×3レート×6秒: 最大絶対差5.55e-17。
- 最大32Voice・Gain48dB・Master+12dB・急速オートメーションを含む4ケース×3レート×6秒: 最大2.13e-14。
- FTZ有効、入力スケール1e−310〜1e154の360万組: 最大1.11e-15。比較元・候補とも全件有限値。
- 既存テストと、微小な区間幅・巨大入力・重複点を含む追加試験が成功。

中間の分母積版は、高Gainで28.81%短縮したが、約1e154の入力では分母の積がoverflowするため採用しない。最終式は正規化した座標を使用し、同程度の速度と広い入力範囲を両立した。

また、`mid>lo`という比較だけでは、差`mid−lo`が非正規化数になって0へflushされるケースを防げなかった。`a=5.655013176369847e−306, b=5.658134873944616e−306, c=1.2268606283216226`で再現し、計算した区間幅が0より大きい場合だけ積分するよう修正した。通常振幅のランダム走査だけでなく、リリース末尾の微小入力を含めることが必要だった。

最適化付きの単体テストでは、コンパイル時の定数畳み込みが実行時のFTZを考慮しないことも確認した。FTZ対象の入力を`black_box`から実行時に読み出す形へ修正し、debug・最適化付きでいずれも5テストが成功した。CPU設定を操作しないMiriでは、このFTZ専用テストを既存FloatModeテストと同じ条件で除外する。productionの演算は同じであり、測定・数値走査で用いた実行時入力の検証結果も維持される。

## 判断と再現資料

最終正規化式を統合候補として採用する。三角形分布によるADAA2の定義を変えず、積分領域と共通計算を整理する方式である。

- [最終ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/hard.patch)
- [20ブロック全測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/hard-normalized-component-paired.json)、[単体ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/component.rs)
- [標準音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/hard-normalized-audio.json)、[stress音声比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/hard-normalized-stress-audio.json)
- [360万組の比較コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/accuracy.rs)、[FloatMode](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/float_mode.rs)、[全走査結果](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/hard-normalized-accuracy.log)。2ファイルを同じディレクトリに置き、`rustc --edition=2024 -O accuracy.rs -o accuracy`でビルドして実行する。
- [棄却した分母積版の差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/hard-ftz-rational.patch)、[測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D5-hard-integral/assets/distortion-hard/hard-ftz-component-paired.json)
