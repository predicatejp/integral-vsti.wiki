全Voiceの合成後・Master Volume前に、左右連動のCompressorを追加します。操作盤を1354×672pxへ拡張し、右側の専用パネルとVST3パラメーターから設定・保存・復元できます。初期設定と内蔵SineはOffです。

|設定|範囲|初期値|
|---|---|---|
|Compressor|Off / On|Off|
|Threshold|−60〜0dB|−18dB|
|Ratio|1〜20|4|
|Attack / Release|0〜10000ms|10 / 100ms|
|Knee|0〜24dB|6dB|
|Makeup|0〜24dB|0dB|
|Mix|0〜100%|100%|

左右の大きいsample peakを検出し、soft kneeの静特性で求めた減衰へAttack/Releaseで追従します。左右へ同じgainを掛け、Makeupを処理音へ適用して原音と混合します。追加遅延は0sampleです。Attack/Releaseは目標差の63.2%へ到達する時定数で、0msは即時反映します。

Off/Onは変更点で切り替え、連続値はホストの変更点間を補間します。追加8設定を保存形式v24へ接続し、GUIは整数tick・整数選択番号を使います。

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[Windows試聴用ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr77-195411ef12caccae0d6f8dad9edf652c52ad1e40.zip)

[設計・操作仕様](https://github.com/predicatejp/sample-vsti/wiki/Effect-Prototypes-Compressor-2026-11-06)・[性能と精度の検討資料](https://github.com/predicatejp/sample-vsti/wiki/Effects-Optimization-Compressor-2026-11-07)
