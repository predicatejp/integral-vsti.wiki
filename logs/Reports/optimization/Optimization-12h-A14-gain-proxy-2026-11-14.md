# A14：Master Gainの指数換算を両OSで比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善対象

音量オートメーション中に繰り返すdBから振幅倍率への換算を調べた。現行の `10^(dB/20)`、`exp2(dB×log2(10)/20)`、`exp(dB×ln(10)/20)` を、Linux GNUとWindows MSVCで比較した。単位は音量換算1回あたりのnsで、共通の入力読出しとチェックサム加算を含む。

## 結果

Linuxではexp2、Windowsではexpが短い。Windowsのexp2は現行pow10より約17.5 ns遅く、OSによる違いが大きい。本体ではLinuxにexp2、Windowsにexpを使うA16を検証する。

![Master Gainの指数換算](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/A14-gain-proxy/master-gain-probe.svg)

| OS | 連続入力範囲 | pow10 平均 ns | exp2 平均 ns | exp 平均 ns |
| --- | --- | ---: | ---: | ---: |
| linux | −60〜+12 dB | 6.8370 | 2.0959 | 2.6439 |
| linux | −12〜0 dB | 6.8480 | 2.0958 | 2.6470 |
| windows | −60〜+12 dB | 10.7047 | 28.3315 | 3.6171 |
| windows | −12〜0 dB | 10.6966 | 28.0915 | 3.3621 |

| 条件 | 候補 | 対応差 平均 ns [95% CI] | t (df=9) | p (Holm) | 判定 |
| --- | --- | ---: | ---: | ---: | --- |
| linux/full | exp2 | -4.7411 [-4.7709, -4.7113] | -360.266 | 2.99e-19 | 短縮 |
| linux/full | exp | -4.1931 [-4.2256, -4.1607] | -292.511 | 1.3e-18 | 短縮 |
| linux/standard | exp2 | -4.7522 [-4.7854, -4.7189] | -323.016 | 6.65e-19 | 短縮 |
| linux/standard | exp | -4.2010 [-4.2339, -4.1681] | -288.764 | 1.3e-18 | 短縮 |
| windows/full | exp2 | +17.6268 [+17.6109, +17.6428] | 2502.208 | 1.06e-26 | 悪化 |
| windows/full | exp | -7.0876 [-7.3693, -6.8059] | -56.909 | 8.04e-13 | 短縮 |
| windows/standard | exp2 | +17.3949 [+17.3616, +17.4282] | 1180.883 | 7.98e-24 | 悪化 |
| windows/standard | exp | -7.3345 [-7.3973, -7.2718] | -264.460 | 1.61e-18 | 短縮 |

## 係数の精度

正規化値0〜1を100万分割し、0では−∞ dB、正値では `72×normalized−60` dBへ換算した。各OS自身のpow10出力を基準にし、実単位の代表点も保存した。全候補の−∞ dB出力は0、f32へ丸めた係数の差は0だった。音声への影響は音源本体の比較で判定する。

| OS | 候補 | 最大絶対差 | 最大相対差 | RMS差 | f64 bit差の点数 / 1,000,001 |
| --- | --- | ---: | ---: | ---: | ---: |
| linux | exp2 | 1.33227e-15 | 1.96659e-15 | 1.44752e-16 | 771429 |
| linux | exp | 1.33227e-15 | 1.51216e-15 | 1.14965e-16 | 671814 |
| windows | exp2 | 2.22045e-15 | 2.03854e-15 | 1.60691e-16 | 797932 |
| windows | exp | 1.33227e-15 | 1.51216e-15 | 1.14787e-16 | 671069 |

## 測定条件

全範囲と標準auto-volumeの−12〜0 dBの2条件を使い、1024個の連続した入力を反復した。Linux/Windows×2条件×3式の12実行を各ブロックでシャッフルし、全10ブロックを実行した（seed 2026111335）。各実行は最低10 msのburn-in後に100万回を計時し、ブロック間に5秒空けた。CPU 0と共通の排他lockを使い、対応のある両側t検定の8比較へまとめてHolm補正を適用した。外れ値は除外していない。

WindowsはMSVCのstatic UCRTとWine 11.0、LinuxはGNU環境。定数のmuteは係数検証に含め、計時は連続変化する値で行った。各方式のチェックサムは全ブロックで再現した。

原データ master-gain-probe.json に全実行順・実測値・burn-in時間・対応差・t値・p値・信頼区間・係数走査・source/binary SHA-256・絶対時刻を保存した。再現ソースはmaster-gain-probe.rs、build-master-gain-probe.py、master-gain-probe.py。

## 再現資料

- [全ブロック・順序・統計量・コンパイラ情報](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/A14-gain-proxy/measurements.json)。
- [master-gain-probe.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/A14-gain-proxy/master-gain-probe.rs)。
- [build-master-gain-probe.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/A14-gain-proxy/build-master-gain-probe.py)。
- [master-gain-probe.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/A14-gain-proxy/master-gain-probe.py)。
- [公開用ソースhash](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/A14-gain-proxy/published-source-sha256.json)。import先・入出力の作業用ルートを相対表記またはプレースホルダーへ置き換え、実測時の元ソースhashは測定JSONへ保存。

実行用Pythonから参照する `baseline/scripts/bench-standard.py` は固定main `d937f28`のものを用いる。
