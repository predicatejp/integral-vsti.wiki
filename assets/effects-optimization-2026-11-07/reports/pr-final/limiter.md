全Voiceの合成後・Master Volume前に、左右連動のsample-peak Limiterを追加します。操作盤を1238×672pxへ拡張し、右側の専用パネルとVST3パラメーターから設定・保存・復元できます。初期設定と内蔵SineはOffです。

|設定|範囲|初期値|
|---|---|---|
|Limiter|Off / On|Off|
|Ceiling|−24〜0dBFS|−1dBFS|
|Release|0〜10000ms|100ms|
|Input Gain|0〜24dB|0dB|

240sampleの固定先読み、241sampleの最大値窓と矩形平均で左右共通gainを求めます。Input Gainは遅延へ入る時点で適用し、出力時のCeilingをMaster前の上限として扱います。Releaseは包絡の時定数です。

Offでも240sampleの純遅延を通し、既存のDistortionを合わせた241sampleをVST3のレイテンシーとして申告します。切替中も音声・検出履歴を進め、音声処理停止で消去します。追加4設定を保存形式v25へ接続し、連続値はホストの変更点間で補間、GUIは整数tick・整数選択番号で操作します。

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[Windows試聴用ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr78-b38b50366e6b18d84c26bd053df2bfe69b8bd79b.zip)

[設計・操作仕様](https://github.com/predicatejp/sample-vsti/wiki/Effect-Prototypes-Limiter-2026-11-06)・[性能と精度の検討資料](https://github.com/predicatejp/sample-vsti/wiki/Effects-Optimization-Limiter-2026-11-07)
