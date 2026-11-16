# 統合候補の音声精度検証

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-CPU) · [技術資料](Technical-Guide)

固定main `ba12d024181de0270be8b067b2f3d8b894181ebf` と統合候補 `4736ce6233de8d27d269f9c83d611aadffd61627` を同じ入力で比較した。Linux／Windowsそれぞれ831条件、合計1662条件。全1662条件が絶対RMS −80 dBFS以内で、1662条件は出力のbit列も一致した。

最大RMS誤差は **0（−∞ dBFS）**、最大絶対誤差は **0（−∞ dBFS）**。RMSとpeakは左右別のf64出力・f32へ丸めた出力を全て比較し、その最大値を報告する。

| 環境 | 条件群 | 条件数 | RMS合格 | bit一致 | 最大RMS | 最大絶対誤差 |
|---|---|---:|---:|---:|---:|---:|
| linux | 標準 | 123 | 123 | 123 | 0（−∞ dBFS） | 0（−∞ dBFS） |
| linux | 音源ストレス | 348 | 348 | 348 | 0（−∞ dBFS） | 0（−∞ dBFS） |
| linux | エフェクト組合せ | 270 | 270 | 270 | 0（−∞ dBFS） | 0（−∞ dBFS） |
| linux | 同位相・高出力 | 90 | 90 | 90 | 0（−∞ dBFS） | 0（−∞ dBFS） |
| windows | 標準 | 123 | 123 | 123 | 0（−∞ dBFS） | 0（−∞ dBFS） |
| windows | 音源ストレス | 348 | 348 | 348 | 0（−∞ dBFS） | 0（−∞ dBFS） |
| windows | エフェクト組合せ | 270 | 270 | 270 | 0（−∞ dBFS） | 0（−∞ dBFS） |
| windows | 同位相・高出力 | 90 | 90 | 90 | 0（−∞ dBFS） | 0（−∞ dBFS） |

![条件群ごとの音声一致](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/coverage.svg)

## 比較条件

- レートは44.1／48／96 kHz。標準は41ケース×3、音源ストレス116×3、エフェクト組合せ90×3、同位相・高出力30×3。
- 標準とmanifest群は準備2秒後の全4秒。同位相・高出力専用入力は開始直後から全4秒。標準は256フレーム、個別のブロック指定は保存したmanifestを用いる。
- 同じサンプル位置で差を取り、位相合わせ・時間ずらし・出力レベルによる正規化を行わない。RMSは全区間、peakは同区間内の最大1サンプル差。
- 基準はgeneric、候補はAVX2/FMA有効。Rust opt-level3、codegen-units16、panic=abort。WindowsはMSVC静的CRTの実行ファイルをWine11で実行した。
- 初期設定はfull set。通常automationは候補の既知パラメーターbitを渡す`set_automated_parameters`を通す。Pitchは既存の専用経路。API適応前のharness hashと適応後のhashを別々に記録した。
- Randomの初期seedだけを両側で固定し、xoshiro256+の更新式を保つ。NoiseとPhase Randomの再実行一致を事前に確認した。
- 無音基準の6条件では、候補も厳密な0を要求した。

## 低水準読出しの検証

通常波形の全テーブル端点／整数変換、および2レーン読出し／帯域クロスフェードのMiriを通過した。Sineの象限／端点Miriも通過している。最終版の通常波形読出しとscalar/pair比較テスト、およびSine処理・対応テストは当該検証ソースと一致することを[照合した](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/final-osc-miri-source-correspondence.json)。

[表の端点](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/miri-o09-generated_table_positions_fit_fast_integer_conversion.json) / [2レーン読出し](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/miri-o09-paired_unison_matches_scalar_cells_and_crossfades.json) / [Sine境界](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/miri-sine-endpoint-table_endpoints_and_quadrant_edges_are_continuous.json)。

## 再現資料

参照／候補のソース、harness、決定論化した初期seed、コンパイルフラグ、実行ファイル、各波形のSHA-256をJSONへ記録した。中間の実験用commitを公開リンクにせず、最終PRの同一ソースと照合できるsource hashを残す。

参照source hash: `566ce58591831f5927fa0e0409f5482ddc4ba2b74d2fe23f90090527a2412655`。候補source hash: `319df7f556bb5c3035f8ee47ab1b013940204d40c0517df93e526a7d873bf9c7`。

[Rust／LLVM](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/toolchain.txt) / [全集計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-audio-summary.json) / [実行順と時刻](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-audio-runs.json) / [比較プログラム](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/check-audio-rms.py) / [ビルド用adapter](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/build-final-audio.py) / [実行driver](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/run-final-audio.py)。

- linux / 標準: [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-standard-96000.json)。
- linux / 音源ストレス: [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-stress-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-stress-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-stress-96000.json)。
- linux / エフェクト組合せ: [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-effects-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-effects-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-effects-96000.json)。
- linux / 同位相・高出力: [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-coherent-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-coherent-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-linux-coherent-96000.json)。
- windows / 標準: [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-standard-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-standard-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-standard-96000.json)。
- windows / 音源ストレス: [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-stress-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-stress-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-stress-96000.json)。
- windows / エフェクト組合せ: [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-effects-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-effects-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-effects-96000.json)。
- windows / 同位相・高出力: [44.1 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-coherent-44100.json) / [48 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-coherent-48000.json) / [96 kHz](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/strict4736-final-windows-coherent-96000.json)。

Linuxでは資料一式を同じディレクトリに置き、固定mainと最終PRのcheckoutを次のように指定する。`reproduce-final-audio.py`は公開可能な相対配置だけを使う。WindowsではMSVC開発環境から`--windows`を追加する。

```sh
python3 reproduce-final-audio.py reference MAIN_CHECKOUT reference-audio
python3 reproduce-final-audio.py candidate FINAL_CHECKOUT candidate-audio
python3 check-audio-rms.py reference-audio/audio candidate-audio/audio standard.json
```

追加群はcheckerの`--manifest`で指定する。同位相・高出力群は両側を`--family coherent-volume`でビルドする。Python環境にはNumPyを用意する。

参照波形のcacheは実行ファイルhash・レート・ブロック長・測定時間・設定全体をキーとし、別の入力を再利用しない。候補のraw波形は各比較後に削除する。Wikiには条件、数値、hash、再現用コードだけを保存する。

最終4736の32byte整列assertと全Table端点を含む[Miri検証](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/miri-final-4736-alignment.json)も成功した。[性能候補と最終srcの同一性](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/o26-final-source-identity.json)、[実ELF/PEの配置とblob個数](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/o26-binary-alignment.json)を保存した。全81テーブルのoffsetが32の倍数であり、各セルも32byte境界に揃うことを[確認した](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/avx2-fma-2026-11-14/final-audio/o26-table-offsets.json)。
