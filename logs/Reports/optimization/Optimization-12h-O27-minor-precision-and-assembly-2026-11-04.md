# O27: 精度と命令列まで確認した小規模候補

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 調査した課題

発振器の系列処理で大きい改善が得られたため、ここに挙げる候補は精度と生成命令の確認までを実施した。命令数の削減を、そのまま処理時間の短縮とは解釈しない。

[[logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/oscillator-minor-candidates.png|alt=候補ごとの処理変更と検証]]

| 候補 | 狙いと変更 | 確認結果 |
|---|---|---|
| LUT終端の余分セル | DetuneとSine表の末尾を1個ずつ複製し、補間時の上端クランプを除く。生成器も更新し、データは合計16 bytes増加。 | 補間の命令列からcmpとcmovbが1個ずつ消えた。31発振器テスト、Miriの境界テスト、12急変音声条件が成功。音声差はf64/f32とも0。 |
| 位相3点の安定ソート木 | 単調増加・減少なら2比較、局所極値なら3比較で並べ替える。同値と±0の順序を維持する。 | 4,096組の並び順と81,920組のADAA境界計算がビット一致。12急変音声条件もf64/f32とも0差。単調時のucomisdは2個。 |
| 通常波形の部分SIMD変換 | 4係数のうちc0/c1だけを2個同時にf64へ変換し、Hornerの依存鎖の先頭c3/c2は従来どおりとする。 | 実ループの変換はcvtps2pd 4個とcvtss2sd 8個。72種類の多段位相変調音声条件がf64/f32とも数値として全サンプル一致。31発振器テストとMiri境界テストが成功。 |
| 2点のF2同時計算 | 2階ADAAの3点のうち2点の原始関数をSSE2の2レーンで同時にHorner評価する。演算順は各レーンで維持する。 | 81,920組のADAA境界計算と12急変音声条件でf64/f32とも数値として全サンプル一致。31発振器テストが成功。 |

通常波形の部分SIMD案は、O19の演算順変更による誤差と、全4係数のSIMD変換による単音の悪化を踏まえて作成した。F2の同時計算は、位相を並べ替えるSSE2案（O23）と区別する。

## 再現資料

- LUT終端: [差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/lut-padding.patch)、[命令集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/lut-padding-instructions.json)、[変更前命令](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/lut-padding-before.asm)、[変更後命令](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/lut-padding-after.asm)、[音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/lut-padding-stress/audio.json)
- 安定ソート: [差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/adaptive-sort.patch)、[順序](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/adaptive-sort-order.json)、[ADAA境界](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/adaptive-sort-edges.json)、[命令](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/adaptive-sort.asm)、[音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/adaptive-sort-stress/audio.json)
- 部分SIMD: [差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/simd-cubic-hybrid.patch)、[命令](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/simd-cubic-hybrid.asm)、[音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/simd-cubic-hybrid-steep/audio.json)
- F2対処理: [差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/p2-pair.patch)、[ADAA境界](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/p2-pair-edges.json)、[音声](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O27-minor-precision-and-assembly/p2-pair-current-stress/audio.json)
