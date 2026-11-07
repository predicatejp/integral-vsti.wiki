全Voiceの合成後・Master Volume前に、6段allpassによるPhaserを追加します。操作盤を1239×672pxへ拡張し、右側の専用パネルとVST3パラメーターから設定・保存・復元できます。初期設定と内蔵SineはOffです。

|設定|範囲・GUI刻み|初期値|
|---|---|---|
|Phaser|Off / On|Off|
|Center|100〜4000Hz・対数400tick|1000Hz|
|Depth|0〜2400cent・10cent|1200cent|
|Rate|0.05〜5Hz・0.01Hz|0.5Hz|
|Feedback|−95〜95%・1%|50%|
|Mix|0〜100%・1%|50%|

正規化ラティスallpassを直列接続し、左右共通のf64 MCF LFOでCenterを動かします。係数は64sampleごとに設計して線形補間し、直前のWetを帰還させます。Rate変更時はLFO位相を保ちます。On/Offは変更点で切り替え、他の設定はホストの変更点間を補間します。

処理状態は固定長で保持し、On/Off・音声処理停止・レート変更で初期化します。追加6設定を保存形式v22へ接続し、GUIの操作値を整数tick・整数選択番号で保持します。

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[Windows試聴用ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr76-840a80525bc63f3fd16a4462b43c2f11601d0a81.zip)

[設計・操作仕様](https://github.com/predicatejp/sample-vsti/wiki/Effect-Prototypes-Phaser-2026-11-06)・[性能と精度の検討資料](https://github.com/predicatejp/sample-vsti/wiki/Effects-Optimization-Phaser-2026-11-07)
