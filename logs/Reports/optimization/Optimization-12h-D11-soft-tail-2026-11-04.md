# Softの飽和域における計算省略

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

Softの大きい入力ではtanhが±1に近づく。この領域のADAA2を簡略化した。小振幅P5と同じ履歴復元を使って飽和域のF2も省くと、Gain 36dBでは5.59〜6.79%短縮した一方、通常ステレオ・Width/Pan変更では1.58〜1.83%遅くなった。この組合せは採用しない。

[[logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/performance.png|alt=速度]]

## 同符号3点を±1で処理する

元のSoftは3入力が同符号で絶対値16以上の場合に±1を返す。原始関数の表と読出しは維持し、この判定だけを6.5へ下げた。

`1−tanh(6.5)=2/(exp(13)+1)≈4.52065e−6`

ADAA2は非負の重み付き平均なので、3点間の全入力が同符号かつ絶対値6.5以上なら、波形を±1へ置き換えた誤差もこの値以下になる。32Voice・Master +12dBへ単純加算すると約0.000576になる。原始関数の接続点と係数表を変えないため、変更は飽和判定の1行だけとなる。

## 飽和域でF2の生成も省く

[小振幅P5](Optimization-12h-D9-soft-moments-2026-11-04)の必要時F2版に、同符号・絶対値6.5以上の3点も早期出力する経路を加えた。小振幅と飽和域を共通のvalidフラグで扱い、一般領域へ戻る時だけ2点のF2を復元する。

比較元はP5必要時F2版であり、mainとの差ではない。CPU0・48kHz・256sample・4秒分生成、10ブロック、各実行10ms以上burn-in、ブロック間5秒cooldown。8条件と比較前後をブロック内で無作為化し、対応のある両側t検定・Holm補正を使った。

| ケース | P5版 ns/sample | 飽和域も省略 | 時間差 | Holm p |
|---|---:|---:|---:|---:|
| soft-noise0 | 141.7761 | 142.3226 | +0.385% | 0.1781 |
| soft-noise9 | 190.3400 | 190.1726 | -0.088% | 0.8437 |
| soft-stereo-normal | 311.7776 | 317.4672 | +1.825% | 8.285e-07 |
| soft-stereo-drive | 330.1528 | 307.7393 | -6.789% | 2.407e-13 |
| soft-drive-8voices | 672.6535 | 635.0171 | -5.595% | 7.514e-12 |
| soft-drive-32voices | 2494.1556 | 2330.4382 | -6.564% | 8.673e-15 |
| soft-width | 354.8431 | 361.1518 | +1.778% | 1.687e-06 |
| soft-pan | 361.3095 | 367.0300 | +1.583% | 1.961e-05 |

高Gainの短縮は有意だったが、通常ステレオと定位変更の悪化も有意だった。小さい入力で飽和判定を追加する費用が残るため、速度改善の採用候補から外す。

## 正負が混在する飽和域3点の公式

原始関数を符号別の二次式で表すと、正負が混在する3点も1回の除算にまとめられる。ソートした点を`a≤b≤c`とし、`a≤−6.5, c≥6.5, |b|≥6.5`の場合に次を使う。

- `b>0`なら`e=a, w=b−a`
- `b<0`なら`e=c, w=c−b`
- `y=sign(b)·[1−(2e²+M)/(w·(c−a))]`
- `M=4·(F2(16)−16·F1(16)+128)`

`M`は現行の表からコンパイル時に求める。tanhの理想的な漸近式では`M=π²/6`に対応する。二乗と積のオーバーフローを避けるため、`c−a<1e150`に限定する。

500万組の入力と、±6.5の直前・直後や1e149を含む1330組の境界入力を比較した。最大差は3.74492e−7。この数値結果を記録し、現段階の統合候補への採用は保留する。

## 精度

[[logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/accuracy.png|alt=精度]]

飽和判定だけを6.5へ下げた版は、固定比較元`861639c`に対して次の結果となった。44.1/48/96kHz・各6秒で、時間位置と振幅の補正を行わず比較した。

| 条件群 | 比較数 | f64最大絶対差 | f32最大絶対差 |
|---|---:|---:|---:|
| 標準 | 57 | 0 | 0 |
| 急速な設定変更等 | 12 | 3.35717e−5 | 3.33786e−5 |
| 同位相32Voice・Master +12dB | 18 | 0.000556901 | 0.000556946 |

小振幅P5と組み合わせた版の同位相18条件も、最大差はf64が0.000556901、f32が0.000556946だった。

## 再現資料

- [全速度測定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/performance.json)、[ハーネス](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/harness.rs)、[比較前](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/before-source-from-27ecc45.patch)、[比較後](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/after-source-from-27ecc45.patch)。ソース差分は`27ecc45`へ適用する。
- `861639c`からの候補単独差分: [判定だけ6.5](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/saturation-candidate.patch)、[正負混在の公式](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/tail-cdf-candidate.patch)、[P5と飽和域の省略](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/p5-saturation-candidate.patch)
- 音声: [標準](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/saturation-standard-audio.json)、[stress](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/saturation-stress-audio.json)、[同位相](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/saturation-coherent-audio.json)、[P5との組合せ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/p5-saturation-coherent-audio.json)
- [飽和判定の走査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/saturation-accuracy.rs)、[正負混在の走査](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/tail-cdf-accuracy.rs)、[境界入力](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/D11-soft-tail/assets/distortion-soft-tail/tail-cdf-boundaries.rs)。同名の`.log`に結果を保存した。
