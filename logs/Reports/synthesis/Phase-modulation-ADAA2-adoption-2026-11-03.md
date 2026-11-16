# 位相変調の2階ADAA標準採用と検証（2026-11-03）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

位相変調を受ける周期波に2階ADAAを標準適用する。Osc2→Osc1とOsc3→Osc2の各経路で、対応するFMが非ゼロなら有効とする。瞬間的なモジュレータ出力のゼロ交差では解除しない。FM=0では通常の波形読出しを使用する。

## 実装

ユニゾンごとに直前2点の変調後位相を保持する。周期を跨ぐ差商の距離を保つため、変調量を折り返す前の位相を使い、保持位相の折返し量だけを全履歴へ反映する。Note On、波形、有効ユニゾン数の変更では履歴を初期化する。

周期波の1階・2階原始関数を共有の静的テーブルとして格納する。1階原始関数は2階ADAAで2点が接近したときの安定な差商に使用する。全3点が接近した区間は局所多項式、区間境界を跨ぐ場合は数値積分で桁落ちを避ける。共有データは133,190,464 byte（約127 MiB）。

位相変調の音色とエイリアスの比較は[ADAA評価](Phase-modulation-ADAA-evaluation-2026-11-03)、FM=0の特性は[無変調時の周波数特性](Phase-modulation-ADAA2-unmodulated-response-2026-11-03)を参照。

## UI

784×560 pxの操作盤。

[[logs/assets/pm-adaa2-adoption-2026-11-03/gui-panel.png|alt=ADAA2採用後の操作盤]]

## 機能検証

- Rust単体テスト100件成功。独立した解析的Fourier原始関数との2段変調照合、位相折返し、ユニゾン数変更、FMの有効化・解除、再ノートオンを検証。
- Format・Clippy成功。
- SDKヘッダを使用するABI・GUI検証成功。float32/float64、変調のオートメーション、状態保存・復元、100回のインスタンス生成・破棄、ノブ操作を含む。
- SDK Validatorは47件成功、失敗0件。
- Windows x86_64 MSVC版のビルド、ZIP全ファイルのCRC、PE形式・アーキテクチャ、build-infoのコミット一致を確認。
- Miriで原始関数テーブルと位相履歴の計3テスト成功。

## 標準性能回帰測定

変更前は`172de777f71ed77e85628907c74156534a89035d`、変更後は`f8bd4912c1e19916cf6cb4e74f16e2b5fb1e9b30`。PR先頭`0e83055596ac8675fb29e32e76e3653a6b3d0364`では説明位置とMiri対象のテスト属性を調整している。

Intel Core i9-14900K、Linux x86_64、Rust 1.99.1、48 kHz、256サンプル/ブロック。標準21ケース、変更前後の対応10ブロック、CPU 0固定。各ブロック内の42実行を無作為化（seed=2026110303）、ブロック間は5秒休止。各ケースは音源準備と4秒分の演奏を最低1周処理してburn-inし、最低実時間10msを確保した後、4秒分の生成時間を測定。

対応のある両側t検定、自由度9、21比較にHolm補正、α=0.05。差は「変更後−変更前」。単位はステレオ出力1フレーム当たりns、±は標本SD、CIはケースごとの95%信頼区間。

