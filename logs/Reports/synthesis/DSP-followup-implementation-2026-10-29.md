# DSP追加改善の適用と再測定（2026-10-29）

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

[PR #34](https://github.com/predicatejp/integral-vsti/pull/34)。基準は`f492db9de23355839a924e0331a5dac3857b5d7c`、適用版は`40eb9f09100d145b796e69d2c0a8837b1bf5e9bf`。基準のDSPソースは[候補比較](DSP-followup-performance-2026-10-28)時の`bb93a4a`と同一であることを確認し、同じ基準ベンチマークを再実行した。

位相の折り返しを比較・減算へ置換し、変更した設定グループだけを全Voiceへ配送する。Qだけが変わるときはプリワープ係数を再利用し、Filter=None時はカットオフ倍率の指数計算を省く。カットオフ用Envelopeはバイパス中も進め、再有効化したサンプルで現在値を使用する。

本体30行追加・6行削除、回帰テスト83行追加、4ファイル。Voiceは832 bytes、Synthesizerは26,816 bytes。

## 検証

- releaseの56テスト、Clippy、フォーマット検査が成功。
- 全波形・全フィルタ・44.1/48/96kHz・Polyphony 1/4/32・定常/連続変調の2,064,384サンプルが基準とビット単位で一致。Filter・Unison切替、Polyphony減少/復帰、Note Off、再Note On、停止を含む。比較系列は候補比較と同じ。
- 個別のパラメーター更新が現在・将来の使用Voiceへ届くこと、バイパス中のNote Off・再Note Onを経たエンベロープが再有効化時に正しく使われることを回帰テストに追加。
- Linuxの公式SDKヘッダを使うABI・音声検証が成功（100インスタンス、float32/64、ノート、位相継続、波形オートメーション、状態保存、無音、ライフサイクル）。
- Windows MSVC releaseビルド・ZIP生成が成功。Windowsバンドルの配置、MZバイナリ、CRC、dirty=falseのコミット情報、ライセンス通知を検証。

Windows ZIPのバージョンは`dev-40eb9f09100d145b796e69d2c0a8837b1bf5e9bf`。SHA-256は`c14813747c32991edf1c0c4149c004432904b6ac1a20a9c9e43ced7b42f7557b`。

## 性能の再測定

Linux x86_64、Intel Core i9-14900K、CPU2固定、powersave、周波数固定なし。Rust 1.99.1 / LLVM 23.1.1、`opt-level=3`、`panic=abort`、`codegen-units=16`。既存の候補比較と同じ18ケースを48/96kHzで測定。4096回ウォームアップ、1バッチ20ms以上×7バッチ。前→後、後→前、前→後の3ラウンドを逐次実行し、各ラウンド中央値の中央値を掲載する。256操作ごとにFTZ/DAZを設定・復元する。

定常発音・毎サンプルQ/Detune/Cutoff変更・Cutoff AHDSR動作中・Filter=None・無音を含む。詳細な入力条件は[候補比較の測定条件](DSP-followup-performance-2026-10-28)を参照。負の短縮率は時間増加を表す。1音・32音の無音処理を含めて掲載し、小さな差は測定変動やコード配置の影響も含む。

### 48000 Hz

| 条件 | 変更前 ns/sample | 変更後 ns/sample | 短縮率 |
|---|---:|---:|---:|
| `synth/p1/u1/steady-saw` | 24.488 | 23.946 | +2.21% |
| `synth/p1/u1/steady-sine` | 30.236 | 29.972 | +0.87% |
| `synth/p1/u1/q-ramp` | 155.445 | 101.827 | +34.49% |
| `synth/p1/u1/detune-ramp` | 150.634 | 130.164 | +13.59% |
| `synth/p1/u1/cutoff-ramp` | 158.387 | 112.266 | +29.12% |
| `synth/p1/u1/cutoff-envelope` | 38.265 | 37.845 | +1.10% |
| `synth/p1/u1/bypass-envelope` | 25.014 | 21.463 | +14.20% |
| `synth/p1/u1/idle` | 11.492 | 11.496 | -0.03% |
| `synth/p32/u7/steady-saw` | 962.153 | 821.847 | +14.58% |
| `synth/p32/u7/steady-sine` | 1596.622 | 1517.302 | +4.97% |
| `synth/p32/u7/q-ramp` | 1490.447 | 972.086 | +34.78% |
| `synth/p32/u7/detune-ramp` | 1846.950 | 1627.722 | +11.87% |
| `synth/p32/u7/cutoff-ramp` | 1565.209 | 1402.541 | +10.39% |
| `synth/p32/u7/cutoff-envelope` | 1555.858 | 1436.655 | +7.66% |
| `synth/p32/u7/bypass-envelope` | 936.755 | 744.801 | +20.49% |
| `synth/p32/u7/idle` | 340.653 | 342.959 | -0.68% |
| `filter/lp2/steady` | 7.231 | 7.224 | +0.10% |
| `filter/lp2/q-ramp` | 29.022 | 22.661 | +21.92% |

### 96000 Hz

| 条件 | 変更前 ns/sample | 変更後 ns/sample | 短縮率 |
|---|---:|---:|---:|
| `synth/p1/u1/steady-saw` | 24.551 | 23.896 | +2.67% |
| `synth/p1/u1/steady-sine` | 30.242 | 29.935 | +1.02% |
| `synth/p1/u1/q-ramp` | 160.797 | 100.898 | +37.25% |
| `synth/p1/u1/detune-ramp` | 155.452 | 129.928 | +16.42% |
| `synth/p1/u1/cutoff-ramp` | 162.535 | 109.810 | +32.44% |
| `synth/p1/u1/cutoff-envelope` | 38.356 | 37.735 | +1.62% |
| `synth/p1/u1/bypass-envelope` | 25.023 | 21.463 | +14.23% |
| `synth/p1/u1/idle` | 11.485 | 11.490 | -0.04% |
| `synth/p32/u7/steady-saw` | 964.622 | 821.351 | +14.85% |
| `synth/p32/u7/steady-sine` | 1596.529 | 1516.684 | +5.00% |
| `synth/p32/u7/q-ramp` | 1406.760 | 970.673 | +31.00% |
| `synth/p32/u7/detune-ramp` | 1853.758 | 1627.599 | +12.20% |
| `synth/p32/u7/cutoff-ramp` | 1509.292 | 1342.576 | +11.05% |
| `synth/p32/u7/cutoff-envelope` | 1447.706 | 1332.444 | +7.96% |
| `synth/p32/u7/bypass-envelope` | 941.665 | 743.714 | +21.02% |
| `synth/p32/u7/idle` | 340.074 | 343.151 | -0.90% |
| `filter/lp2/steady` | 7.228 | 7.224 | +0.06% |
| `filter/lp2/q-ramp` | 29.020 | 22.836 | +21.31% |

[全ラウンドの生データ](DSP-followup-implementation-2026-10-29-raw)
