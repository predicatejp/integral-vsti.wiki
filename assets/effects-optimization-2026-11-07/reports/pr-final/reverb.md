全Voiceの合成後・Master Volume前に、8本のFDNによるステレオReverbを追加します。操作盤を1277×672pxへ拡張し、右側の専用パネルとVST3パラメーターから設定・保存・復元できます。初期設定と内蔵SineはOffです。

|設定|範囲|初期値|
|---|---|---|
|Reverb|Off / On|Off|
|Decay|0.1〜10秒|2秒|
|Damping|500〜20,000Hz|6,000Hz|
|Size|50〜200%|100%|
|Mix|0〜100%|25%|

Householder帰還行列と各遅延線の減衰・1極LPFで残響を作り、Mixで原音と混合します。Size変更とOff/On切替では尾部をリセットします。Enable・Sizeは変更点で切り替え、その他はVST3の正規化値を変更点間で補間します。

最大Sizeを収める履歴をsetup時に確保し、8列合計16MiBの資源上限を超えるレートや確保失敗は`setupProcessing`で拒否します。追加5設定を保存形式v19へ接続し、GUIのDecay・Dampingは整数tickの対数軸、Size・Mixは1%刻みで操作します。

ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。

[Windows試聴用ZIP](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/windows/SampleVsti-windows-x86_64-pr72-9d68a552eb56928dc6533c0db68ff21ca866c54d.zip)

[設計・操作仕様](https://github.com/predicatejp/sample-vsti/wiki/Effect-Prototypes-Reverb-2026-11-06)・[性能と精度の検討資料](https://github.com/predicatejp/sample-vsti/wiki/Effects-Optimization-Reverb-2026-11-07)
