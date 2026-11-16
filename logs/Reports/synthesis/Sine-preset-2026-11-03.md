# Sineプリセットの現行設定確認（2026-11-03）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

対象コミット：`1a3fdf480a82ee5ba1953418cdd3867ca7ec69bc`（コミット前の同一ソースで検証）。

Sineは34項目を定義し、Osc1の正弦波のみを発音する。Osc2/3は消音、変調量0、FilterとClipperはNone。Gainは0 dB、Mixは100%。音量AHDSRはA/H/D/R=0 ms、S=1。

定義配列を`[f64; COUNT]`とし、パラメーター数との不一致をコンパイル時に検出する。READMEの音色設定数とディストーション設定を修正した。

全34項目をSineと異なる値に編集後、Program選択による全項目の復元を確認した。Linux x86_64、公式SDKヘッダによるABI検証100インスタンス成功。float32/64でプログラム選択・発音・保存復元を検証した。Formatも成功。

[検証ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/sine-preset-2026-11-03/abi.log)
