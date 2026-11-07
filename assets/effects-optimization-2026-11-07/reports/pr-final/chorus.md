全Voiceの合成後・Master Volume前に、左右1tapずつのChorusを追加します。操作盤を1239×672pxへ拡張し、右側の専用パネルとVST3パラメーターから設定・保存・復元できます。初期設定と内蔵SineはOffです。

|設定|範囲・GUI刻み|初期値|
|---|---|---|
|Chorus|Off / On|Off|
|Time|5〜40ms・0.1ms|20ms|
|Depth|0〜5ms・0.1ms|2ms|
|Rate|0.05〜5Hz・0.01Hz|0.7Hz|
|Mix|0〜100%・1%|50%|

f64 MCF LFOで遅延時間を動かし、線形補間した音を原音へ混合します。左のRateに対し右は0.83倍で動作し、開始位相は左右0とπです。Rate変更時は位相を保ちます。On/Offは変更点で切り替え、他の設定はホストの変更点間を補間します。

履歴はsetup時に最大16MiBまで確保し、資源上限を超えるレートや確保失敗は`setupProcessing`で拒否します。On/Off・音声処理停止・レート変更で履歴をリセットします。追加5設定を保存形式v20へ接続し、GUIの操作値を整数tick・整数選択番号で保持します。

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[Windows試聴用ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr74-4d41f278ac8f74e954b87c836ba86e47e8cc7ed5.zip)

[設計・操作仕様](https://github.com/predicatejp/sample-vsti/wiki/Effect-Prototypes-Chorus-2026-11-06)・[性能と精度の検討資料](https://github.com/predicatejp/sample-vsti/wiki/Effects-Optimization-Chorus-2026-11-07)
