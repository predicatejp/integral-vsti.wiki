# 最終CIのABI検証fixtureの修正

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

課題は、ローカルで成功したABI/GUI試験がCIのLinux/Windowsで失敗した理由の切り分けである。最適化実装のRustテストは両OS・MSRV/stableで各112件成功した。

| 環境 | 失敗 | 対応 | ローカル検証 |
| --- | --- | --- | --- |
| Windows MSVC /W4 /WX | checkFm内の内側pointsが外側の変数名を隠しC4456 | 内側をcarrierPointsへ改名 | g++の警告エラー指定でcompile成功 |
| Linux GUI | beginEdit受信直後のcursor非表示assert | 既存waitForでOS側の反映を待つ | Xvfbの全GUI操作とABI100instances・float32/64成功 |

変更はtests/abi-smoke.cppとtests/gui-smoke.hの+3/-3行。X11のカーソル画像取得は別接続を使い、ホストへの編集開始通知とカーソル非表示の反映完了は同時とは限らない。待機は既存の期限付きpollを使い、非表示の検証条件自体を維持した。

[元CI](https://github.com/predicatejp/integral-vsti/actions/runs/41784885042)と修正後のCI結果を、最終検証一覧へ記録する。

## Windowsでの終了側観測

2回目のCIではLinuxのABI・GUI・Validatorが成功し、Windowsはノブ操作後の`cursorVisible()`即時assertで失敗した。Windowsの終了処理はカーソル復元APIを編集終了通知より先に呼ぶため、この結果だけで原因を描画遅延と断定しない。残りの終了側3観測も期限10秒の条件待ちとし、失敗時のカーソル状態・キャプチャ・フォーカス・座標を記録する。復元の条件は維持する。

Windowsのカーソル形状は[`WM_SETCURSOR`](https://learn.microsoft.com/en-us/windows/win32/menurc/wm-setcursor)でも更新される。子ウィンドウ側の処理とホスト側のフォーカスを含めて観測する。

標準23条件、新規18条件、Linux VST3の64/32bit各19条件は`0ff42a7`で完了した。検証fixtureの追加修正後も、この測定を破棄・選択し直さず、製品ソースの同一性を記録して最終配布版に対応付ける。

追加修正は`f275c9d`に記録した。終了側3箇所の条件待ちと、タイムアウト時のみの診断で+14/−4行。Linuxの厳格C++コンパイル、Xvfb GUI全操作とABI100インスタンス・float32/float64、Windows分岐のclang-clクロスコンパイルが成功した。

Miriは[`0ff42a7`のCI](https://github.com/predicatejp/integral-vsti/actions/runs/41788153762)で94件成功・15件ignore。製品Rustコードを維持したまま、丸め摂動が前提と合わない数値試験の設定と、Miriが担う検証範囲を整理した。ネイティブの112件は維持している。

最終コミットの[CI](https://github.com/predicatejp/integral-vsti/actions/runs/41791102678)と[PR target](https://github.com/predicatejp/integral-vsti/actions/runs/41791147204)を明示起動した。

### 追加診断で確認できた原因

3回目のWindows実行では、編集終了後の`flags=2`、非nullのカーソルハンドル、`capture=null`、ホストのキーボードへのfocus、要求した(20,20)への座標復帰を記録した。`flags=2`は[CURSOR_SUPPRESSED](https://learn.microsoft.com/en-us/windows/win32/api/winuser/ns-winuser-cursorinfo)で、タッチ・ペン入力によりOSが描画を抑制している状態を表す。アプリがカーソルを隠した状態`flags=0`とは異なる。期限待ちではこの状態を解消できない。

テストの座標変更は`SetCursorPos`であり、通常のマウス移動入力としての処理を追加して確認する。`CURSOR_SUPPRESSED`を表示成功として扱う修正は行わず、[SendInputの絶対座標マウス移動](https://learn.microsoft.com/en-us/windows/win32/api/winuser/ns-winuser-mouseinput)で再現条件を揃える。

失敗したParamIDは`ATTK`で、最初のAttackノブだった。キーボード試験より前から抑制されていたことを確認できる。Windowsの`movePointer`を仮想デスクトップ上の絶対座標`SendInput`へ変更する。座標量子化はMicrosoftの[WPF UIAutomation実装](https://github.com/dotnet/wpf/blob/main/src/Microsoft.DotNet.Wpf/src/UIAutomation/UIAutomationClientSideProviders/MS/Internal/AutomationProxies/Input.cs)を参照し、各画素に対応する16bit座標区間に入るよう切上げる。`CURSOR_SHOWING`を必須とする検証条件は維持する。

### 修正後の結果

`4f5df638c64e63d05e01129f7aa13f573cca38cb`の[Windows/Linux ABI・GUI・Validator](https://github.com/predicatejp/integral-vsti/actions/runs/41792616440)は両方成功した。Windowsの移動入力への置換は+12/−1行で、clang-clの警告エラー指定と座標換算1,935,124条件も成功した。GUIの表示必須条件を保ったまま、マウス入力として実行することで検証を通過した。

診断用の待機・記録は失敗を成功扱いにするためではなく、カーソルハンドルの復帰とOSの描画抑制を区別するために使用した。

## Miriの実行時間

同じ94件構成は0ff版のCIで24分程度で成功したが、4f5版のCIでは30分の上限に達した。失敗assertや未定義動作の報告はなく、最後のVoice試験を実行中だった。最大設定の位相変調試験だけで7分11秒を使っていたため、Miriでは44.1kHz・全5波形・最大32Voice・7Unison・8sample系列へ絞る。ネイティブ側の44.1/48/96kHz走査は維持する。

独立レビューでは、この最小レートでも周波数がrate未満／以上の双方を通り、新しい整数変換・表位置・2要素SSE2入出力のメモリ安全性の経路を維持することを確認した。表境界・折返し・整数変換端点は別のMiri試験でも扱う。変更後のネイティブ112件、Format、Clippyは成功した。

実測されたrunner間の時間差を踏まえ、Miriの上限は35分とした。条件削減で通常の仕事量を減らし、上限には実行環境の変動分を持たせる。

## 最終配布版の結果

`4aa7f97eb39324644ef9dd13d0eba16ff00f8f51` の [Rust CI](https://github.com/predicatejp/integral-vsti/actions/runs/41801707905) と [PR target](https://github.com/predicatejp/integral-vsti/actions/runs/41801712108) は成功した。Linux/Windows・stable/MSRVのRustテストは各112件、Miriは94件成功・15件ignore、ABI/GUIと公式Validatorは両OSで成功した。最終コミットに付いた`CI result`と`PR target`を [Check Run一覧](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-ci-fixtures/checks/final-check-runs.json) で照合した。

[最終CIメタデータ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-ci-fixtures/checks/final-ci.json) / [Miriの実行ログ](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/Final-ci-fixtures/checks/ci-miri-final.log)
