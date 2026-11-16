# 位相変調ADAAの原始関数テーブル縮小（2026-11-03）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

1階原始関数（F1）の独立テーブルを廃止し、2階原始関数（F2）の微分からF1と生波形を求める。大きい帯域テーブルは奇対称性で半周期に折り畳み、小さい4096区間のテーブルは参照速度のため全周期を保持する。

| 共有データ | 変更前 | 変更後 |
| --- | ---: | ---: |
| F1 | 60,541,120 bytes | 0 |
| F2 | 72,649,344 bytes | 41,440,416 bytes |
| 合計 | 133,190,464 bytes（127.020 MiB） | 41,440,416 bytes（39.521 MiB） |

**91,750,048 bytes（87.500 MiB）、68.886%削減**。倍音数・帯域・サンプリング密度・f64係数の精度を維持する。

折り畳むテーブルは生成時にF2の一次式成分を除き、F2(0)=F2(1/2)=0へ揃える。F2の2階微分である生波形はこの補正では変わらない。各テーブルに終端セルを1個置き、端点でのインデックスクランプを除く。小テーブル／大テーブルはサンプル評価の入り口で選び、係数読出しごとの分岐を避ける。保証された値域でi32へ変換し、奇対称の反転は符号ビットで行う。近接点の差商・三角形求積の処理を維持する。

## 比較対象

変更前：`e308efa9c8575c291714328efa49383d99474342`（main）。
変更後：`d796c5e2241e88679075a73afbd53201e70f5366`。

性能計測時点はコミット前で、JSONにソース／バイナリのSHA-256を記録した。最終コミットのDSPは計測版と同じで、その後のソース差分はコメントと数値積分テストのMiri除外属性である。

## 波形の照合

### 原始関数・差商の境界走査

4波形、27の倍音数候補H、周波数比0.1/H・0.45/H・0.475/H・0.5/Hとその両隣の浮動小数点値。11種類の位相幅（0、1e−12、1e−8、基準区間幅1/Nの0.00009／0.5／0.999／1.001／2倍（N=max(4096,8H)を4の倍数へ切り上げ）、0.01／0.5／4周期）を走査した。各条件512点、計7,128条件・3,649,536点。seed=20261103。ランダム位相に加え、1/4・1/2・1周期の境界近傍、負位相、重複点を含める。

基準は変更前のADAA出力。相対誤差は各条件512点の誤差RMS／参照RMSとした。表の各列は、その波形の全条件中の最大値である。

| 波形 | 最大相対RMS誤差 | 最大点誤差 |
| --- | ---: | ---: |
| Sine | -337.27 dB | 2.220446e-16 |
| Triangle | -104.40 dB | 8.000628e-05 |
| Square | -99.83 dB | 0.0002033973 |
| Sawtooth | -101.05 dB | 8.3053566e-05 |

全条件で相対RMSの許容値−80 dBを下回った。点誤差とRMS誤差は区別する。

### Osc3→Osc2→Osc1の接続

全4キャリア波形×4モジュレータ波形、44.1／48／192 kHz、基本周波数8.1758／55／440／3520／12543.854 Hz、変調深さ0／0.1／1／2周期、Osc1ユニゾン1／7、Detune=25 centで比較した。Osc2は選択したモジュレータ波形、Osc3は次の波形を使用し、各版自身の出力で次段を変調する。4096サンプル、途中2048サンプルでPhase=Zeroの再Note Onを行う。

基本1920条件に、周波数440×2^(4 sin(n/1024)) Hzと、256サンプルで0→2周期へ増加後256サンプルは0.2周期を保つ変調量変化を組み合わせた96条件を追加した。計2016条件・8,257,536フレーム。比較信号はOsc1のユニゾンを加算した生波形。後段音量・フィルタによるマスキングを使わず比較する。

| キャリア波形 | 最大相対RMS誤差 | 最大点誤差 |
| --- | ---: | ---: |
| Sine | -151.72 dB | 3.871564e-06 |
| Triangle | -134.93 dB | 1.6533632e-05 |
| Square | -137.82 dB | 2.4235863e-05 |
| Sawtooth | -134.77 dB | 4.9456372e-05 |

## 性能

Intel Core i9-14900K、Linux x86_64、Rust 1.99.1、opt-level=3、panic=abort、codegen-units=16。48 kHz、ホストブロック256、4秒分の音声生成の実行時間を測定した。

標準19ケースに、Sine／Triangle／Square／SawtoothのPM演奏をUnison=1／3で8ケース追加。さらに同じ演奏を4オクターブ下げた8ケースで大きい折り畳みテーブルも測定した。PMケースの設定は標準phase-mod-bellを基に3発振器を指定波形とし、Detune=25 cent。低音ケースはMIDIノート12〜24、通常PMケースは60〜72。Osc2 Tune=1200 cent、Osc3 Tune=1900 cent、FM=30%／10%。

