# Windows GUIのタイマーリーク修正と再試験（2026-10-31）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-GUI) · [技術資料](Technical-Guide)

## 原因と変更

GUI操作中の停止・終了を調査したところ、最初の例外は`EOSError`、Windowsエラー1158（`ERROR_NO_MORE_USER_HANDLES`）だった。WindowsのGUI資源の枯渇が例外処理の連鎖を引き起こしていた。

baseview 0.4.1の`HWnd::create_timer`は`SetTimer(NULL, 0, ...)`でスレッドタイマーを作った後、同じIDで`SetTimer(hwnd, id, ...)`を呼んで別のウィンドウタイマーを作成していた。終了時の`KillTimer(hwnd, id)`ではスレッドタイマーが残り、再描画の繰り返しで蓄積する。

baseviewを0.4.2へ更新した。修正版はウィンドウに対応するタイマーを管理し、不要なスレッドタイマーを生成しない。Cargo.lockの変更対象はbaseviewのバージョンとチェックサムだけで、関連するバージョン記載を同期した。

- 更新前: `263fd48909768a10db3fa3948f5e3264223dd4e4`、baseview 0.4.1
- 更新後: `c65f228f10e01e254eaa776cf4265b479833f482`、baseview 0.4.2
- 本体リポジトリの差分: 5ファイル、6行追加・6行削除

## タイマーの再試験

LinuxからクロスビルドしたWindows x86_64 MSVCの最適化バイナリをWine 8、Xvfb、ソフトウェアOpenGL環境で実行した。検証専用ホストが実マウス入力を送り、プラグインの`SetTimer` / `KillTimer`呼び出しを計数した。更新後の計測では引数・戻り値を変更せずOSへ転送した。GUI終了後、記録したタイマーをOSへ照会して残存を確認した。

Wine 8が持たない`ProcessPrng`だけを検証環境の補助DLLで`BCryptGenRandom`へ転送している。

| 対象 | GUI開閉 | ドラッグ | 値変更 | GUI終了後の残存タイマー |
| --- | ---: | ---: | ---: | ---: |
| baseview 0.4.1 | 1回 | 10回 | 400回 | 170個 |
| baseview 0.4.2 | 3回 | 30回 | 1,200回 | 各回0個 |

更新後は`SetTimer`が合計380回呼ばれ、同時に生存するタイマーは最大2個だった。`HWND=NULL`のタイマー生成は0回。各ドラッグで`beginEdit`・40回の値変更・`endEdit`の42通知を受信し、3回の再表示を通して成功した。

## 回帰検証

- `cargo test --locked`: 75テスト成功。
- `cargo fmt --check`、`cargo clippy --locked --all-targets -- -D warnings`: 成功。
- LinuxのSDK ABI・GUI試験: 100インスタンス、float32/64、ノート、パラメーター、保存復元、GUIの操作・フォーカス・再表示が成功。
- Windows版のSDK ABI試験（Wine 8）: 100インスタンス、float32/64、ノート、状態保存、ライフサイクルが成功。
- Windows x86_64 MSVCのバンドル生成: 成功。ZIP内のWindows用VST3パス、PE形式、コミットID、ライセンス通知を検証。
- Linuxの通常画面・選択状態・ノブ操作中の画像を生成した。

## 参照

- [baseviewの不具合報告 #362](https://github.com/RustAudio/baseview/issues/362)
- [Windowsタイマー修正 #365](https://github.com/RustAudio/baseview/pull/365)
- [baseview 0.4.2](https://github.com/RustAudio/baseview/releases/tag/v0.4.2)
- [SetTimer](https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-settimer)
- [KillTimer](https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-killtimer)
