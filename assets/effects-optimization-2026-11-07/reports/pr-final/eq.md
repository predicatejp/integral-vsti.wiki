全Voiceの合成後・Master Volume前に、Low shelf・Peak・High shelfの3帯域EQを追加します。操作盤を1277×672pxへ拡張し、右側の専用パネルとVST3パラメーターから設定・保存・復元できます。初期設定と内蔵SineはOffです。

|設定|範囲|初期値|
|---|---|---|
|EQ|Off / On|Off|
|Low / Mid / High Frequency|20〜20,000Hz|250 / 1000 / 4000Hz|
|Low / Mid / High Gain|−18〜＋18dB|各0dB|
|Mid Q|0.1〜10|1|

3帯域をTPT SVFで処理し、左右独立の履歴と共通係数を保持します。Enableは変更点で切り替え、他の追加設定はVST3の正規化値を変更点間で補間します。Off/On切替では履歴をリセットします。

追加8設定を保存形式v23へ接続します。GUIはFrequencyを対数300tick、Gainを0.1dB、Qを対数200tickで操作し、設定値は整数で保持します。

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[Windows試聴用ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr73-5c754c2cc5f7cd92f368cb7aa4f2e5b14032e60d.zip)

[設計・操作仕様](https://github.com/predicatejp/sample-vsti/wiki/Effect-Prototypes-EQ-2026-11-06)・[性能と精度の検討資料](https://github.com/predicatejp/sample-vsti/wiki/Effects-Optimization-EQ-2026-11-07)
