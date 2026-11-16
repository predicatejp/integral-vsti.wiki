# O17: 通常Sine読出しのSSE2並列化

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

2個のユニゾン位相について、象限判定・折返し・整数テーブル位置・補間をSSE2で同時に計算する。テーブルの4値は個別に読み、補間部分は2要素のpacked演算とする。末尾が奇数個なら従来のスカラー計算を使う。基点は`696e505`。

## 速度

Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。10ブロックで変更前後を無作為な順序で実行し、各実行10 ms以上のburn-in、ブロック間5秒。対応のある両側t検定と同時測定ケース全体のHolm補正を使い、有意水準は0.05。±は標準偏差。外れ値の除去は行わない。

追加ケースは標準和音からSine・Unison=2/3/5/7・Detune=15cent・Width=70%へ変更した。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 36.910 ± 0.221 | 43.156 ± 0.140 | 6.246 ± 0.212 | +16.92% | 93.298 (9) | 6.626e-14 |
| saw-chords | 366.424 ± 0.948 | 379.215 ± 2.061 | 12.791 ± 2.220 | +3.49% | 18.219 (9) | 8.254e-08 |
| phase-mod-bell | 174.782 ± 0.590 | 179.893 ± 0.640 | 5.111 ± 1.030 | +2.92% | 15.684 (9) | 2.297e-07 |
| sine-unison-2 | 303.220 ± 4.292 | 308.166 ± 1.846 | 4.946 ± 4.911 | +1.63% | 3.185 (9) | 0.0111 |
| sine-unison-3 | 310.869 ± 0.998 | 336.359 ± 1.050 | 25.490 ± 1.487 | +8.20% | 54.206 (9) | 7.467e-12 |
| sine-unison-5 | 330.845 ± 0.699 | 346.268 ± 0.885 | 15.423 ± 1.117 | +4.66% | 43.657 (9) | 4.335e-11 |
| sine-unison-7 | 350.644 ± 1.124 | 348.602 ± 0.871 | -2.042 ± 1.775 | -0.58% | -3.638 (9) | 0.01083 |

[[logs/assets/optimization-12h-2026-11-04/O17-simd-sine/simd-sine.png|alt=速度差]]

7-unisonの0.58%短縮に対し、Sine単音は16.92%、Saw和音は3.49%、PMベルは2.92%悪化した。2/3/5-unisonも悪化しており、この実装は採用しない。

## 精度

31個のOscillatorテストが成功した。Sineの100,100組の入力で2要素出力がスカラー計算とbit単位で一致し、そのうち1,124組はMiriでも確認した。7測定ケースの音声指紋も完全一致した。

[全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O17-simd-sine/simd-sine.json)・[実装差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O17-simd-sine/simd-sine.patch)・[追加測定ケース](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O17-simd-sine/sine-unison-suite.patch)
