# 統合後の残存処理：6条件のCallgrind比較

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Optimization) · [技術資料](Technical-Guide)

比較元`27ecc45`と統合候補`8c9754d`を同じ23ケース版fixtureで比較した。動的命令数は6条件で34.50〜55.96%減少し、メモリー読出し・書込み・条件分岐も減った。残った負荷は、PMのADAAテーブル評価、通常波形の生成、Detune変更時の未使用ADAAテーブル準備、Sustain変更時のEnvelope再準備へ集中している。

## 計測の意味と条件

Callgrindの命令・参照・分岐カウンターを収集した。下表の比率はCPU時間の改善率ではない。関数内訳は子関数を含めないexclusive値を集計し、同じ関数が複数ソース位置へ分かれた項目を合算した。インライン化されたFilter等はVoice側へ計上される。[Valgrind Callgrind公式マニュアル](https://valgrind.org/docs/manual/cl-manual.html)

- CPU8に固定。Intel Core i9-14900K、Linux x86_64、rustc1.99.1。最適化3、panic=abort、codegen-units=16。
- Valgrind3.19.0、`--tool=callgrind --cache-sim=yes --branch-sim=yes`。
- 48kHz、256frame、測定用音声4秒。プロセス全体のカウントには初期化、2秒の準備2回、4秒のburn-in1回も入り、生成量は各回12秒＝576,000ステレオframe。
- 各実装・各ケースを1回ずつ取得。実時間の統計的判定には別の無作為化ブロック測定を使用する。
- 同一harness SHA256 `ef80fbe63acc1900e24d90db57965cfae13b0e5c84a5ee7423281350a9e2e888`。ソース・バイナリーのSHA256は[counts.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P3-residual-profile/profile-latest-assets/counts.json)へ記録。

[[logs/assets/optimization-12h-2026-11-04/P3-residual-profile/profile-latest-assets/instructions.png|alt=命令と関数内訳]]

| ケース | 命令Ir | 読出しDr | 書込みDw | 条件分岐Bc | 誤予測Bcm |
|---|---:|---:|---:|---:|---:|
|phase-mod-bell|-49.42%|-43.44%|-47.53%|-52.77%|-86.20%|
|saw-chords|-55.96%|-54.39%|-68.92%|-58.84%|-75.74%|
|soft-bass|-48.08%|-47.33%|-49.67%|-48.96%|-62.25%|
|auto-resonance|-50.53%|-45.68%|-59.33%|-49.27%|-33.04%|
|extra-auto-detune|-34.50%|-28.28%|-45.65%|-34.88%|-59.12%|
|extra-auto-amp-sustain|-38.09%|-29.72%|-50.25%|-40.39%|-60.54%|

負値は減少。命令数の絶対値：

| ケース | 比較元Ir | 候補Ir |
|---|---:|---:|
|phase-mod-bell|2,424,820,717|1,226,489,354|
|saw-chords|4,975,314,078|2,191,212,240|
|soft-bass|1,090,392,099|566,169,064|
|auto-resonance|5,517,728,661|2,729,505,207|
|extra-auto-detune|7,977,048,060|5,224,989,135|
|extra-auto-amp-sustain|6,407,695,811|3,966,709,784|

## 残存する関数の内訳

以下は候補の全命令に対する比率。Voice内部にインライン化された処理は独立計上できないため、Voiceを単一のDSP演算として解釈しない。

| ケース | 上位のexclusive命令比率 |
|---|---|
|phase-mod-bell|`<oscillator::adaa::Bank>::generate_sample::{closure#0}` 36.29%<br>`<voice::Voice>::generate_pipeline_samples` 27.40%<br>`<oscillator::Oscillator>::generate_antialiased_sample::<true>` 18.10%<br>`floor` 7.71%<br>`<envelope::Envelope>::update_sample` 6.18%<br>`<synth::Synthesizer>::generate_samples` 1.68%<br>`<voice::Voice>::generate_sample` 1.26%|
|saw-chords|`<voice::Voice>::generate_samples` 62.52%<br>`<oscillator::Oscillator>::generate_bandlimited_sample::<true>` 28.17%<br>`<envelope::Envelope>::update_sample` 5.19%<br>`<voice::Voice>::generate_sample` 2.15%<br>`<synth::Synthesizer>::generate_samples` 1.41%<br>`main` 0.50%<br>`memcpy/memmove [resolved libc IFUNC]` 0.02%|
|soft-bass|`<voice::Voice>::generate_samples` 44.09%<br>`<oscillator::Oscillator>::generate_bandlimited_sample::<true>` 11.80%<br>`<distortion::Distortion>::process_adaa_samples::<true>` 11.45%<br>`<envelope::Envelope>::update_sample` 8.94%<br>`distortion::soft::second` 7.11%<br>`tan [resolved libm IFUNC]` 4.99%<br>`exp2` 4.17%|
|auto-resonance|`<voice::Voice>::generate_sample` 59.59%<br>`<oscillator::Oscillator>::generate_bandlimited_sample::<true>` 22.62%<br>`<synth::Synthesizer>::set_parameters` 6.35%<br>`<envelope::Envelope>::update_sample` 4.17%<br>`<synth::Synthesizer>::generate_sample` 3.17%<br>`memcpy/memmove [resolved libc IFUNC]` 2.71%<br>`<Playback>::generate_samples` 0.74%|
|extra-auto-detune|`<voice::Voice>::generate_sample` 33.59%<br>`<oscillator::adaa::Bank>::new` 12.64%<br>`<oscillator::Oscillator>::prepare_sample` 12.04%<br>`<oscillator::Oscillator>::generate_bandlimited_sample::<true>` 11.80%<br>`<synth::Synthesizer>::set_parameters` 9.08%<br>`<oscillator::wavetable::Selection>::new` 7.08%<br>`compiler_builtins::math::libm_math::fmod::fmod` 4.03%|
|extra-auto-amp-sustain|`<voice::Voice>::generate_sample` 43.71%<br>`<oscillator::Oscillator>::generate_bandlimited_sample::<true>` 15.56%<br>`<synth::Synthesizer>::set_parameters` 11.46%<br>`<envelope::Envelope>::refresh_value` 10.58%<br>`<envelope::Envelope>::set_input` 8.71%<br>`<envelope::Envelope>::update_sample` 2.87%<br>`<synth::Synthesizer>::generate_sample` 2.18%|

## メモリーと分岐のモデル

[[logs/assets/optimization-12h-2026-11-04/P3-residual-profile/profile-latest-assets/modeled-rates.png|alt=モデル上のミス率]]

I1は32KiB/8way、D1は48KiB/12way、LLは37,748,736byte/18way、line64byteというValgrindのモデル。命令と参照が減ってもD1ミスの件数や割合は一律には減らない。Saw chordsのD1読出しミスは18.54%、書込みミスは137.19%増えた。レジスター保持・処理順・バッファ配置で参照のまとまり方が変わるため、残ったミスを実CPUの時間へ直接換算しない。キャッシュ・分岐モデルは簡略化されており、現代CPUの実測カウンターと同一ではない。[Valgrind Cachegrind公式マニュアル](https://valgrind.org/docs/manual/cg-manual.html)

## 次の改善候補と判断

1. **未使用ADAAテーブルの準備省略を再評価する。** PM=0のDetune連続変更で`Bank::new`が12.64%。通常波形は通常テーブルのみ、PM波形はADAAテーブルのみを準備し、モード切替を既存入力キャッシュのキーへ追加する。旧R24ではDetune−12.35%に対し他4ケースが0.52〜0.62%有意悪化した。今回は発振器ごとの準備maskが入った`8c9754d`を基点に独立再評価する。
2. **Sustainだけの変更時の境界再計算を検討する。** `refresh_value`10.58%、`set_input`8.71%、`ceil`1.44%。時間・rate・peakが同一で段の内部なら境界位置は変わらず、値だけ更新する余地がある。同時Note Onの開始値、Release開始値の再評価、HoldとSustainの共用Segment、丸め境界を維持する必要がある。追加Stateを持たず既存pendingの1bitを使う机上案は約30〜45行。性能効果は未確定で、候補1を先に評価する。
3. **PMテーブル評価の命令と戻り値を削る。** Bank評価36.29%とADAA発振器18.10%が残る。音声・変調に使わない発振器の配列戻り値省略を別候補で検証する。floorの整数化やmagic-number版は既実験でPMが1.31%／0.93%悪化しており、同じ案を繰り返さない。
4. **SoftとSVFの精度を保った局所整理を継続する。** Softでは`second`7.11%、ADAA系列11.45%、cutoff用tan4.99%、exp2 4.17%。近似多項式・強制inline・Stateコピーは既実験の精度または性能条件で保留／見送り。3点の並べ替え処理を別の厳密同値候補として検証する。

5. **通常音程で投機実行される剰余の分離を検討する。** Detuneケースでは`prepare_sample`からfmodが7,257,632回呼ばれ、子関数込みで全命令の4.72%を占める。ソースの`hz < rate`判定に対し、帯域波の機械語はfmodを先に実行してから結果をマスク選択する。Sine側は分岐で省略されている。高周波側の剰余だけを小さいcold helperへ分離する方法が考えられる。R24再評価版にも通常帯域波の同じ形が残る。根拠は[準備関数の機械語](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P3-residual-profile/profile-latest-assets/oscillator-prepare-assembly.txt)と[Detuneの呼出し元内訳](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P3-residual-profile/profile-latest-assets/detune-callers.txt)。

libmの`0x71ac0`は現在の共有ライブラリーで解決されたtan、libcの`0x152a80`はmemcpy/memmove共通実装である。`dladdr`で得たoffsetとライブラリーSHAを[library-symbols.json](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P3-residual-profile/profile-latest-assets/library-symbols.json)へ保存した。Auto Resonanceではこのコピー関数が2.71%、Auto Sustainでは1.87%を占める。

## 生データと再現

- [全イベントCSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P3-residual-profile/profile-latest-assets/events.csv)、[全関数・条件JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P3-residual-profile/profile-latest-assets/counts.json)。
- `profile-latest-assets/*-*.callgrind.gz`は12回の生データ、同名`.txt`はexclusive集計、`.log`は実行記録。公開ファイル中の一時checkout絶対パスだけをプレースホルダーへ置換した。
- [再現コード・完全なソース差分](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/optimization-12h-2026-11-04/P3-residual-profile/profile-latest-reproduction.tar.gz)。比較元のsrcへ各パッチを独立適用し、同梱fixtureで再ビルドする。

本プロファイルは以降の候補選定に使い、最終版の実時間・波形誤差は最終ソースを固定して別に確認する。
