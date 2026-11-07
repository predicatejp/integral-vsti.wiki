全Voiceの合成後・Master Volume前に、短い変調遅延とフィードバックによるFlangerを追加します。操作盤を1239×672pxへ拡張し、右側の専用パネルとVST3パラメーターから設定・保存・復元できます。初期設定と内蔵SineはOffです。

|設定|範囲・GUI刻み|初期値|
|---|---|---|
|Flanger|Off / On|Off|
|Time|1〜10ms・0.1ms|2.5ms|
|Depth|0〜0.95ms・0.01ms|0.5ms|
|Rate|0.05〜5Hz・0.01Hz|0.25Hz|
|Feedback|−95〜95%・1%|50%|
|Mix|0〜100%・1%|50%|

左右共通のf64 MCF LFOでTime±Depthの遅延を動かし、各チャンネルの線形補間した出力を独立に帰還させます。Rate変更時は位相を保ちます。On/Offは変更点で切り替え、他の設定はホストの変更点間を補間します。

履歴はsetup時に最大16MiBまで確保し、資源上限を超えるレートや確保失敗は`setupProcessing`で拒否します。On/Off・音声処理停止・レート変更で履歴をリセットします。追加6設定を保存形式v21へ接続し、GUIの操作値を整数tick・整数選択番号で保持します。

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[Windows試聴用ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr75-a4aa3ead8f1e095fea73a246b6d4e909153adea6.zip)

[設計・操作仕様](https://github.com/predicatejp/sample-vsti/wiki/Effect-Prototypes-Flanger-2026-11-06)・[性能と精度の検討資料](https://github.com/predicatejp/sample-vsti/wiki/Effects-Optimization-Flanger-2026-11-07)
