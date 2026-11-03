# 実験記録の保管庫（2026-11-03）

`target/`に蓄積していた実験記録を保存した。既存の調査ページと併せて、測定値・条件・検証記録・図・聴取用音声を参照できる。

## 保存資料

- [測定値・条件・検証記録・図](https://github.com/predicatejp/sample-vsti/wiki/assets/experiment-records-2026-11-03/measurements.zip)
- [聴取用音声 1/3](https://github.com/predicatejp/sample-vsti/wiki/assets/experiment-records-2026-11-03/listening-1.zip)
- [聴取用音声 2/3](https://github.com/predicatejp/sample-vsti/wiki/assets/experiment-records-2026-11-03/listening-2.zip)
- [聴取用音声 3/3](https://github.com/predicatejp/sample-vsti/wiki/assets/experiment-records-2026-11-03/listening-3.zip)
- [全ファイルの索引とSHA-256](https://github.com/predicatejp/sample-vsti/wiki/assets/experiment-records-2026-11-03/manifest.json)

測定資料のZIPは同一内容を一度だけ収録している。索引の`source`は元の`target/`からの相対パス、`archive`と`entry`は保存先を表す。
`source_sha256`は保存前、`stored_sha256`は保存後の内容を検証する値。テキスト中の個人用絶対パスは`<repository>`・`<home>`・`<temporary>`へ置換した。
各ZIPのCRCと、索引に対応する全エントリのSHA-256を確認した。

音声は454 WAV、227組の最適化前後比較。各ZIPに条件を説明するREADMEとmanifest.csvを添付した。
beforeは`bc8407912f2cbb92dabec3d660bd07e1940adcec`、afterは`94c42212983eb9cd8654850eee1fd8ac129c3378`。
48 kHz、モノラルfloat32 WAVで、各比較ペアには同一ゲインを適用している。

## 記録の分類

| 元の分類 | ファイル数 |
| --- | ---: |
| `(root)` | 30 |
| `adaa-analysis` | 13 |
| `adaa-cost` | 13 |
| `adaa-lut-analysis` | 3 |
| `adaa-nine-analysis` | 8 |
| `adaa2-analysis` | 10 |
| `alias-analysis` | 17 |
| `coverage` | 1 |
| `listening-comparison` | 456 |
| `lookup-ablation` | 115 |
| `lookup-experiment` | 33 |
| `optimization` | 106 |
| `performance` | 20 |
| `simd-experiment` | 48 |
| `waveform-audit` | 20 |
| `waveform-audit-automation` | 16 |
| `waveform-audit-user` | 11 |
| `waveform-spectrum` | 5 |
| `wiki` | 2 |

## 調査結果

- [DSP性能測定](DSP-performance-2026-10-21)
- [テーブル化の単独・除外比較](Lookup-table-ablation-2026-10-21)
- [SIMD検証](SIMD-experiment-2026-10-21)
- [波形・スペクトルの比較](DSP-waveform-spectrum-audit-2026-10-21)
- [オーバーサンプリング設計](Oversampling-design-2026-11-01)
- [ディストーションADAA 9組合せ](Distortion-ADAA-nine-combinations-2026-11-01)
- [対応のある性能測定](Paired-performance-statistics-2026-11-02)
- [位相変調ADAAの評価](Phase-modulation-ADAA-evaluation-2026-11-03)

## 位相変調ADAAの聴取試験用UI

対象コミット: `04c276be9c978d8d784cbfa863b9871b6b09be34`。
画面を968×560へ拡張し、右のPhase Mod → SmoothでNone／1st／2ndを選択する。
Rustテスト101件、LinuxでSDK Validator 47件とGUI操作・保存復元が成功。Windows x86_64 MSVC版のZIP構造・PE形式・公開シンボル・ビルド情報を照合した。

[[assets/experiment-records-2026-11-03/gui-panel.png|alt=位相変調ADAAの試験用UI]]

## 保存・後片付けの運用

実験記録はWikiへ保存し、pushと内容の確認後に一時プログラム・比較用コピー・中間波形・ログ・梱包作業ファイルを削除する。
`target/`に残すのはユーザーへ渡す最新の配布ZIPと最新のGUI描画PNG。
過去の配布ZIP、展開バンドル、実験ディレクトリ、ビルド・検証の中間生成物とキャッシュは作業完了時に片付ける。
