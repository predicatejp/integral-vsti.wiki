# O6: 位相変調ADAAのF2履歴再利用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

## 課題と方法

2階ADAAは現在位相と直前2位相で同じF2表を読む。過去2値をユニゾンごとに保持し、現在値だけ読む方式を比較した。位相の周期補正は周期的な原始関数に影響しない。帯域・波形・周波数変更時にはキャッシュを無効化し、同じ現在帯域の値を再取得する。silent advance後も無効化して再開時に充填する。基点は`696e505`。

Intel Core i9-14900K CPU 0固定、Rust 1.99.1、opt-level=3、codegen-units=16、48 kHz、256サンプル、4秒分生成。10ブロックで変更前後を無作為な順序で実行し、各実行10 ms以上のburn-in、ブロック間5秒。対応のある両側t検定と同時測定ケース全体のHolm補正を使い、有意水準は0.05。±は標準偏差。外れ値の除去は行わない。

## V1: 配列で返すキャッシュ

Optionで有効性を表し、出力値と更新履歴を配列で返す。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| phase-mod-bell | 174.968 ± 0.382 | 190.564 ± 0.620 | 15.596 ± 0.828 | +8.91% | 59.597 (9) | 1.063e-12 |
| auto-phase-mod | 206.405 ± 1.110 | 219.104 ± 1.037 | 12.699 ± 1.309 | +6.15% | 30.679 (9) | 2.034e-10 |

[[logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache.png|alt=速度差]]

[全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache.json)・[実装差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache-v1.patch)

## V2: 参照で履歴を更新

有効フラグを分離し、可変参照で履歴を更新する。戻り値は音声サンプルだけとする。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| phase-mod-bell | 174.782 ± 0.904 | 182.848 ± 0.804 | 8.066 ± 1.339 | +4.61% | 19.054 (9) | 1.391e-08 |
| auto-phase-mod | 205.503 ± 0.857 | 211.920 ± 0.450 | 6.417 ± 0.934 | +3.12% | 21.720 (9) | 8.762e-09 |

[[logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache-v2.png|alt=速度差]]

[全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache-v2.json)・[実装差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache-v2.patch)

## V3: 時間順の差商

広い位相区間では並び替えを省き、時間順の2差商を計算する。近接区間では元の順序を保証する安定式へ戻す。

| ケース | 変更前 ns/frame | 変更後 ns/frame | 差 ns/frame | 変化率 | t (df) | Holm p |
|---|---:|---:|---:|---:|---:|---:|
| phase-mod-bell | 174.653 ± 0.464 | 181.813 ± 0.339 | 7.160 ± 0.359 | +4.10% | 63.070 (9) | 6.39e-13 |
| auto-phase-mod | 205.715 ± 0.838 | 211.404 ± 0.840 | 5.689 ± 1.113 | +2.77% | 16.162 (9) | 5.89e-08 |

[[logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache-v3.png|alt=速度差]]

[全統計量](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache-v3.json)・[実装差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache-v3.patch)

## 精度と結論

V1のstress最大差は1.05×10⁻⁶、V3は1.99×10⁻⁵で目標を満たした。V2/V3では32テストが成功した。各案ともPMベルとauto-PMが有意に悪化し、V1は約6〜9%、V2は3〜5%、V3は3〜4%遅くなった。F2読出し削減分より履歴メモリ・再配置・有効性管理の負荷が大きく、この方式は採用しない。

[初版stress精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache-audio/audio.json)・[V3 stress精度](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/O6-primitive-cache/primitive-cache-v3-stress/audio.json)