35ケース×前後2版、対応10ブロック。各ブロック内の70実行を無作為化（seed=2026110312）、CPU 0固定、ブロック間5秒休止。各実行は音源準備と本測定の演奏を最低1周、実時間10ms以上burn-inしてから測定する。

対応のある両側t検定、自由度9、35比較のHolm補正、α=0.05。差は後−前、単位はステレオ1フレーム当たりns。±は標本SD、CIはケース単位の95%信頼区間。

| ケース | 前：平均±SD | 後：平均±SD | 変化率 | 差：平均±SD | 差の95% CI | t | p | Holm p |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: |
| `sine-mono` | 36.77 ± 0.06 | 36.85 ± 0.09 | +0.21% | 0.08 ± 0.08 | [0.02, 0.14] | 3.052 | 0.0138 | 0.206 |
| `saw-bass` | 61.46 ± 0.12 | 61.61 ± 0.20 | +0.24% | 0.15 ± 0.20 | [0.00, 0.29] | 2.317 | 0.0457 | 0.64 |
| `triangle-pluck` | 113.00 ± 0.35 | 112.85 ± 0.10 | -0.14% | -0.15 ± 0.38 | [-0.43, 0.12] | -1.291 | 0.229 | 1 |
| `square-lead` | 61.04 ± 0.06 | 60.98 ± 0.13 | -0.09% | -0.06 ± 0.14 | [-0.16, 0.04] | -1.307 | 0.224 | 1 |
| `saw-chords` | 362.92 ± 0.86 | 362.17 ± 0.94 | -0.20% | -0.74 ± 1.57 | [-1.87, 0.38] | -1.498 | 0.168 | 1 |
| `slow-pad` | 464.20 ± 1.22 | 463.80 ± 2.41 | -0.09% | -0.40 ± 3.43 | [-2.85, 2.06] | -0.366 | 0.723 | 1 |
| `three-osc-keys` | 303.90 ± 1.15 | 304.12 ± 0.67 | +0.07% | 0.22 ± 1.47 | [-0.83, 1.28] | 0.481 | 0.642 | 1 |
| `phase-mod-bell` | 182.18 ± 1.67 | 174.40 ± 0.36 | -4.27% | -7.78 ± 1.87 | [-9.12, -6.45] | -13.190 | 3.43e-07 | 6.51e-06 |
| `soft-bass` | 86.07 ± 0.18 | 86.22 ± 0.52 | +0.18% | 0.16 ± 0.42 | [-0.14, 0.46] | 1.204 | 0.259 | 1 |
| `hard-lead` | 71.94 ± 0.26 | 71.87 ± 0.16 | -0.09% | -0.06 ± 0.31 | [-0.29, 0.16] | -0.659 | 0.526 | 1 |
| `idle-pad` | 138.40 ± 0.99 | 139.76 ± 2.98 | +0.98% | 1.36 ± 3.53 | [-1.16, 3.89] | 1.220 | 0.254 | 1 |
| `pm-sine-u1` | 181.50 ± 0.20 | 174.50 ± 0.50 | -3.85% | -7.00 ± 0.46 | [-7.32, -6.67] | -48.081 | 3.65e-12 | 9.49e-11 |
| `pm-sine-u3` | 241.89 ± 0.40 | 224.66 ± 0.37 | -7.12% | -17.23 ± 0.41 | [-17.53, -16.94] | -133.717 | 3.72e-16 | 1.3e-14 |
| `pm-triangle-u1` | 208.88 ± 0.31 | 198.37 ± 1.00 | -5.03% | -10.51 ± 1.05 | [-11.26, -9.76] | -31.544 | 1.59e-10 | 3.49e-09 |
| `pm-triangle-u3` | 285.54 ± 0.49 | 261.19 ± 0.63 | -8.53% | -24.35 ± 0.67 | [-24.83, -23.87] | -114.975 | 1.45e-15 | 4.92e-14 |
| `pm-square-u1` | 212.65 ± 0.37 | 202.86 ± 0.29 | -4.61% | -9.79 ± 0.59 | [-10.21, -9.38] | -52.865 | 1.56e-12 | 4.21e-11 |
| `pm-square-u3` | 288.41 ± 0.86 | 265.12 ± 0.33 | -8.08% | -23.30 ± 0.99 | [-24.00, -22.59] | -74.750 | 6.94e-14 | 2.01e-12 |
| `pm-saw-u1` | 207.23 ± 0.46 | 197.86 ± 0.48 | -4.52% | -9.37 ± 0.55 | [-9.76, -8.97] | -54.150 | 1.26e-12 | 3.52e-11 |
| `pm-saw-u3` | 281.07 ± 0.26 | 258.11 ± 0.92 | -8.17% | -22.96 ± 0.88 | [-23.59, -22.33] | -82.481 | 2.87e-14 | 9.17e-13 |
| `pm-deep-sine-u1` | 179.83 ± 0.84 | 172.75 ± 0.83 | -3.93% | -7.08 ± 0.29 | [-7.28, -6.87] | -77.405 | 5.07e-14 | 1.52e-12 |
| `pm-deep-sine-u3` | 239.71 ± 0.23 | 221.27 ± 0.39 | -7.69% | -18.44 ± 0.53 | [-18.82, -18.06] | -109.807 | 2.19e-15 | 7.22e-14 |
| `pm-deep-triangle-u1` | 199.20 ± 0.19 | 192.18 ± 0.31 | -3.52% | -7.02 ± 0.28 | [-7.22, -6.82] | -78.973 | 4.24e-14 | 1.31e-12 |
| `pm-deep-triangle-u3` | 264.89 ± 0.57 | 253.80 ± 0.73 | -4.19% | -11.10 ± 0.98 | [-11.80, -10.39] | -35.672 | 5.29e-11 | 1.22e-09 |
| `pm-deep-square-u1` | 209.26 ± 1.07 | 203.27 ± 0.64 | -2.86% | -5.99 ± 1.25 | [-6.89, -5.10] | -15.213 | 9.98e-08 | 2e-06 |
| `pm-deep-square-u3` | 272.55 ± 0.60 | 263.62 ± 0.29 | -3.28% | -8.93 ± 0.72 | [-9.45, -8.42] | -39.308 | 2.22e-11 | 5.55e-10 |
| `pm-deep-saw-u1` | 202.04 ± 0.40 | 195.64 ± 0.25 | -3.17% | -6.40 ± 0.54 | [-6.79, -6.01] | -37.256 | 3.59e-11 | 8.61e-10 |
| `pm-deep-saw-u3` | 266.24 ± 0.59 | 256.93 ± 1.20 | -3.50% | -9.31 ± 1.43 | [-10.33, -8.29] | -20.601 | 6.99e-09 | 1.47e-07 |
| `auto-cutoff` | 377.41 ± 2.51 | 376.87 ± 0.75 | -0.14% | -0.55 ± 2.48 | [-2.32, 1.23] | -0.696 | 0.504 | 1 |
| `auto-resonance` | 417.99 ± 2.96 | 419.64 ± 6.61 | +0.39% | 1.64 ± 7.59 | [-3.78, 7.07] | 0.685 | 0.51 | 1 |
| `auto-drive` | 605.44 ± 2.60 | 602.23 ± 0.58 | -0.53% | -3.20 ± 2.63 | [-5.08, -1.33] | -3.859 | 0.00385 | 0.0616 |
| `auto-mix` | 604.85 ± 0.76 | 602.29 ± 0.89 | -0.42% | -2.57 ± 1.28 | [-3.48, -1.65] | -6.354 | 0.000132 | 0.00225 |
| `auto-pan` | 409.54 ± 4.09 | 407.97 ± 1.81 | -0.38% | -1.58 ± 3.26 | [-3.91, 0.76] | -1.528 | 0.161 | 1 |
| `auto-volume` | 391.40 ± 4.58 | 390.05 ± 2.28 | -0.35% | -1.35 ± 5.30 | [-5.15, 2.44] | -0.807 | 0.441 | 1 |
| `auto-width` | 401.80 ± 1.07 | 402.58 ± 0.97 | +0.19% | 0.78 ± 1.31 | [-0.16, 1.71] | 1.883 | 0.0924 | 1 |
| `auto-phase-mod` | 212.96 ± 1.52 | 205.40 ± 0.77 | -3.55% | -7.57 ± 2.11 | [-9.07, -6.06] | -11.346 | 1.24e-06 | 2.23e-05 |

