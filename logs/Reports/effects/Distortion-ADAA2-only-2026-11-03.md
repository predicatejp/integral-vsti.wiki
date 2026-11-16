# ディストーションのADAA2固定（2026-11-03）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

ディストーションのアンチエイリアシングをホストレートの2階ADAAに固定した。x2/x4の補間・FIR・間引き、ADAAなし／1階の経路、Rate／SmoothのVST3パラメーターとGUIを削除した。

Clipper typeはNone／Soft／Hard、操作はGain・Mix。Soft／Hardは各Voiceのフィルタ直後に適用し、出力を加算する。Dryは1サンプルの純遅延のみでWetと混合する。申告遅延は69→1サンプル。Clipper変更のWetフェードは32サンプルずつ、ADAA履歴の充填は2サンプル。保存形式はv17・276バイト、音色設定34個とProgramをホストへ公開する。

## UI

[[logs/assets/distortion-adaa2-only-2026-11-03/gui-panel.png|alt=RateとSmoothを削除した操作盤]]

## 検証

- Rust単体テスト96件、Format・Clippy成功。
- 独立したクリップ関数の三角形積分参照で、Gainのランプと2音のVoice別クリップ、Dryとの混合を照合。
- ABI・GUI検証は100インスタンス成功。44.1/48/96 kHz、float32/float64、1/63/257サンプルなどのブロック分割、リアルタイム／オフライン、保存復元、ノブ・選択リスト操作を検証。
- SDK Validator 47件成功。Windows x86_64 MSVCビルド、ZIP全ファイルのCRC、PE x64とバージョン一致を確認。
- 性能計測スクリプトの回帰テスト8件成功。

## 性能比較の条件

変更前：`7c6e66b2f15085d30fa5a169c347a93dbc885a59`（main）。
変更後：`bc278b08b77836464a4ad2742cc14f373b600f56`。

両版ともホストレート・ADAA2で比較した。変更前はRate=x1／Smooth=2ndを指定する。新しい標準19ケースを両版に共通適用し、既存の倍率・次数だけ異なる3つのSoftケースを1ケースに集約した。変更前の追加パラメーター2個だけを計測用ハーネスで設定する。変更前では旧oversamplingモジュールの宣言を有効にするため`--cfg legacy_distortion`を付ける。両版のDSPソースは各コミットの内容を使用し、共通ハーネスは添付した。

Intel Core i9-14900K、Linux x86_64、Rust 1.99.1。48 kHz・ブロック256、4秒分の音声生成時間を測定。対応10ブロック、各ブロックの38実行を無作為化（seed=2026110304）、CPU 0固定、ブロック間5秒休止。各実行は音源準備と4秒分の演奏を最低1周処理し、実時間10ms以上のburn-in後に測定する。

対応のある両側t検定、自由度9、19比較のHolm補正、α=0.05。差は後−前、時間の単位はステレオ1フレーム当たりns。±は標本SD、CIはケース単位の95%信頼区間。