| ケース | 前：平均±SD | 後：平均±SD | 変化率 | 差：平均±SD | 差の95% CI | t | p | Holm p |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: |
| `sine-mono` | 36.66 ± 0.20 | 38.14 ± 0.33 | +4.05% | 1.49 ± 0.37 | [1.22, 1.75] | 12.788 | 4.47e-07 | 4.47e-06 |
| `saw-bass` | 61.05 ± 0.12 | 62.24 ± 0.09 | +1.96% | 1.19 ± 0.16 | [1.08, 1.31] | 23.728 | 2e-09 | 2.9e-08 |
| `triangle-pluck` | 110.36 ± 0.19 | 115.08 ± 0.44 | +4.28% | 4.72 ± 0.56 | [4.32, 5.12] | 26.612 | 7.22e-10 | 1.16e-08 |
| `square-lead` | 61.11 ± 0.09 | 62.45 ± 0.46 | +2.19% | 1.34 ± 0.47 | [1.00, 1.67] | 9.017 | 8.41e-06 | 5.89e-05 |
| `saw-chords` | 349.66 ± 0.40 | 364.87 ± 0.96 | +4.35% | 15.21 ± 0.92 | [14.55, 15.87] | 52.191 | 1.75e-12 | 3.5e-11 |
| `slow-pad` | 450.99 ± 2.42 | 465.13 ± 1.16 | +3.14% | 14.14 ± 2.63 | [12.26, 16.02] | 17.007 | 3.77e-08 | 4.15e-07 |
| `three-osc-keys` | 292.22 ± 1.31 | 304.88 ± 1.25 | +4.33% | 12.66 ± 1.95 | [11.27, 14.06] | 20.530 | 7.21e-09 | 8.65e-08 |
| `phase-mod-bell` | 134.17 ± 1.19 | 181.76 ± 0.35 | +35.46% | 47.58 ± 1.26 | [46.68, 48.49] | 118.993 | 1.06e-15 | 2.23e-14 |
| `soft-x1-off` | 90.30 ± 0.07 | 92.23 ± 0.27 | +2.15% | 1.94 ± 0.28 | [1.74, 2.14] | 21.655 | 4.5e-09 | 5.85e-08 |
| `soft-x2-first` | 129.09 ± 0.36 | 130.13 ± 0.34 | +0.81% | 1.04 ± 0.45 | [0.72, 1.37] | 7.244 | 4.85e-05 | 0.000242 |
| `soft-x4-second` | 179.42 ± 3.62 | 179.91 ± 0.34 | +0.27% | 0.49 ± 3.72 | [-2.17, 3.15] | 0.414 | 0.689 | 1 |
| `hard-x2-second` | 120.58 ± 0.95 | 120.58 ± 0.14 | +0.00% | 0.00 ± 1.05 | [-0.75, 0.75] | 0.008 | 0.994 | 1 |
| `idle-pad` | 123.91 ± 0.96 | 141.55 ± 0.76 | +14.23% | 17.64 ± 1.28 | [16.72, 18.55] | 43.584 | 8.8e-12 | 1.58e-10 |
| `auto-cutoff` | 368.05 ± 5.04 | 381.61 ± 2.97 | +3.69% | 13.56 ± 5.02 | [9.97, 17.15] | 8.546 | 1.3e-05 | 7.8e-05 |
| `auto-resonance` | 406.76 ± 0.68 | 420.92 ± 1.71 | +3.48% | 14.16 ± 1.88 | [12.81, 15.50] | 23.823 | 1.93e-09 | 2.9e-08 |
| `auto-drive` | 791.15 ± 3.54 | 803.92 ± 3.67 | +1.61% | 12.77 ± 6.29 | [8.27, 17.27] | 6.420 | 0.000122 | 0.000489 |
| `auto-mix` | 782.78 ± 2.01 | 795.11 ± 1.53 | +1.58% | 12.34 ± 3.06 | [10.15, 14.52] | 12.768 | 4.53e-07 | 4.47e-06 |
| `auto-pan` | 396.66 ± 0.76 | 412.19 ± 1.64 | +3.91% | 15.53 ± 1.15 | [14.70, 16.35] | 42.557 | 1.09e-11 | 1.85e-10 |
| `auto-volume` | 380.11 ± 3.71 | 394.77 ± 2.93 | +3.86% | 14.66 ± 4.11 | [11.72, 17.61] | 11.272 | 1.31e-06 | 1.05e-05 |
| `auto-width` | 394.47 ± 6.86 | 406.08 ± 1.37 | +2.94% | 11.61 ± 7.35 | [6.35, 16.87] | 4.993 | 0.000746 | 0.00224 |
| `auto-phase-mod` | 164.89 ± 1.17 | 214.12 ± 2.51 | +29.85% | 49.22 ± 3.02 | [47.06, 51.38] | 51.543 | 1.96e-12 | 3.72e-11 |

ADAA2の処理追加により、位相変調の2ケースは約30〜35%増加した。無変調の通常発音7ケースは約2〜4.4%増加、無音時間を含む`idle-pad`は14.23%増加した。21ケース中19ケースで処理時間の増加が検出され、2ケースは有意差を検出しなかった。無変調19ケースの出力fingerprintは一致し、位相変調2ケースはADAA2適用により変化した。

この測定はADAA2採用時の追加コストを示す。性能改善の合格判定として扱わない。休止と無作為化はドリフトを抑えるが、ブロック間の独立性を保証するものではない。差の正規性・自己相関の診断、中央値・最小最大・全測定値・実行順は以下のJSONに保存した。

- [performance.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-adoption-2026-11-03/performance.json)
- [performance.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-adoption-2026-11-03/performance.log)
- [tests.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-adoption-2026-11-03/tests.log)
- [clippy.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-adoption-2026-11-03/clippy.log)
- [gui.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-adoption-2026-11-03/gui.log)
- [validator.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-adoption-2026-11-03/validator.log)
- [windows.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-adoption-2026-11-03/windows.log)
- [miri.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-adoption-2026-11-03/miri.log)
- [miri-history.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/pm-adaa2-adoption-2026-11-03/miri-history.log)
