全Voiceの合成後・Master Volume前にステレオDelayを追加します。操作盤を1239×672pxへ拡張し、右側の専用パネルとVST3パラメーターから設定・保存・復元できます。初期設定と内蔵SineはOffです。

|設定|範囲・選択肢|初期値|
|---|---|---|
|Mode|Off / Free / Sync|Off|
|Time|1〜8000ms|250ms|
|Beat|1/16、1/8 T、1/8、1/8 D、1/4 T、1/4、1/4 D、1/2、1/1|1/8|
|Feedback|0〜95%|35%|
|Mix|0〜100%|25%|
|Route|Stereo / Ping-pong|Stereo|

SyncはVST3標準の`IProcessContextRequirements::kNeedTempo`を通知し、有効な`ProcessContext.tempo`を音価から秒への換算に使います。Tは三連符、Dは付点です。BPM取得前は120を使い、欠測・不正値では最後の有効値を保持します。時間変更は50msの2読出し位置間クロスフェードで処理します。

Time・Beat・Modeは変更点で切り替え、Feedback・Mixはホストの変更点間を補間します。シーク・ループ・再生停止では遅延履歴を継続し、音声処理停止とOffへの変更で無効化します。履歴はsetup時に確保し、上限64MiBを超えるレートや確保失敗は`setupProcessing`で拒否します。追加6設定を保存形式v18へ接続し、GUIは整数tickと整数選択番号を使用します。

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[Windows試聴用ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr71-de8708e21f2f138f10826a200f1f60a028b159ad.zip)

[設計・操作仕様](https://github.com/predicatejp/sample-vsti/wiki/Effect-Prototypes-Delay-2026-11-06)・[性能と精度の検討資料](https://github.com/predicatejp/sample-vsti/wiki/Effects-Optimization-Delay-2026-11-07)