| ケース | 前：平均±SD | 後：平均±SD | 変化率 | 差：平均±SD | 差の95% CI | t | p | Holm p |
| --- | ---: | ---: | ---: | ---: | --- | ---: | ---: | ---: |
| `sine-mono` | 37.92 ± 0.11 | 36.89 ± 0.08 | -2.71% | -1.03 ± 0.14 | [-1.13, -0.93] | -23.580 | 2.12e-09 | 3.38e-08 |
| `saw-bass` | 62.29 ± 0.19 | 61.64 ± 0.11 | -1.04% | -0.65 ± 0.20 | [-0.79, -0.50] | -10.184 | 3.07e-06 | 4e-05 |
| `triangle-pluck` | 114.77 ± 0.20 | 113.30 ± 0.59 | -1.28% | -1.47 ± 0.60 | [-1.89, -1.04] | -7.782 | 2.76e-05 | 0.000331 |
| `square-lead` | 62.44 ± 0.21 | 61.03 ± 0.08 | -2.26% | -1.41 ± 0.22 | [-1.57, -1.25] | -19.935 | 9.34e-09 | 1.4e-07 |
| `saw-chords` | 363.90 ± 0.99 | 362.59 ± 0.98 | -0.36% | -1.31 ± 1.34 | [-2.27, -0.36] | -3.106 | 0.0126 | 0.113 |
| `slow-pad` | 465.43 ± 1.10 | 464.30 ± 0.83 | -0.24% | -1.13 ± 1.45 | [-2.17, -0.09] | -2.448 | 0.0369 | 0.295 |
| `three-osc-keys` | 307.22 ± 8.88 | 304.44 ± 1.00 | -0.90% | -2.77 ± 9.07 | [-9.26, 3.71] | -0.967 | 0.359 | 1 |
| `phase-mod-bell` | 181.66 ± 1.37 | 181.80 ± 0.62 | +0.08% | 0.14 ± 1.09 | [-0.64, 0.92] | 0.406 | 0.694 | 1 |
| `soft-bass` | 91.98 ± 0.25 | 86.33 ± 0.30 | -6.14% | -5.65 ± 0.43 | [-5.96, -5.34] | -41.496 | 1.37e-11 | 2.46e-10 |
| `hard-lead` | 77.07 ± 0.26 | 71.75 ± 0.05 | -6.90% | -5.31 ± 0.28 | [-5.52, -5.11] | -59.900 | 5.08e-13 | 9.65e-12 |
| `idle-pad` | 139.54 ± 0.89 | 139.08 ± 1.09 | -0.33% | -0.46 ± 1.42 | [-1.47, 0.56] | -1.022 | 0.333 | 1 |
| `auto-cutoff` | 379.60 ± 1.02 | 378.34 ± 5.05 | -0.33% | -1.25 ± 5.36 | [-5.09, 2.58] | -0.740 | 0.478 | 1 |
| `auto-resonance` | 420.55 ± 1.71 | 420.45 ± 4.69 | -0.02% | -0.10 ± 4.11 | [-3.04, 2.84] | -0.075 | 0.942 | 1 |
| `auto-drive` | 627.10 ± 3.18 | 603.65 ± 0.65 | -3.74% | -23.45 ± 3.05 | [-25.63, -21.26] | -24.316 | 1.61e-09 | 2.74e-08 |
| `auto-mix` | 626.60 ± 1.50 | 605.17 ± 4.38 | -3.42% | -21.43 ± 4.78 | [-24.85, -18.01] | -14.183 | 1.83e-07 | 2.57e-06 |
| `auto-pan` | 409.90 ± 1.50 | 408.81 ± 2.85 | -0.27% | -1.09 ± 2.91 | [-3.17, 0.99] | -1.189 | 0.265 | 1 |
| `auto-volume` | 392.63 ± 2.33 | 388.57 ± 0.60 | -1.03% | -4.06 ± 2.39 | [-5.77, -2.35] | -5.374 | 0.000448 | 0.00493 |
| `auto-width` | 405.59 ± 2.93 | 401.38 ± 0.65 | -1.04% | -4.21 ± 2.97 | [-6.34, -2.08] | -4.478 | 0.00154 | 0.0154 |
| `auto-phase-mod` | 213.32 ± 2.07 | 214.34 ± 1.98 | +0.48% | 1.02 ± 2.02 | [-0.42, 2.46] | 1.600 | 0.144 | 1 |

Softのベース演奏は6.14%、Hardのリード演奏は6.90%、Gain／Mixのオートメーションは3.74%／3.42%短縮した。10ケースで短縮を検出し、9ケースは有意差を検出しなかった。有意な悪化は検出されなかった。有意差なしを同等性の証明とは扱わない。

遅延が68サンプル減るため、同じ時刻での音声fingerprintは一致しない。音声の正しさは純遅延・数値積分参照・ブロック分割比較で別途検証した。性能比較では同じ発音・パラメーター時系列を入力した。

休止だけでブロック間の独立性を保証しない。中央値・最小最大・各対応差・正規性・ラグ1相関の診断値、全測定値・実行順・ソース／バイナリハッシュはJSONへ保存した。

## 記録

- [performance.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-adaa2-only-2026-11-03/performance.json)
- [performance.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-adaa2-only-2026-11-03/performance.log)
- [harness.rs](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-adaa2-only-2026-11-03/harness.rs)
- [tests.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-adaa2-only-2026-11-03/tests.log)
- [clippy.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-adaa2-only-2026-11-03/clippy.log)
- [gui.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-adaa2-only-2026-11-03/gui.log)
- [validator.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-adaa2-only-2026-11-03/validator.log)
- [windows.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-adaa2-only-2026-11-03/windows.log)
- [bench-tests.log](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/distortion-adaa2-only-2026-11-03/bench-tests.log)
