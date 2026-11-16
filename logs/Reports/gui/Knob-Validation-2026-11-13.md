# ノブ設定の検証記録（2026-11-13）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-GUI) · [技術資料](Technical-Guide)

対象：[`213ac97`](https://github.com/predicatejp/integral-vsti/tree/213ac97)。

## 検証

全ノブの目盛の往復換算、単調増加、初期値の再現、6 px以上の間隔、中立値、吸着点、全tickの双方向操作をRustテストで確認しました。対数ノブは区間の中間付近でホストの連続値を最近傍tickへ表示することも検査しています。全118個の初期値が整数tickで再現できます。Pitchの初期値は通常音色・Sineとも200 centです。

ローカル検証：Rust 163件、fmt、Clippy、GUI・公式SDKのABI検証（100インスタンス）。実ウィンドウで操作・保存復元・再表示を検査し、[描画画像](Instrument-Reference#gui)を保存しています。

[全設定TSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/docs/assets/integral/knob-settings-current.tsv)にはParamID、単位、範囲、初期値、感度、全目盛・吸着点のtickと実値、円弧の起点を収録しています。
