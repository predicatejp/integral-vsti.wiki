# 音量・Compressorの指数換算と出力誤差

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

## 改善すべき課題

指数関数の実行時間はプラットフォームによって異なる。MasterのdB換算とCompressorのゲイン復元について、同値な指数式への変更が音源出力の誤差条件を満たすかを調べた。速度は[Master exp2](Optimization-12h-A11-master-exp2-2026-11-14)、[Master exp Linux](Optimization-12h-A15-master-exp-linux-2026-11-14)、[Windows](Optimization-12h-A15-master-exp-windows-2026-11-14)、[Compressor](Optimization-12h-E60-compressor-windows-exp-2026-11-14)の個別実験を参照。

固定mainは`d937f28ad00e755a1aefd7c0c01dd967464a630a`。変更候補のcommit・source hash・binary hash・コンパイル条件は各JSONに保持した。WindowsはMSVC生成コードをWine 11で実行した。

## 条件

44.1／48／96 kHzで、同時刻の左右出力をfloat64とfloat32について直接比較した。時間・ゲイン・位相の合わせ直しは行わない。標準123条件、波形・位相変調・フィルタ等の追加348条件、全スロットの各効果270条件は各4秒。大振幅の同位相24条件とMaster連続変更90条件は各3秒。初期乱数seedだけを双方で揃えた。

MasterのLinux比較は標準123＋追加348＋同位相24＋音量変更90=585条件、Windowsは音量変更90条件。CompressorのWindows比較は標準123＋追加348＋全スロット270=741条件。

## 結果

![指数換算の音声誤差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/errors.svg)

| 候補・実行環境 | 条件数 | f64最大絶対差 | f64誤差RMS最大 | f32最大絶対差 | f32誤差RMS最大 | 合格数 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Master exp2 / Linux | 585 | 4.365574569e-11 | 9.913941289e-12 | 0 | 0 | 585/585 |
| Master exp / Linux | 585 | 4.365574569e-11 | 9.911725252e-12 | 0 | 0 | 585/585 |
| Master exp / Windows | 90 | 4.365574569e-11 | 9.336298692e-12 | 0 | 0 | 90/90 |
| Compressor exp / Windows | 741 | 8.881784197e-16 | 4.299538808e-17 | 0 | 0 | 741/741 |

この表の条件では最大絶対差・誤差RMSとも1e−4以下で、float32出力は全サンプルが一致した。図のexactは差が厳密に0（−∞ dBFS）を示す。ただしMasterについては、追加の[大振幅float32丸め検証](Optimization-12h-R21-master-rounding-grid-2026-11-14)で最大絶対差だけが1e−4を超えた。RMSは上限内であり、[評価基準の解釈訂正](Optimization-12h-Precision-policy-2026-11-14)に従ってA16を統合候補へ戻す。Compressorについても、追加の[2段CompressorのKnee境界検証](Optimization-12h-E73-compressor-chain-boundary-2026-11-14)で誤差条件を満たさない反例が見つかった。後段Knee≈1e−200の555129条件中2047条件が絶対差1e−4を超え、最大差は0.039805だった。さらに128 sampleのうち96 sampleを一定入力とする連続波形でもRMSが0.00642759（−43.84 dBFS）となり、RMS主判定を超えた。E60のWindows exp置換は不採用とし、既存のKnee境界の式は今回変更しない。

## 測定データ

- [master-exp2-standard-audio](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/master-exp2-standard-audio.json)（123条件、68.9 KiB）。
- [master-exp2-stress-audio](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/master-exp2-stress-audio.json)（348条件、247.3 KiB）。
- [master-exp2-coherent-audio](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/master-exp2-coherent-audio.json)（24条件、18.8 KiB）。
- [master-exp2-volume-audio](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/master-exp2-volume-audio.json)（90条件、65.2 KiB）。
- [master-exp-standard-audio](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/master-exp-standard-audio.json)（123条件、80.7 KiB）。
- [master-exp-stress-audio](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/master-exp-stress-audio.json)（348条件、289.8 KiB）。
- [master-exp-coherent-audio](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/master-exp-coherent-audio.json)（24条件、18.8 KiB）。
- [master-exp-volume-audio](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/master-exp-volume-audio.json)（90条件、65.2 KiB）。
- [master-exp-windows-volume](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/master-exp-windows-volume.json)（90条件、65.9 KiB）。
- [compressor-exp-windows-standard](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/compressor-exp-windows-standard.json)（123条件、82.1 KiB）。
- [compressor-exp-windows-stress](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/compressor-exp-windows-stress.json)（348条件、281.6 KiB）。
- [compressor-exp-windows-slots](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/compressor-exp-windows-slots.json)（270条件、205.3 KiB）。

## 再現資料

標準演奏と追加条件は[共通ハーネス](Optimization-12h-Audio-2026-11-14)を使用。次のファイルは同位相の大振幅試験と音量変更試験の条件を再現する。

- [harness-coherent-attack-standard.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/harness-coherent-attack-standard.rs.txt)（23.6 KiB）。
- [harness-coherent-attack-audio-main.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/harness-coherent-attack-audio-main.rs.txt)（2.4 KiB）。
- [harness-coherent-attack-manifest.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/harness-coherent-attack-manifest.json)（1.0 KiB）。
- [harness-coherent-volume-standard.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/harness-coherent-volume-standard.rs.txt)（23.6 KiB）。
- [harness-coherent-volume-audio-main.rs.txt](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/harness-coherent-volume-audio-main.rs.txt)（2.9 KiB）。
- [harness-coherent-volume-manifest.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/exp-audio/harness-coherent-volume-manifest.json)（4.2 KiB）。
