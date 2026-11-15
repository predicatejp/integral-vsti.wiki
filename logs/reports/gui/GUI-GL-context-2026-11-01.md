# ホストのOpenGLコンテキスト復元（2026-11-01）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-GUI) · [技術資料](Technical-Guide)

## 原因と修正

WindowsではホストとプラグインのGUIが同じUIスレッドを使う。プラグイン描画後の`make_not_current`はコンテキストを解除するだけで、直前のホストのコンテキストへ戻さない。画面作成中もbaseviewが一時コンテキストを使用するため、描画だけでなく作成・破棄も保存復元が必要になる。

`wglGetCurrentContext`と`wglGetCurrentDC`で直前の設定を保存し、スコープ終了時の`Drop`から`wglMakeCurrent`で復元するWindows専用ガードを追加した。画面作成・描画・破棄に適用し、途中のエラーで戻る経路も同じガードで復元する。保存先がnullなら未設定の状態へ戻す。生ポインターを持つガードはSend/Sync不可とし、同じスレッドの短いスコープ内で使う。

- 基点: `6110a12969ecb0dfb954b8fca6cd21876b720444`（描画再入修正のマージ後）
- 修正: `ceff5c89c2f13f35da13655f333013be71ecd599`
- 本体差分: 57行追加・1行削除。回帰試験・説明を合わせて7ファイル122行追加・2行削除。

## 検証

Windows x86_64 MSVCの最適化バイナリをWine 8、Xvfb、ソフトウェアOpenGLで実行した。Wine 8が持たない`ProcessPrng`は検証環境の補助DLLから`BCryptGenRandom`へ転送した。

継続用の回帰試験を既存の`tests/gui-smoke.h`へ追加した。ホスト用GLコンテキストが有効な場合と未設定の場合を交互に試し、HGLRCとHDCの両方を照合する。毎回の再描画では実際に`glClear`へ到達したことも確認する。作成失敗は、Painterの初期化後に編集配送タイマーの作成を1回失敗させて再現する。

| 試験 | 結果 |
| --- | --- |
| 修正前（`a92a5d5076d2a2da04c80d1c45ca47a593049118`） | 作成失敗から戻った時点で、ホストのコンテキスト復元を検査するassertionが失敗 |
| 修正後の再描画400回 | HGLRC・HDCを全回維持 |
| 修正後の画面開閉4回 | 作成・破棄後の設定を維持 |
| 修正後の作成失敗4回 | エラーから戻った後の設定を維持し、続く作成も成功 |
| 描画再入30回・ノブ操作30回・値変更1,200回・表示3回 | 入れ子の描画でもコンテキストを維持し、描画終了後の編集通知に成功 |

- Rust: 75テスト、fmt成功。Linux・Windows両ターゲットのClippy成功。
- Linux SDK ABI・GUI: 100インスタンス、ノート、float32/64、状態保存復元、マウス操作、フォーカス、再表示に成功。画面画像を保存。
- Windows SDK ABI（Wine 8）: 100インスタンスの試験に成功。
- Windows ZIP: `Contents/x86_64-win/SampleVsti.vst3`のPE形式、コミットID・バージョンの一致、`dirty=false`、ライセンス通知を検証。

## 仕様の参照

- [wglMakeCurrent](https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-wglmakecurrent): スレッドのカレントコンテキストを切り替える。null指定は解除する。
- [wglGetCurrentDC](https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-wglgetcurrentdc): カレントコンテキストに関連付けられた描画先を取得する。