19ケースで短縮を検出し、16ケースで有意差を検出しなかった。有意な悪化は検出されなかった。通常／低音の追加PMケースは2.86〜8.53%短縮、標準phase-mod-bellは4.27%、変調量オートメーションは3.55%短縮した。

有意差なしを同等性の証明とは扱わない。休止だけでブロック間の独立性を保証しない。全実行順、時刻、測定値、中央値・範囲、対応差、Shapiro検定・ラグ1相関、ソース／バイナリハッシュはJSONへ保存した。

## 検討した構成

- F1を削除し、Sine／Triangle／Squareを1/4周期、Sawを1/2周期へ折り畳むと23.1 MiBまで削減できた。ただし最初の構成はPMで約9〜17%遅くなった（performance-first）。u32変換では約7〜11%の悪化が残った（performance-u32）。
- 生波形のf32係数のわずかな非対称性をそのまま積分して折り畳むと、積分定数の不連続が近接差商で増幅された。補正なしのaudit-firstでは最大約−58 dB。生成時の一次式補正後は全条件−80 dB未満となった（audit-affine）。
- 全テーブルの半周期化（34.6 MiB）、終端セルと定数係数、差商計算のインライン化、保証された値域のキャスト、符号反転を順に測定した（performance-half／padded／inline／cast／sign）。これらの途中構成は一部のケースに有意な悪化が残ったため採用しなかった。
- 最終構成は小テーブルを全周期、大テーブルを半周期とした（performance-hybrid）。容量を39.5 MiBとし、低音ケースも含めて速度差を確認した。

