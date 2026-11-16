# Rate変更を次の音声処理へ反映する

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[PR #95](https://github.com/predicatejp/integral-vsti/pull/95)、base: `main`。

比較元main: `139ea8efdeb3758d3144cde750a4b4625b30885b`。試作実装: `296b45468b354616b987ee1b37fa271c21419fed`。

## 採用判断：メモリ使用量のため不採用

2026-11-12、PR #95をマージせずクローズした。最大x4のディレイ履歴を全3スロットへ事前確保すると、44.1/48 kHzではDelayだけで96 MiBを常時使用し、x1時の24 MiBから72 MiB増加する。DelayがOffのスロットにも同じ容量を確保するため、この方式は採用しない。

ホストレートをFsとした確保式は、1スロットのフレーム数が`next_power_of_two(ceil(Fs × 4 × 8秒) + 2)`、合計バイト数が`フレーム数 × 2チャンネル × 8バイト(f64) × 3スロット`。48 kHzでは必要1,536,002フレームを2,097,152フレームへ切り上げ、32 MiB×3となる。

以下に再現条件、試作方式、スペクトル、性能測定を調査記録として保持する。

## 課題1: GUIだけ変更され、処理倍率が変わらない

Saw、Soft、Gain +48 dB、Limiter Off、Master 0 dB、ノート108〜120で、Rateを変更しても音が変わらないという報告を調査した。再現試験ではMixを100%とし、Sineプリセットを基にOsc1だけを発音、Unison 1、Phase Zero、音量AHDSRはA/H/D/R=0・S=1、Voiceフィルタ・EQをOffにした。

旧実装 `5f0841b34c6f8b9cf5ca5258525fb6276ac0547a`（[PR #53](https://github.com/predicatejp/integral-vsti/pull/53)）は、`Synthesizer::set_parameters`で希望倍率を保存し、音声生成中の切替処理で適用していた。固定遅延と確保済み履歴を用い、ホストによる再有効化を切替の条件としていなかった。

[共有オーバーサンプリング](Effect-Oversampling-2026-11-12)を追加した比較元mainでは、UIから`restartComponent(kLatencyChanged)`を通知し、`setActive(true)`で倍率を適用する設計になった。このため、通知後もホストが再有効化せず処理を続けると、表示・保存値だけが変わり、DSPは元の倍率を維持する。

SDKを用いたABI試験の通知先を「新しい遅延の照会だけを行い、停止・再有効化を行わない」条件にして再現した。48 kHz・ノート108を保持し、8192サンプルずつ生成、各切替の先頭1024サンプルを除いて測った結果は次の通り。区間の位相による小差があるため、同じ倍率でもRMSの末尾は一致しない。

| 実装 | x1選択時のRMS | x2選択時のRMS | x4選択時のRMS |
| --- | ---: | ---: | ---: |
| 比較元main | 0.885803 | 0.885724 | 0.885753 |
| 修正後 | 0.885803 | 0.947897 | 0.961735 |

比較元は新しい回帰試験の倍率別出力確認に失敗し、修正後はfloat32/float64、ノート108〜120のすべてで成功した。各ノートのx1→x2→x4切替中にNote Onを送り直していない。

## 課題2: その場で切り替え、音声処理中の確保を避ける

`setupProcessing`でホストレート×4のDelay・Reverb・Chorus・Limiter履歴を用意する。Rate変更を受けたDSPは、確保済み領域を使って内部レート・係数・有効長を更新する。Voiceのノート・位相・エンベロープは継続し、エフェクト・EQ・Limiter・リサンプラの履歴を初期化する。

UIスレッドからの`restartComponent(kLatencyChanged)`は継続し、`getLatencySamples`は選択した倍率の遅延を直ちに返す。音声の倍率変更は次の処理で行い、通知に対するホストの再有効化と分離する。保存値の復元にも同じ経路を使う。

[VST3のRestartFlags](https://steinbergmedia.github.io/vst3_doc/vstinterfaces/namespaceSteinberg_1_1Vst.html)では、`kLatencyChanged`への応答として停止・再有効化が規定される。この応答を待たず音源内部を更新するのは本音源の設計方針であり、標準の遅延変更通知は維持する。

各倍率の遅延は48 kHzで243/305/308ホストサンプル。44.1/48/96 kHzでインパルス位置との一致を検証した。Limiterは確保容量と現在の5 ms先読み長を分離する。

48 kHz・ノート120を保持し、3スロットを同じ種類に揃えて全7種類を順に設定した。各種類でx4→x1→x2→x4→x1の計35回、倍率を変更した一時的なallocator計測では、変更と直後256サンプルの処理中の確保0回・解放0回。設定更新単体の最大所要時間は1.124 µsだった。単発の最大値はリアルタイム期限を保証する上限ではない。

代償は常時確保する履歴の増加である。44.1/48 kHzのDelay3スロット分は、従来x1=24 MiB・x2=48 MiB・x4=96 MiBだったものが、全倍率96 MiBになる。複数DSPを並列保持せず、同じ履歴を再設定して使用する。

## 課題3: 倍率ごとのスペクトルと最大Gain時の出力

44.1/48 kHz、ノート108〜120、x1/x2/x4の78条件。各倍率の遅延を差し引き、安定区間の65,536サンプルを比較した。倍率が適用された状態のmain対修正後は最大絶対誤差0で、切替経路の修正が定常波形を変えていないことを確認した。

![倍率ごとのスペクトル](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-rate-live-switch-2026-11-12/spectra.png)

図はHann窓、振幅補正ありの片側FFT。縦点線は基本周波数の整数倍を示す。非倍音成分の集計にはFFTの周波数ビンを使わず、DCとNyquist未満の各倍音のsin/cosを最小二乗で当てはめ、その残差RMSを出力RMSで割った。主に折返し成分を表すが、テーブル補間等の非倍音誤差も含む指標である。

![非倍音成分の合計](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-rate-live-switch-2026-11-12/residual.png)

| Fs | ノート | x1 | x2 | x4 |
| --- | ---: | ---: | ---: | ---: |
| 44.1 kHz | 108 | −27.49 dB | −47.46 dB | −69.16 dB |
| 44.1 kHz | 114 | −20.83 dB | −33.30 dB | −60.57 dB |
| 44.1 kHz | 120 | −19.35 dB | −31.83 dB | −42.08 dB |
| 48 kHz | 108 | −30.48 dB | −51.21 dB | −70.74 dB |
| 48 kHz | 114 | −23.01 dB | −41.31 dB | −62.95 dB |
| 48 kHz | 120 | −17.09 dB | −29.99 dB | −45.53 dB |

この条件ではx4にも残留成分があるが、x1との差は明瞭。Master 0 dB・Limiter Offでのx2/x4のサンプルピークは最大約1.275となる。後段で±1にクリップされる場合には折返しが再発し得る。例として48 kHz・ノート120・x4を外部で±1へクリップしたシミュレーションでは、非倍音成分が−45.53 dBから−20.59 dBへ増えた。これは後段クリップを仮定した計算であり、報告されたDAWの実際の出力処理を特定したものではない。

[78条件の数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-rate-live-switch-2026-11-12/audio.csv)

## 性能・検証

Intel Core i9-14900K、Linux x86_64、CPU 0固定。Rust 1.99.1/LLVM 23.1.1、opt-level=3、codegen-units=16、panic=abort。標準22ケース、48 kHz、256フレーム、4秒分の音声。各実行は最低1周の演奏と実時間10 ms以上のburn-in、10ブロック、ブロック間5秒。各ブロックで全ケース×変更前後を無作為に並べた。対応のある両側t検定、全22比較のHolm補正（5%）、ケースごとの未補正95%信頼区間を使用した。

最初の修正版 `439254acfede88e563e6a252afd824e231dc933d` をseed=11213001で測定したところ、sine-mono +2.47%、auto-phase-mod +6.99%の有意な増加を検出した。倍率再設定メソッドへ`#[cold]`と`#[inline(never)]`を付け、まれに実行する処理を通常のパラメーター更新経路へ展開しない指定を加えた。

最終実装 `296b45468b354616b987ee1b37fa271c21419fed` をseed=11213002で、mainと新たに対応比較した。22ケース中、3ケースで減少を検出し、19ケースは差を検出しなかった。増加判定は0件。全22ケースの音声fingerprint・ピーク・RMSはmainと一致した。

差を検出しないことは同等性の証明ではない。平均の変化は−1.74〜+2.63%。auto-pan等は信頼区間が広く、10ブロックで小差を確定できない。差の分布・ラグ1相関も記録し、クールタイムだけで独立性を保証したとは扱わない。

![定常処理の所要時間差](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-rate-live-switch-2026-11-12/performance.png)

下表の時間はns/ステレオサンプル、全ケースN=10・自由度9。

| ケース | main平均±SD | 修正後平均±SD | 対応差平均±SD | 差の95% CI | t | Holm p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| sine-mono | 17.82 ± 0.39 | 18.02 ± 0.25 | 0.20 ± 0.26 | [0.01, 0.39] | 2.420 | 0.6182 |
| saw-bass | 40.42 ± 0.21 | 40.57 ± 0.25 | 0.15 ± 0.25 | [-0.03, 0.33] | 1.902 | 1 |
| triangle-pluck | 61.30 ± 0.30 | 61.54 ± 0.56 | 0.24 ± 0.71 | [-0.27, 0.75] | 1.076 | 1 |
| square-lead | 40.73 ± 2.30 | 40.25 ± 0.38 | -0.48 ± 2.19 | [-2.05, 1.08] | -0.697 | 1 |
| saw-chords | 193.38 ± 0.13 | 193.33 ± 0.56 | -0.05 ± 0.61 | [-0.49, 0.38] | -0.270 | 1 |
| slow-pad | 286.71 ± 3.93 | 284.63 ± 0.25 | -2.08 ± 3.92 | [-4.88, 0.72] | -1.678 | 1 |
| three-osc-keys | 192.08 ± 2.65 | 191.56 ± 0.79 | -0.53 ± 2.95 | [-2.64, 1.58] | -0.565 | 1 |
| phase-mod-bell | 87.01 ± 3.77 | 85.72 ± 0.22 | -1.28 ± 3.59 | [-3.85, 1.28] | -1.132 | 1 |
| soft-bass | 48.39 ± 0.17 | 48.44 ± 0.18 | 0.06 ± 0.25 | [-0.12, 0.23] | 0.705 | 1 |
| hard-lead | 42.43 ± 0.13 | 42.61 ± 0.30 | 0.18 ± 0.35 | [-0.06, 0.43] | 1.673 | 1 |
| idle-pad | 6.19 ± 0.11 | 6.28 ± 0.12 | 0.09 ± 0.15 | [-0.01, 0.19] | 1.942 | 1 |
| compressor-bass | 49.64 ± 0.30 | 49.74 ± 0.22 | 0.11 ± 0.45 | [-0.21, 0.43] | 0.756 | 1 |
| compressor-chords | 204.92 ± 0.39 | 206.01 ± 4.04 | 1.09 ± 4.03 | [-1.79, 3.98] | 0.855 | 1 |
| auto-compressor-threshold | 417.26 ± 1.42 | 419.27 ± 1.59 | 2.01 ± 2.17 | [0.46, 3.56] | 2.927 | 0.303 |
| auto-cutoff | 270.14 ± 1.99 | 269.17 ± 0.44 | -0.97 ± 1.98 | [-2.39, 0.45] | -1.552 | 1 |
| auto-resonance | 284.54 ± 2.12 | 283.99 ± 0.87 | -0.55 ± 2.74 | [-2.51, 1.42] | -0.631 | 1 |
| auto-drive | 349.72 ± 0.84 | 345.53 ± 0.54 | -4.19 ± 1.00 | [-4.91, -3.48] | -13.264 | 7.186e-06 |
| auto-mix | 350.90 ± 1.19 | 347.17 ± 1.17 | -3.73 ± 1.85 | [-5.05, -2.41] | -6.389 | 0.002538 |
| auto-pan | 296.39 ± 0.99 | 304.19 ± 5.94 | 7.79 ± 6.05 | [3.47, 12.12] | 4.075 | 0.05283 |
| auto-volume | 286.09 ± 0.81 | 281.11 ± 1.27 | -4.98 ± 1.49 | [-6.04, -3.91] | -10.577 | 4.701e-05 |
| auto-width | 293.41 ± 3.48 | 296.22 ± 0.58 | 2.81 ± 3.61 | [0.22, 5.39] | 2.457 | 0.6178 |
| auto-phase-mod | 202.93 ± 1.83 | 201.65 ± 1.65 | -1.28 ± 2.59 | [-3.13, 0.57] | -1.567 | 1 |

全統計量（中央値・最小・最大・未補正p・Shapiro p・ラグ1相関を含む）は[CSV](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-rate-live-switch-2026-11-12/performance.csv)、全実行順・時刻・測定値・ソース識別値は[最終比較JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-rate-live-switch-2026-11-12/performance.json)と[初回比較JSON](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effect-rate-live-switch-2026-11-12/performance-initial.json)に保存した。

ローカル検証はRust 160テスト、fmt、Clippy、SDK ABI試験100インスタンス（float32/64）、GUIのRate操作・保存復元・再表示。GUI試験でも遅延通知を受けて停止・再有効化する動作を取り除き、その場での反映を検証した。


最終Linux x86_64バンドルはVST3 Validatorで47テスト成功、失敗0。SDKは`3cdf9ca5d1f5b1b21e0a86832aa4abe55607bd96`を使用し、ABI試験・GUI試験はそのSDKヘッダによるC++検証プログラムから実行した。

Windows x86_64 MSVCの最終配布ZIPは`SampleVsti-windows-x86_64-pr95-296b45468b354616b987ee1b37fa271c21419fed.zip`（27,038,240 bytes）。169ファイルのCRC、`Contents/x86_64-win/SampleVsti.vst3`のPE x86_64、ライセンス通知、build-info.jsonのコミット・version・dirty=falseを検証した。SHA-256: `3993fd4476dbab590293ba020344f50bb6cca8ef86307996d270c3e8f0841608`。
