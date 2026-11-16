# 小テーブルと多項式による限定範囲の指数換算

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

カットオフ変調の範囲−4〜+4 octで、Windowsのexp2をより短い演算へ置換できるか調べる。

## 方法

1/16 octごとの129値（1,032 byte）に分解し、残差に8次Taylor多項式を適用する。表と係数は100桁のDecimal計算からf64へ丸めた。Horner順とEstrin順を比較する。範囲外は標準exp2へ戻す。

固定mainの音源ではなく、同じ数学関数を繰り返す独立した数値実験。Intel Core i9-14900KのCPU0、Rust 1.99.1、Windows MSVCはWine 11で実行。−4〜+4を4,096点で走査し、各実行4,194,304回を計時した。各実行10ms以上のburn-in、10ブロック、ブロック間5秒、8つのOS・方式・前後の実行順を無作為化した。seed 2026111436。対応t検定、4比較をHolm補正。

## 結果

![計算時間](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R8-bounded-exp2/bounded-exp2-performance.svg)

| 条件 | 基準 平均±SD ns | 候補 平均±SD ns | 差 平均±SD ns | 差95% CI | t(df=9) | p(Holm) |
|---|---:|---:|---:|---|---:|---:|
| linux-horner | 1.9047±0.0027 | 3.1678±0.0077 | +1.2632±0.0084 | [+1.2572, +1.2692] | 476.074 | 1.241e-20 |
| linux-estrin | 1.9085±0.0102 | 3.0732±0.0076 | +1.1647±0.0121 | [+1.1560, +1.1733] | 304.730 | 2.246e-19 |
| windows-horner | 28.1363±0.1433 | 3.1992±0.0420 | -24.9371±0.1608 | [-25.0521, -24.8221] | -490.420 | 1.241e-20 |
| windows-estrin | 28.0415±0.1108 | 3.0690±0.1077 | -24.9726±0.1663 | [-25.0915, -24.8536] | -474.851 | 1.241e-20 |

Windowsでは約28nsから3.1〜3.2nsへ短縮した。Linuxでは標準exp2の方が速かった。別に検証しているexp(x×ln2)もWindowsで約3nsであるため、より小さい実装を優先して音声比較する。

## 数値誤差

各OSで−4〜+4の4,000,001点を標準exp2と比較した。音源出力の誤差とは別の係数差である。

### linux

```text
horner maxabs=3.55271367880050093e-15 maxrel=3.27309509456397703e-16 maxulp=2 rms=4.64227239536507986e-16 different=1339603
estrin maxabs=7.10542735760100186e-15 maxrel=6.15322189310934149e-16 maxulp=4 rms=6.55748452390015769e-16 different=1877090
```

### windows

```text
horner maxabs=5.32907051820075139e-15 maxrel=4.91403461050602218e-16 maxulp=3 rms=5.82481888682639370e-16 different=1912539
estrin maxabs=8.88178419700125232e-15 maxrel=6.33442654797998172e-16 maxulp=5 rms=7.42202421961319298e-16 different=2208123
```


## 再現資料

- [全ブロック・順序・統計量・コンパイラ情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R8-bounded-exp2/measurements.json)。
- [probe.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R8-bounded-exp2/probe.rs)。
- [run.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R8-bounded-exp2/run.py)。
- [generation.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R8-bounded-exp2/generation.json)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/R8-bounded-exp2/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。

実行用Pythonから参照する `baseline/scripts/bench-standard.py` は固定main `d937f28`のものを用いる。
