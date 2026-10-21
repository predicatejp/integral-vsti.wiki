# 明示的SIMDの比較実験

## 結果

現構成ではユニゾン内の波形生成・位相更新が有望。SSE2で32 Voice×7 Unisonのサイン波を**26.7%**、Sawを**9.9%**短縮した。AVX2は同ISAの通常Rust版が既に速く、明示SIMDのSawはかえって遅くなった。Voice間のSVFは、状態を集めて書き戻す費用を含めると今回の試作では改善しなかった。

本体へは採用していない。近似テーブル由来の波形差は[別の波形・スペクトル検証](DSP-waveform-spectrum-audit-2026-10-21)へ分けた。SIMDの数値比較はテーブル導入済みの同じ基準版に対する比較であり、テーブルの近似誤差を正当化するものではない。

## 条件と比較表

Linux x86_64、Intel Core i9-14900K、P-core CPU0固定。Rust 1.99.1/LLVM23.1.1、`opt-level=3`、`panic=abort`、`codegen-units=16`。基準は`94c4221`。SSE2は汎用x86_64、AVX2は`target-feature=+avx2`。native/FMA/fast-mathは使わず、全構成f64。各ISAの通常Rust版も自動ベクトル化を有効にする。FTZ/DAZは全構成で有効。

CPU周波数は固定せずgovernorはpowersave。全計測を逐次実行し、20ms以上×7バッチの中央値を、構成順をシャッフルした3ラウンドの中央値で比較した。数値はns/出力サンプル。48kHz、LowPass2、既定AHDSR、Detune30 cent、MIDI48〜79、32 Voice×7 Unison、1秒予備発音後の定常値。

| 構成 | Sine ns | 同ISA比 | Saw ns | 同ISA比 |
| --- | ---: | ---: | ---: | ---: |
| sse2-scalar | 1934.0 | +0.0% | 987.4 | +0.0% |
| sse2-unison | 1417.1 | -26.7% | 889.9 | -9.9% |
| sse2-voice | 2034.7 | +5.2% | 1071.7 | +8.5% |
| sse2-both | 1489.1 | -23.0% | 965.0 | -2.3% |
| sse2-batch-scalar | 1957.9 | +1.2% | 1015.0 | +2.8% |
| avx2-scalar | 1742.2 | +0.0% | 820.3 | +0.0% |
| avx2-unison | 1458.5 | -16.3% | 857.1 | +4.5% |
| avx2-gather | 1417.8 | -18.6% | 852.6 | +3.9% |
| avx2-voice | 1772.4 | +1.7% | 906.6 | +10.5% |
| avx2-both | 1479.0 | -15.1% | 940.0 | +14.6% |
| avx2-batch-scalar | 1648.1 | -5.4% | 788.4 | -3.9% |

- `scalar`: 本体の通常Rust実装。自動ベクトル化を禁止していない。
- `unison`: ユニゾン内の波形生成と位相更新をSSE2 f64×2 / AVX2 f64×4で実行。正弦波のLUT読出しは通常loadで集める。
- `gather`: AVX2のunison版でLUT読出しだけをhardware gatherに変更。
- `voice`: 発振器は通常処理のまま、同じ時刻のVoiceのSVF状態を集めて並列演算し書き戻す。
- `both`: unisonとvoiceの両方。
- `batch-scalar`: voiceと同じバッチ構成で、SVF演算は通常Rustループ。自動ベクトル化は有効。

水平加算は既存と同順に保つ。端数は通常ループで処理するため、7ユニゾンではSSE2は2+2+2+1、AVX2は4+3。未使用位相を進めない。

32 Voice×1 Unisonではunison版がSSE2で1005.5→1023.1 ns、AVX2で1002.9→1054.5 nsと悪化。採用時は少数レーンを既存経路へ分ける設計が必要で、今回それは実装していない。

## 他の候補と費用

| 対象 | 通常Rust | 明示SIMD | 判断 |
| --- | ---: | ---: | --- |
| 連続配置SVF、SSE2、2フィルタ/回 | 12.529 ns | 12.484 ns | 差は僅少 |
| 連続配置SVF、AVX2、4フィルタ/回 | 12.955 ns | 8.271 ns | 約36%短縮。ただしデータ収集・書戻しを含めない |
| f64→f32、左右2出力、SSE2、256サンプル/回 | 33.772 ns | 45.562 ns | 明示化で悪化 |
| f64→f32、左右2出力、AVX2、256サンプル/回 | 17.417 ns | 23.221 ns | 明示化で悪化 |

SVF単体が速くても音源全体で速くなるとは限らない。`batch-scalar`の方がVoice明示SIMDより速いケースもあり、処理順・コンパイラの自動ベクトル化・詰替え費用の影響が大きい。`objdump`で明示版のpacked演算・gather、通常Rustバッチの自動生成packed除算を確認した。

出力変換は、既にループをコンパイラが最適化でき、今回の単純なintrinsics化は改善にならなかった。この単体試験はVST3のイベント処理やバッファ書込み全体を含まない。

追加候補（以下は速度を未測定）:

- Voice間のエンベロープ・発振器処理。独立性はあるが、各Voiceの段階・ノート世代が異なるのでmask処理とデータ配置の費用がある。
- 状態を常時レーン単位に連続配置するSVF。単体結果は有望だが、既存Voice所有構造の変更になるため、本体へ無断で導入しない。
- 連続サンプル間の発振器演算。イベント・毎サンプルのパラメータ変化を跨がない範囲の分割が必要。
- 音声バッファの合成。既に生成済みの異なるサンプルなら並列化できるが、同一サンプルのVoice合計を再結合すると丸め順が変わる。

SVFの連続時刻は前サンプルの積分器へ依存し、2段直列も第2段が第1段の出力へ依存するため、単純に同時演算にはできない。Detune倍率や周波数係数は既に設定変更時だけ計算するため、定常発音のSIMD優先度は低い。

## 数値・安全性と再現

11構成すべてで、同ISAの基準に対し258,048サンプルがbit単位で一致。44.1/48/96kHz、全波形、全フィルタ、Voice数1/3/4/7/31/32、複数ユニゾン数、パラメータ変化、Note On/Off、Polyphony減少/復帰、停止を含む。加えて全ユニゾン数・4波形・位相ラップ・端数レーン、NaN/Infを含む出力変換を確認した。

AVX2バイナリは汎用ISAのprobeでCPU対応を確認後にだけ実行する。CPU検出をサンプルごとには行わない。採用時の初期化dispatch費用は未測定。intrinsicsは対象ISAの保証が必要。[Rust公式core::arch](https://doc.rust-lang.org/core/arch/index.html)、[AVX2 gather](https://doc.rust-lang.org/core/arch/x86_64/fn._mm256_i32gather_pd.html)。

```sh
python3 benchmarks/run-simd.py --cpu 0
python3 benchmarks/run-simd.py --cpu 0 --verify-only
```

本体のコピーをtarget以下へ生成する実験。元ソースを書き換えず、依存を追加しない。[全ケースのCSV・ビルド条件・数値検証](https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/simd-experiment-2026-10-21.zip)。再現コードはリポジトリの`benchmarks/run-simd.py`と`benchmarks/simd/`。

単一CPU・Linuxでの結果。Windows/MSVC、AMD、別世代CPU、実DAW、オーディオ締め切りの最悪時間は未確認。データ配置やコード生成を含む比較のため、小さな速度差を特定命令だけの効果と見なさない。