各性能測定は変更前mainとの新しい対応10ブロックであり、途中結果による打ち切りや、同一実装の都合のよい再試行選別は行っていない。初期27ケースの共通ハーネスはharness-27.rs、最終35ケースはharness.rs。

## 継続検証

- Rust 98テスト、Format・Clippy成功。
- Miriは原始関数／差商、波形微分、許容位相範囲端点の3テスト成功。密な数値積分は通常のRustテストで照合。
- 折り返し境界をまたぐ近接位相の三角形積分参照と、i32入力範囲周辺・半周期端点の参照を回帰テストへ追加。
- NumPy生成結果がコミット済みテーブル・メタデータとバイト単位で一致。

- Linux x86_64のABI・GUI検証100インスタンス成功。SDK `3cdf9ca5d1f5b1b21e0a86832aa4abe55607bd96`のValidatorは47件成功。
- Windows x86_64 MSVCビルド成功。配布ZIPの全ファイルCRC、PE x64、バージョンとコミット一致を確認。DLL 54,141,952 bytes、ZIP 26,984,200 bytes。

## 記録と再現

下記のRust比較プログラムは、この測定用資料としてWikiへ保存した。`before`と`after`に比較対象のチェックアウトを置き、audit.rs／chain.rsを`rustc --edition=2024 -C opt-level=3`でコンパイルする。性能比較はSciPy・NumPy環境で`measure.py --before before --after after --blocks 10 --burn-in-ms 10 --cooldown-seconds 5 --seed 2026110312 --cpu 0 --output performance.json`を実行する。

途中構成の再現用にadaa実装と生成スクリプトのスナップショットも保存した。生成スクリプトは対象チェックアウトのscripts/generate-pm-primitives.pyへ置いて実行する。

- [adaa-cast.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/adaa-cast.rs)
- [adaa-fold-first.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/adaa-fold-first.rs)
- [adaa-half-first.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/adaa-half-first.rs)
- [adaa-inline.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/adaa-inline.rs)
- [adaa-padded.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/adaa-padded.rs)
- [adaa-quarter.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/adaa-quarter.rs)
- [adaa-sign.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/adaa-sign.rs)
- [archive.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/archive.log)
- [audit-affine.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/audit-affine.csv)
- [audit-final.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/audit-final.csv)
- [audit-first.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/audit-first.csv)
- [audit-half.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/audit-half.csv)
- [audit-hybrid.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/audit-hybrid.csv)
- [audit-padded.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/audit-padded.csv)
- [audit-trace.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/audit-trace.rs)
- [audit.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/audit.rs)
- [chain-final.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/chain-final.csv)
- [chain-half.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/chain-half.csv)
- [chain-hybrid.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/chain-hybrid.csv)
- [chain-padded.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/chain-padded.csv)
- [chain.csv](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/chain.csv)
- [chain.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/chain.rs)
- [clippy.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/clippy.log)
- [generate-half-first.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/generate-half-first.py)
- [generate-padded.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/generate-padded.py)
- [generate-quarter.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/generate-quarter.py)
- [generation.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/generation.log)
- [gui.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/gui.log)
- [harness-27.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/harness-27.rs)
- [harness.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/harness.rs)
- [measure.py](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/measure.py)
- [miri.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/miri.log)
- [performance-cast.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-cast.json)
- [performance-cast.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-cast.log)
- [performance-first.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-first.json)
- [performance-first.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-first.log)
- [performance-half.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-half.json)
- [performance-half.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-half.log)
- [performance-hybrid.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-hybrid.json)
- [performance-hybrid.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-hybrid.log)
- [performance-inline.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-inline.json)
- [performance-inline.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-inline.log)
- [performance-padded.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-padded.json)
- [performance-padded.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-padded.log)
- [performance-sign.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-sign.json)
- [performance-sign.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-sign.log)
- [performance-u32.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-u32.json)
- [performance-u32.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/performance-u32.log)
- [tests-final.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/tests-final.log)
- [trace.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/trace.log)
- [validator.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/validator.log)
- [windows.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/compact-pm-primitives-2026-11-03/windows.log)
