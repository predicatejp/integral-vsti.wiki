# Limiter: 4倍補間sidechainとtrue peak

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Limiter](Effects-Limiter-2026-11-05)

4倍補間した検出器はサンプル間ピークの見落としを大きく減らしたが、出力上限の厳密な保証とは異なる。定常区間と独立バーストの評価では、sample検出による最大超過3.837 dBが、4倍sidechainで0.155 dBまで減った。評価窓を開始直後まで広げた追加確認では、4倍方式にも最大0.389 dBの超過が残った。

## 構成と比較条件

共通のMax＋Boxリミッターに対し、検出器をsample absoluteまたは4倍補間へ切り替える。補間は[ITU-R BS.1770-5 Annex 2](https://www.itu.int/rec/R-REC-BS.1770-5-202311-I/en)の4相×12 tapの係数を使用し、補間値と対応する実サンプルの絶対値の最大を検出値とする。音声は6サンプル遅らせて検出と対応させ、その後に1/5 msの先読みを置く。48 kHzの総遅延はsample方式48/240、4倍方式54/246サンプル。

内部ceilingは−1 dBFSを基準に、追加headroom0/0.3/0.7 dBの3条件。releaseは100 ms、左右最大による共通gain。5信号×2方式×2先読み長×3headroom＝60条件を比較した。音声自体はホストレートでゲインを掛ける。

## 検出器の検証

[EBU Tech 3341のTest15〜19](https://tech.ebu.ch/docs/tech/tech3341.pdf#page=9)に記載された周波数・振幅・位相を使い、44.1/48/96 kHzの15条件で定常正弦波を比較した。各入力は0.25秒の無窓sin波で、検出器の冒頭64サンプルを除いた区間の最大値を測る。この定常値を同資料の＋0.2/−0.4 dBの許容幅と照合すると、15条件すべてが範囲内だった。規格のTest15にある10msのfade-in/outを含む波形とは区別し、本結果は定常波の検出誤差として扱う。

[[logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-validation.png|alt=既知の波形による検出器比較]]

48 kHzの結果。図表の差分と許容幅の基準は、EBU表の丸め値−6.0/+3.0 dBTPとする:

| Test | 既定true peak | 4倍検出値 |
|---|---:|---:|
| 15 | -6.000 dBTP | -6.021 dBTP |
| 16 | -6.000 dBTP | -5.976 dBTP |
| 17 | -6.000 dBTP | -6.316 dBTP |
| 18 | -6.000 dBTP | -6.028 dBTP |
| 19 | +3.000 dBTP | +3.029 dBTP |

独立した64倍のKaiser補間による既知の線形振幅0.5/1.41との差は最大1.8e-07。この線形振幅差は、上表の丸めたdB基準との比較とは分けて評価する。評価用FIRは `firwin(128×倍率+1, 1/倍率, Kaiser β=12)` で、定常周期波では切出し端を周期接続した。

[実際の波形・評価区間・各数値の基準](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-scope.json)と[保存済み数値からの図の再生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/refresh_truepeak_scope.py)を保存した。

## 出力のピーク

[[logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/limiter-truepeak.png|alt=出力の再構成ピーク]]

追加headroomなし、先読み1 msの結果を示す。値は−1 dBFSという名目上限からの超過dBで、負値は余裕を表す。

| 入力 | sample検出 | 4倍検出 |
|---|---:|---:|
| quarter-rate | +3.0103 dB | -0.0447 dB |
| high-tone | +0.0152 dB | -0.1585 dB |
| low-high | +0.2247 dB | +0.0413 dB |
| hf-burst | +3.8366 dB | +0.1549 dB |
| multitone | +0.7840 dB | +0.1490 dB |

quarter-rateはfs/4・位相45°の正弦波。このサンプル列のピークは連続波の振幅の1/√2となるため、sample上限を守っても3.0103 dBの見落としが起きる。hf-burstは高周波の短いバーストで、補間された波形のオーバーシュートも含む。low-highは80 Hz＋12 kHz、multitoneは左右位相の異なる8周波数の合成音である。

4倍検出でも、検出器自体の誤差と時変ゲインの乗算によって超過が残り得る。16倍と64倍の評価器で得た最大値の差は、この60条件で最大0.00325 dBだった。図の0.155 dB程度の残存超過は、評価倍率差だけでは説明できない。

## 開始直後を含めた追加評価

上の定常信号は後半0.5秒を、hf-burstは孤立バースト全体を評価した。追加評価は同じ保存波形を使い、開始直後から終端128サンプル手前までを観測する。終端の除外は観測窓の切出しを0につなぐ人工的な再構成ピークを避けるためである。開始時の0履歴は実際の立上りとして含める。入力信号や処理器を追加・変更した試験ではなく、評価区間を広げた別の観測条件として記録する。

[[logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/limiter-onset.png|alt=開始直後を含む比較]]

4倍sidechain・追加余裕0 dB・先読み1 ms:

| 信号 | 定常区間／独立バースト | 開始直後込み |
|---|---:|---:|
| quarter-rate | -0.0447 dB | +0.0063 dB |
| high-tone | -0.1585 dB | +0.3892 dB |
| low-high | +0.0413 dB | +0.0413 dB |
| hf-burst | +0.1549 dB | +0.1549 dB |
| multitone | +0.1490 dB | +0.1490 dB |

19 kHz音の開始時が最大超過となった。定常波で小さな誤差でも、過渡音まで同じ上限を満たすとは限らない。

## 追加headroom

[[logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/limiter-headroom.png|alt=定常区間でのheadroom]]

[[logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/limiter-headroom-onset.png|alt=開始直後を含むheadroom]]

| 追加余裕 | 定常区間／独立バーストの最大 | 開始直後込みの最大 |
|---|---:|---:|
| 0.0 dB | +0.1549 dB | +0.3892 dB |
| 0.3 dB | -0.1451 dB | +0.0892 dB |
| 0.7 dB | -0.5451 dB | -0.3108 dB |

0.7 dBの追加余裕で今回の信号群は開始直後も上限を下回った。任意信号への保証値として外挿せず、音量低下と引き換えの実測結果として扱う。方式を選ぶ際は、要求する上限精度、追加遅延、検出器のCPU費用を一緒に評価する。

## 再現資料

[全75条件の数値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/metrics.json)、[事前計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak/PLAN.md.txt)、[入力生成・評価・図作成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/analyze_truepeak.py)、[4倍検出器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak/true_peak.rs)、[sidechain結線](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak/processor.rs)、[共通limiter](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak/dynamics.rs)、[CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak/main.rs)。全波形は[quarter-rate](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/limiter-quarter-rate.npz)、[high-tone](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/limiter-high-tone.npz)、[low-high](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/limiter-low-high.npz)、[hf-burst](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/limiter-hf-burst.npz)、[multitone](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/limiter-multitone.npz)へ保存した。NPZは全headroom条件の波形・ゲインを含む。集約値はJSON、全条件の再生成は評価スクリプトから行える。

追加評価図は[生成コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/summarize_truepeak.py)で再現できる。[共通core117条件と純遅延9条件の検証値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/validation.json)、[検証コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/validate_truepeak.py)も保存した。

検出器検証の各サンプル:

- 44100 Hz: [Test15](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-15-44100.npz), [Test16](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-16-44100.npz), [Test17](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-17-44100.npz), [Test18](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-18-44100.npz), [Test19](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-19-44100.npz)。
- 48000 Hz: [Test15](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-15-48000.npz), [Test16](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-16-48000.npz), [Test17](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-17-48000.npz), [Test18](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-18-48000.npz), [Test19](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-19-48000.npz)。
- 96000 Hz: [Test15](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-15-96000.npz), [Test16](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-16-96000.npz), [Test17](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-17-96000.npz), [Test18](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-18-96000.npz), [Test19](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/meter-19-96000.npz)。

[処理器と補間器の単体テスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-tests.log)、[再現手順](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/README.md.txt)。

## CPU費用（DX02の設定差を含む記録）

DX02のfactory条件を監査すると、sample側のInput Gainは+6dB、4倍sidechain側は0dBだった。以下はその条件での元記録として保持する。音響renderは両側に同じパラメーターを明示適用している。CPU追加費用は[入力Gainを統一したDX07](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-TruePeak-Matched-2026-11-05)で再評価する。

同じDX02 binaryにsample検出のBox referenceと4倍sidechainを実装し、3信号×2先読み長を比較した。10ブロック、各ブロック内15条件の順序を無作為化、5秒cooldown、48kHz/256frames/4秒分、CPU0固定。seedは2026110502。6比較を1族としてHolm補正した。全出力を書き込む共通bypassは約0.45〜0.46ns/frameで、表から差し引いていない。

[[logs/assets/effects-2026-11-05/dynamics/results/truepeak-audio/cpu.png|alt=CPU費用]]

| 信号 / lookahead | sample | 4倍sidechain | 比率 | 対応差95%CI | Holm p |
|---|---:|---:|---:|---|---:|
| bass / 1ms | 9.205 | 24.040 | 2.612 | [14.394, 15.277] | 1.79e-13 |
| pad / 1ms | 9.593 | 23.764 | 2.477 | [14.067, 14.275] | 1.01e-18 |
| drums / 1ms | 9.333 | 24.149 | 2.588 | [14.319, 15.314] | 3.54e-13 |
| bass / 5ms | 9.210 | 23.968 | 2.602 | [14.516, 14.999] | 1.11e-15 |
| pad / 5ms | 9.730 | 23.720 | 2.438 | [13.507, 14.474] | 3.54e-13 |
| drums / 5ms | 9.255 | 23.834 | 2.575 | [14.508, 14.649] | 2.89e-20 |

単位はns/stereo frame。4倍sidechainは約23.7〜24.1ns/frame、sample検出は約9.2〜9.7ns/frameだった。これは検出方式とInput Gainが共に異なる条件の費用である。追加費用の同条件比較には[DX07](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-TruePeak-Matched-2026-11-05)を使う。24ns/frameは48kHzの1インスタンスで、計測対象DSPだけなら1論理CPUの約0.115%に相当する計算量である。実ホスト全体のCPU表示とは分けて扱う。

DX02は共有coreの検出値入力を分離し、未使用heapを省いた試作である。117条件で初回coreとbit一致を確認した。初回DX01とはbinaryの構成も異なり、DX02内部にもInput Gainの差がある。追加費用の同条件比較にはDX07を使う。

4相×12個の係数は論理的に384bytesの共有定数。状態・delay・queueの実容量は各試行JSONのstate_bytesへ記録し、共有入出力配列とコードのサイズを加算していない。

[全試行・環境・検定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX02-performance.json)、[固定plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/performance-truepeak-plan.json)、[図表生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/summarize_truepeak_performance.py)。
