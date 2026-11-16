# P2: 系列生成を含む統合候補の命令・メモリー・分岐

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と条件

定常区間の系列生成で設定確認を省いた後、残る負荷を特定する。基準27ecc45と統合候補cbdd7d2を、同じ系列呼出しハーネスで比較した。基準に系列メソッドがない場合だけ、同じサンプル順で1サンプルずつ呼ぶ。ソース差分・バイナリとハーネスのSHA-256を添付する。

Valgrind 3.19.0 Callgrind、48 kHz、256サンプル、4秒分生成、準備2秒分と1周のburn-in。集計にはプロセス初期化も含む。**動的計装下の命令数であり、CPU処理時間の測定ではない。** 速度は別途の対応比較で判定する。

## 結果

[[logs/assets/optimization-12h-2026-11-04/P2-instructions/instructions.png|alt=命令・読み書き・分岐の削減率と候補の関数別命令内訳]]

| ケース | 命令削減 | 読取り削減 | 書込み削減 | 条件分岐削減 | 模擬D1読取りミスの変化 |
| --- | ---: | ---: | ---: | ---: | ---: |
| phase-mod-bell | 44.55% | 45.08% | 42.34% | 43.89% | +6.36% |
| saw-chords | 57.42% | 57.47% | 71.06% | 59.70% | -2.54% |
| soft-bass | 50.29% | 49.87% | 52.65% | 49.78% | -13.26% |
| auto-resonance | 45.49% | 37.82% | 49.02% | 47.34% | -20.22% |

命令数は44.55〜57.42%、データ書込みは42.34〜71.06%減った。位相変調ではテーブル読み取りの模擬D1ミスが6.36%増えており、命令削減がそのまま時間短縮率になるわけではない。Voice単位の系列処理と、位相変調用テーブルの参照局所性を次の検討対象とする。

Voiceの分類にはインライン展開されたEnvelope・Filter等も含まれる。分類は機械語上の関数であり、論理的なDSP段の時間配分を示すものではない。キャッシュと分岐予測はCallgrindのモデル値である。LLは実機情報の12-wayを18-wayへ変換した37,748,736バイトのモデルとなるため、実機のキャッシュミス数として扱わない。

## 再現

```sh
valgrind --tool=callgrind --cache-sim=yes --branch-sim=yes \
  --callgrind-out-file=profile.callgrind ./standard 48000 256 4 phase-mod-bell 10
callgrind_annotate --show=Ir --sort=Ir --threshold=100 --auto=no profile.callgrind
```

- [baseline-auto-resonance.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-auto-resonance.callgrind.gz)
- [baseline-auto-resonance.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-auto-resonance.log)
- [baseline-auto-resonance.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-auto-resonance.txt)
- [baseline-phase-mod-bell.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-phase-mod-bell.callgrind.gz)
- [baseline-phase-mod-bell.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-phase-mod-bell.log)
- [baseline-phase-mod-bell.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-phase-mod-bell.txt)
- [baseline-saw-chords.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-saw-chords.callgrind.gz)
- [baseline-saw-chords.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-saw-chords.log)
- [baseline-saw-chords.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-saw-chords.txt)
- [baseline-soft-bass.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-soft-bass.callgrind.gz)
- [baseline-soft-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-soft-bass.log)
- [baseline-soft-bass.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline-soft-bass.txt)
- [baseline.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/baseline.patch)
- [c9-auto-resonance.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-auto-resonance.callgrind.gz)
- [c9-auto-resonance.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-auto-resonance.log)
- [c9-auto-resonance.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-auto-resonance.txt)
- [c9-phase-mod-bell.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-phase-mod-bell.callgrind.gz)
- [c9-phase-mod-bell.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-phase-mod-bell.log)
- [c9-phase-mod-bell.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-phase-mod-bell.txt)
- [c9-saw-chords.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-saw-chords.callgrind.gz)
- [c9-saw-chords.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-saw-chords.log)
- [c9-saw-chords.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-saw-chords.txt)
- [c9-soft-bass.callgrind.gz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-soft-bass.callgrind.gz)
- [c9-soft-bass.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-soft-bass.log)
- [c9-soft-bass.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9-soft-bass.txt)
- [c9.patch](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/c9.patch)
- [counts.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P2-instructions/counts.json)
