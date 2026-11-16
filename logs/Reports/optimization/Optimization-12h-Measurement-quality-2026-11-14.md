# 測定品質と中断した試行

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

[調査全体](Optimization-12h-2026-11-14)

性能測定は排他lockとCPU固定を用い、ビルド・音声検証・図作成を同時に走らせない。以下はこの手順からの逸脱または中断を記録したもので、都合のよい試行だけを残さないため原データも保持する。時刻はUTC。

| 時刻 | 事象 | 扱い |
| --- | --- | --- |
| 16:09:00〜16:09:35頃 | Wine起動確認をlock外で実行 | V9初回が重なった可能性があるため、全23条件×10ブロックを同一計画で再実行。原結果とclean結果を保存。 |
| 15:57:04 | E10初回が4ブロック後に終了コード143で中断 | 同一7条件×10ブロックを全て再実施。完了試行は16:21:21〜16:22:23。 |
| 16:17〜16:20:59頃 | Wiki内容検索がGitの自動packをlock外で起動 | V7初回を採否に使わず、全11条件×10ブロックを再実施。E10完了試行は検索停止の約22秒後に開始したが、背景処理の終了時刻に不確かさが残る。 |
| 20:01:57〜20:01:58、20:02:55〜20:02:59、20:10:37〜20:11:03 | rootのローカル検証3件がclone内の相対lockを作り、共通の排他制御から外れた | E51・E53と重複。原データを保持し、全8ケース×10ブロックを同一計画で再測定。以降lockは絶対パスへ統一。 |
| 22:23〜22:26頃 | R15 Linux初回が3ブロック目に終了コード143で中断 | 結果JSONの生成前に終了。同じ41条件・10ブロック・seedで全条件を再実施し、中断ログを保存。原因は特定できていない。 |
| 22:42:20〜22:42:27 | asm集計のregex走査がlock/CPU固定なしで約6.4秒実行 | P1のVST Pitch-only測定（22:41:49〜22:42:43）と重複。原結果を採否に使わず、同じ6条件・10ブロック・seedで全条件を再実行。以降はasm/バイナリの走査も共有lock内・CPU16〜31へ固定。 |
| 22:24:23〜22:25:02の間 | asm全体の集計がlock/CPU固定なしで約0.306秒実行 | V54 ADAA indexの測定（22:24:27〜22:26:26）と重複の可能性。原結果を採否に使わず、同じ41条件・10ブロック・seedで全条件を再実行。 |
| 17:54頃 | 同時のコンパイルでメモリ不足 | 以降は共有測定lock内でビルド専用lockも取得し、コンパイラを直列化。 |
| 19:43頃 | A11の音声検証がビルド完了前に開始されmetadata不足で停止 | 音声比較前の準備エラー。元ログを保存し、ビルド完了後に全条件を実施。 |
| 16:52〜16:54頃 | 別のWiki検索で自動packが再発 | typed換算の41条件を同一計画で再実施。E15は終端に重複の可能性があり、採否根拠から外した。以降Wiki履歴検索を停止し、必要な個別ファイルだけlock内・auto GC無効で取得する。 |

中断や干渉の疑いを理由とする再実行は、結果の良し悪しによらず対象計画全体をやり直す。ブロックや外れ値の選別は行わない。新しい統合版・別の構成の測定は、実装を固定した別実験として記録する。

## 保存した原データ

- [automation-typed-interference.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/automation-typed-interference.json)（235.2 KiB）。
- [automation-typed-interference.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/automation-typed-interference.wallclock.json)（0.1 KiB）。
- [effects-e15-chorus-cast.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/effects-e15-chorus-cast.json)（47.4 KiB）。
- [effects-e15-chorus-cast.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/effects-e15-chorus-cast.wallclock.json)（0.1 KiB）。
- [effects-e51-c16-reverb-pairs-simd.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/effects-e51-c16-reverb-pairs-simd.json)（47.7 KiB）。
- [effects-e51-c16-reverb-pairs-simd.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/effects-e51-c16-reverb-pairs-simd.wallclock.json)（0.1 KiB）。
- [effects-e53-c23-delay-split.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/effects-e53-c23-delay-split.json)（47.6 KiB）。
- [effects-e53-c23-delay-split.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/effects-e53-c23-delay-split.wallclock.json)（0.1 KiB）。
- [root-r15-linux-interruption.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/root-r15-linux-interruption.json)（0.5 KiB）。
- [voice-c25-adaa-index.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/voice-c25-adaa-index.json)（234.8 KiB）。
- [voice-c25-adaa-index.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/voice-c25-adaa-index.wallclock.json)（0.1 KiB）。
- [voice-direct-periodic.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/voice-direct-periodic.json)（133.8 KiB）。
- [voice-prewarp-hybrid.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/voice-prewarp-hybrid.json)（64.5 KiB）。
- [voice-prewarp-hybrid.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/voice-prewarp-hybrid.wallclock.json)（0.1 KiB）。
- [vst-borrowed-parameters-windows.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/vst-borrowed-parameters-windows.json)（38.7 KiB）。
- [vst-borrowed-parameters-windows.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/vst-borrowed-parameters-windows.wallclock.json)（0.1 KiB）。
- [vst-pitch-only.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/vst-pitch-only.json)（38.0 KiB）。
- [vst-pitch-only.wallclock.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-14/quality/vst-pitch-only.wallclock.json)（0.1 KiB）。

音声一致のfingerprintは速度実験に付随する再現性確認であり、許容誤差の評価は[独立の波形比較](Optimization-12h-Audio-2026-11-14)で行う。

## 追加確認

2026-11-13 23:33:58.05〜58.15および23:34:12.79〜12.86に、asm解析がlock/CPU固定なしで約0.051秒・0.017秒実行された。第1回はR20 Windowsの測定終了23:33:57.921より後、第2回はE74 Windows（23:33:58.510〜23:34:59.576）と重複した。E74原データを保存して採否から除き、全6条件・10ブロックを同じseedで再実行した。R20の測定区間には重複しない。

共有cutoffのMiri初回では既存project指定の -Zmiri-no-extra-rounding-error を付け忘れ、powf/tanの追加摂動によってbit比較が失敗した。メモリ違反ではなく検証条件の不備として初回ログを保存し、同じテストをproject既定flag付きで再実行し、806.48秒で成功した。元の失敗ログと再試行条件は[V63](Optimization-12h-V63-final-miri-2026-11-14)へ保存した。

最終性能検証の初回driverは2026-11-14 00:05:49 UTCに開始し、終了コード143で停止した。最後に確認した状態は測定lock待機で、測定stdoutは空、完了ブロック・run_blocksのwallclock記録は保存されていなかった。終了後に残存driver・測定binaryがないことを確認した。事前に固定した6比較の計画とseedを変更せず、00:11:54 UTCから全計画を再開した。
