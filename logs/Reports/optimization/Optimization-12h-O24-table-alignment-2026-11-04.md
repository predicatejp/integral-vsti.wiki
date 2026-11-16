# O24: 波形・原始関数テーブルの64バイト整列

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と変更

通常波形は16バイト、ADAAの2階原始関数は48バイトの係数セルを読む。共有バイナリデータを64バイトへ明示整列し、SIMD読出しやキャッシュライン跨ぎを改善できるか検証した。`#[repr(align(64))]`の静的配列を介し、元のバイト列と演算は維持する。変更前の実バイナリでは通常波形の先頭は16バイト境界、ADAAの先頭は8バイト境界だった。変更後は両方64バイト境界に置かれ、データの二重コピーは生じていない。

## 測定

Intel Core i9-14900K、CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256 samples、4秒分生成。10ブロック内で変更前後を無作為順に実行し、各実行10 ms以上burn-in、ブロック間5秒。対応のある両側t検定、全ケースのHolm補正、有意水準0.05。±は標準偏差。外れ値を除去しない。比較元は`696e505`。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| sine-mono | 37.061 ± 0.294 | 36.851 ± 0.051 | -0.210 ± 0.301 | -0.57% | -2.206 (9) | 0.2231 |
| saw-bass | 61.707 ± 0.126 | 61.766 ± 0.292 | 0.059 ± 0.322 | +0.10% | 0.578 (9) | 1 |
| saw-chords | 364.824 ± 1.754 | 364.347 ± 0.925 | -0.477 ± 1.962 | -0.13% | -0.769 (9) | 1 |
| slow-pad | 466.323 ± 1.299 | 467.062 ± 2.503 | 0.739 ± 2.586 | +0.16% | 0.903 (9) | 1 |
| phase-mod-bell | 175.064 ± 0.622 | 176.070 ± 0.693 | 1.006 ± 0.944 | +0.57% | 3.372 (9) | 0.04941 |
| auto-phase-mod | 206.364 ± 1.042 | 207.477 ± 1.667 | 1.114 ± 1.510 | +0.54% | 2.332 (9) | 0.2231 |

[[logs/assets/optimization-12h-2026-11-04/O24-table-alignment/aligned-tables.png|alt=64バイト整列の速度比較]]

PMベルは0.575%有意に遅くなり、他5ケースは有意差を検出しなかった。全測定ケースの音声fingerprintは一致した。配置の改善だけで速度は改善しなかったため、この変更は採用しない。

[全ブロックと統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O24-table-alignment/aligned-tables.json) / [測定ソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O24-table-alignment/aligned-tables.patch)
