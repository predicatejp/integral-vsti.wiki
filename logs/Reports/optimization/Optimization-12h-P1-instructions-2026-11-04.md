# P1: 実行命令数から残った処理を調べる

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と方法

時間短縮の後も残る処理を特定するため、固定基準27ecc45と第4統合候補1982652の実行命令をCallgrind 3.19.0で数えた。C4の20ブロック性能比較で使ったものと同じソース・ハーネス・実行ファイルを使用した。

48 kHz、256サンプル、4秒分生成。標準ハーネスの初期化・2秒分の準備・burn-in・本測定を含むプロセス全体の命令数である。各実行のburn-inは1周だった。動的計装により実行時間が変わるため、ここでは処理時間を比較せず、C4の対応比較を速度の判断に使う。

## 結果

[[logs/assets/optimization-12h-2026-11-04/P1-instructions/instructions.png|alt=総実行命令数の比と候補の関数別内訳]]

| ケース | 基準命令数 | 候補命令数 | 減少率 |
| --- | ---: | ---: | ---: |
| pm | 2,432,152,977 | 1,937,145,516 | 20.35% |
| saw-chords | 4,982,589,566 | 3,058,576,334 | 38.61% |
| soft-bass | 1,097,735,750 | 739,884,509 | 32.60% |
| auto-resonance | 5,510,821,098 | 3,451,255,390 | 37.37% |

Voiceの分類には、コンパイラーがその関数へ展開したEnvelope・Filterなどのコードも含まれる。別関数へ展開されたコードとの区分は、論理的なDSP段の消費時間そのものではない。

位相変調の候補では、周波数・ユニゾンの設定確認であるrefresh_frequencyが全命令の約7.9%を占めた。設定が変わらないサンプル区間で準備をまとめるO22と、実ユニゾン数の繰り返し計算を省くO20を次の削減対象とした。ADAAのテーブル補間・差商も大きな比率を占めるため、Sine専用近似と補間のSIMD化を並行して検討する。

## 再現

C4の比較パッチと標準ハーネスで同じ実行ファイルをビルドし、次のコマンドを各実装・ケースへ適用する。

```sh
valgrind --tool=callgrind --callgrind-out-file=profile.callgrind   ./standard 48000 256 4 phase-mod-bell 10
callgrind_annotate --threshold=100 --auto=no profile.callgrind
```

[速度の比較とソースパッチ](Optimization-12h-C4-combined-2026-11-04)

- [baseline-auto-resonance.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-auto-resonance.callgrind.gz)
- [baseline-auto-resonance.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-auto-resonance.log)
- [baseline-auto-resonance.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-auto-resonance.txt)
- [baseline-pm.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-pm.callgrind.gz)
- [baseline-pm.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-pm.log)
- [baseline-pm.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-pm.txt)
- [baseline-saw-chords.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-saw-chords.callgrind.gz)
- [baseline-saw-chords.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-saw-chords.log)
- [baseline-saw-chords.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-saw-chords.txt)
- [baseline-soft-bass.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-soft-bass.callgrind.gz)
- [baseline-soft-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-soft-bass.log)
- [baseline-soft-bass.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/baseline-soft-bass.txt)
- [c4-auto-resonance.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-auto-resonance.callgrind.gz)
- [c4-auto-resonance.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-auto-resonance.log)
- [c4-auto-resonance.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-auto-resonance.txt)
- [c4-pm.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-pm.callgrind.gz)
- [c4-pm.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-pm.log)
- [c4-pm.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-pm.txt)
- [c4-saw-chords.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-saw-chords.callgrind.gz)
- [c4-saw-chords.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-saw-chords.log)
- [c4-saw-chords.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-saw-chords.txt)
- [c4-soft-bass.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-soft-bass.callgrind.gz)
- [c4-soft-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-soft-bass.log)
- [c4-soft-bass.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/c4-soft-bass.txt)
- [instructions.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P1-instructions/instructions.json)
