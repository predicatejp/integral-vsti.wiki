# Windowsの連続カットオフ換算と数学関数の費用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

同じRustの反復ループでも、Windows CRTの公開`exp2`はLinuxの`exp2`より遅い。`tan`や逆数には同程度の差がなく、連続カットオフの実装差を切り分けられた。

## 課題と測定方法

Voiceは `x = Amount × Envelope / 1200` から周波数倍率 `2^x` を求める。標準PadのAmount=1200ではxは0〜1、全Amount範囲では−4〜4となる。コンパイラーは両OSとも既存の`2.0_f64.powf(x)`を`exp2`呼出しへ簡約している。Windowsの公開`exp2`には複数の補助関数呼出しとスタック経由の引数受渡しが残る。

CPU0に固定し、10ブロックでOSと計算式の実行順を無作為化した。ブロック間は5秒空け、各プロセスで100ms以上のburn-in後、256入力を32768回、計8388608回評価した。測定値には同じループ・black_boxの費用を含む。WindowsはMSVC静的CRTとWine 11。各ブロックの対応差にt検定を行い、同じ追加実験の8比較をHolm補正した。

![数学関数の費用](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V36-math-runtime/math-runtime-cost.svg)

| 演算と範囲 | Linux 平均±SD ns | Windows 平均±SD ns | 差 Windows−Linux ns |
|---|---:|---:|---:|
| exp2 x = 0 ... 1 | 1.5967 ± 0.0057 | 26.4470 ± 0.0066 | +24.8503 |
| exp2 x = -4 ... 4 | 1.6064 ± 0.0010 | 27.0432 ± 0.0080 | +25.4368 |
| tan x = .02 ... .25 | 2.6956 ± 0.0029 | 1.5968 ± 0.0023 | -1.0988 |
| tan x = .001 ... 1.425 | 3.3655 ± 0.0122 | 3.1060 ± 0.0016 | -0.2595 |
| 1 / x x = .5 ... 10 | 0.7046 ± 0.0007 | 0.7049 ± 0.0002 | +0.0003 |

## exp(x × LN_2)との比較

![計算式の比較](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V36-math-runtime/math-runtime-methods.svg)

| OS・範囲 | exp2 平均 ns | exp 平均 ns | 対応差 平均±SD ns | 差の95% CI ns | t (df=9) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| linux-cutoff | 1.5967 | 2.5290 | +0.9323 ± 0.0590 | [0.8901, 0.9746] | 49.973 | 5.16e-12 |
| linux-cutoff-range | 1.6064 | 2.6605 | +1.0541 ± 0.0065 | [1.0495, 1.0588] | 512.104 | 8.41e-21 |
| windows-cutoff | 26.4470 | 2.9106 | -23.5364 ± 0.0148 | [-23.5470, -23.5259] | -5032.247 | 1.23e-29 |
| windows-cutoff-range | 27.0432 | 2.9120 | -24.1312 ± 0.0097 | [-24.1381, -24.1243] | -7889.177 | 2.58e-31 |

## 数値差

x=−4〜4を1048577点で比較した。基準は同じOS上の公開exp2。

| OS | 最大絶対差 | 最大相対差 | 最大ULP差 | bit差のある点数 |
|---|---:|---:|---:|---:|
| linux | 5.32907e-15 | 4.53011e-16 | 3 | 405974 / 1048577 |
| windows | 7.10543e-15 | 6.48895e-16 | 4 | 544135 / 1048577 |

式の置換は元のexp2とbit一致しないため、採用判断には高振幅を含む音声誤差と標準スイート全体の比較を使う。共有カットオフcacheは元のexp2結果を再利用する別の候補であり、数式の置換を必要としない。

## 補助資料

- [Microsoftの公開exp2仕様](https://learn.microsoft.com/en-us/cpp/c-runtime-library/reference/exp2-exp2f-exp2l)¹
- 原測定: `math-runtime-probe.json`、`math-runtime-probe-cutoff.json`
- 再現ソース: `math-runtime-probe.rs`、`math-runtime-probe-cutoff.rs`

¹ 公開されている数学関数APIの確認に使用。性能と内部呼出し構造は今回使用したバイナリの測定・逆アセンブルから確認した。

## 再現資料

- [全ブロック・順序・統計量・コンパイラ情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V36-math-runtime/measurements.json)。
- [math-runtime-probe.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V36-math-runtime/math-runtime-probe.rs)。
- [math-runtime-probe-cutoff.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V36-math-runtime/math-runtime-probe-cutoff.rs)。
- [run-math-runtime-probe.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V36-math-runtime/run-math-runtime-probe.py)。
- [run-math-runtime-probe-cutoff.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V36-math-runtime/run-math-runtime-probe-cutoff.py)。
- [build-math-runtime-probe.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V36-math-runtime/build-math-runtime-probe.py)。
- [build-math-runtime-probe-cutoff.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V36-math-runtime/build-math-runtime-probe-cutoff.py)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/V36-math-runtime/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。

実行用Pythonから参照する `baseline/scripts/bench-standard.py` は固定main `d937f28`のものを用いる。
