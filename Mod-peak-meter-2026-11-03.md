# Mod表示と出力ピークメータ（2026-11-03）

コミット：`6296a819b2bb9c93e12504bedd17d0e348666c4a`。

Osc2/3のノブ・オーバーレイ・VST3公開名をModへ変更した。タイトルバーの発音数インジケータの上に、同じ254px幅のピークメータを配置した。

Master音量適用後の左右最大サンプルピークを−60〜＋12 dBFSで表示する。0 dBFSまでの部分は明るい緑、超えた部分は明るい赤。発音数の点灯色も同じ緑に揃える。0 dBFSの境界線を表示する。描画間のピークを音声ブロック末尾にatomicへ蓄積し、GUIタイマーが読み出してクリアする。表示は48 dB/秒で減衰する。

[[assets/mod-peak-meter-2026-11-03/gui-voices.png|alt=Modノブと発音数インジケータ上のピークメータ。0 dBFSより上は赤]]

## 検証

- Rust 99テスト、Format・Clippy成功。
- 出力バッファとのピーク一致、Master音量と片側定位の反映、小さいブロック／ゼロサンプル処理後のピーク保持、GUI相当の読出し後のクリア、処理停止をRustテストで確認。該当テストはMiriでも成功。
- Linux x86_64のABI・GUI検証100インスタンス成功。VST3公開名がOsc2 Mod／Osc3 Modであること、実際の音声出力で＋12 dBFSまで点灯すること、0 dBFSの下は緑・上は赤であること、停止後に無音表示へ減衰することを検証した。
- SDK `3cdf9ca5d1f5b1b21e0a86832aa4abe55607bd96`のValidatorは47件成功。
- Windows x86_64 MSVCビルド成功。ZIPの全ファイルCRC、PE x64、バージョン／コミット一致を確認。

## 記録

- [archive.log](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/archive.log)
- [clippy.log](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/clippy.log)
- [gui-choices.png](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/gui-choices.png)
- [gui-overlay.png](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/gui-overlay.png)
- [gui-panel.png](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/gui-panel.png)
- [gui-voices.png](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/gui-voices.png)
- [gui.log](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/gui.log)
- [linux.log](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/linux.log)
- [miri.log](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/miri.log)
- [tests.log](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/tests.log)
- [validator.log](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/validator.log)
- [windows.log](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/windows.log)

- [減衰変更後のGUI検証](https://github.com/predicatejp/sample-vsti/wiki/assets/mod-peak-meter-2026-11-03/decay-only-gui.log)
