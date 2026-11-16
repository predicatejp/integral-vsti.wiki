# Limiter: 入力Gainを統一したTrue-peak検出の費用

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Effects) · [技術資料](Technical-Guide)

[調査索引](Effects-2026-11-05) / [Limiter](Effects-Limiter-2026-11-05)

Sample検出と4倍補間検出のCPU費用を、両側Input Gain+6dBへ揃えて比較する。DX02のfactory監査で見つかった設定差を分離するための対照である。

## 揃えた条件

通常Limiterの既定Input Gainは+6dBで、旧TruePeakLimiterの外側Gainは0dBだった。True-peak経路は内側Limiterへ、既に検出と整列を行った音声を渡すため、内側のInput Gainを使わない。この違いはfactoryをそのまま使うCPU試験に現れた。音響renderでは両方へ同じパラメーターを明示設定している。

新factoryは共通LimiterParametersを明示適用し、True-peak経路の外側Gainを+6dBとする。比較は48kHz、256frame、ceiling−1dB、release100ms、左右maxによる共通gain、先読み1/5ms。3入力Bass/Pad/Drumsとbypass3を含む15条件、6比較を固定した。

検出器・gainの式・FIR係数は同じであり、旧factoryへ同じパラメーターを明示適用した場合と27条件で音声・gainのbit列が一致した。44.1/48/96kHz、先読み0/1/5ms、noise/tone/silenceを用い、途中のceiling/Gain/release変更を含む。既定値が明示した+6dB設定と同じ音声・gainを出すことも確認した。

CPU出力JSONには、実効ceilingの線形振幅、入力Gain倍率、release係数を含める。+6dBの実効倍率は1.9952623149688795である。

## 音響性能との関係

4倍検出のサンプル間peak、立ち上がり、有限FIRとheadroomの関係は[音響比較](https://github.com/predicatejp/integral-vsti/wiki/Effects-Limiter-TruePeak-2026-11-05)を参照する。CPU費用を追加の検出精度・6sampleの整列遅延と併せて判断する。

## 再現資料

[事前計画](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak-matched/PLAN.md.txt)、[固定performance plan](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/performance-truepeak-matched-plan.json)、[固定時metadata](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-matched/premeasurement.json)、[27条件の一致と実効値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-matched/validation.json)、[照合コード](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/validate_truepeak_matched.py)、[単体テスト](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/truepeak-matched-tests.log)。

[CLI](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak-matched/main.rs)、[共通Limiter](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak-matched/dynamics.rs)、[4倍検出器](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak-matched/true_peak.rs)、[結線と既定値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak-matched/processor.rs)。旧測定の[DX02生値](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX02-performance.json)と[旧結線](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/truepeak/processor.rs)も保持する。

## CPU結果（初回10ms以上のburn-in）

同じ実行ファイル・条件による[3秒burn-inの独立確認](https://github.com/predicatejp/integral-vsti/wiki/Effects-Dynamics-Confirmation-2026-11-05)を別記録として保存する。以下は初回探索の値である。

15条件を各ブロック内で無作為化した10ブロック、5秒cooldown、seed2026110507。準備2秒、測定4秒分、burn-inは実時間10ms以上かつ全区間1周以上。全6ペアをHolm補正した。

[[logs/assets/effects-2026-11-05/dynamics/results/truepeak-matched/cpu.png|alt=Gainを統一したCPU費用]]

| 条件 | sample ns/frame | 4倍検出 ns/frame | 比率 | 差95%CI | Holm p |
|---|---:|---:|---:|---|---:|
| bass / 1ms | 9.210 | 24.311 | 2.640 | [+14.555, +15.647] | 6.87e-13 |
| bass / 5ms | 9.222 | 23.692 | 2.569 | [+14.294, +14.646] | 1.17e-16 |
| pad / 1ms | 9.459 | 24.193 | 2.558 | [+14.174, +15.295] | 6.87e-13 |
| pad / 5ms | 9.578 | 23.744 | 2.479 | [+13.961, +14.373] | 4.76e-16 |
| drums / 1ms | 9.269 | 24.235 | 2.615 | [+14.571, +15.360] | 6.03e-14 |
| drums / 5ms | 9.356 | 24.082 | 2.574 | [+14.365, +15.088] | 4.25e-14 |

Sample検出は9.21〜9.58ns/frame、4倍検出は23.69〜24.31ns/frameで、比率2.48〜2.64だった。全6条件で処理時間の増加を検出した。これは同じInput Gain・ceiling・releaseの下で、検出精度と6sampleの整列遅延を増やす費用である。共有bypassは約0.44〜0.47ns/frameで、差し引いていない。

[全試行・環境・検定・実効設定](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/results/DX07-performance.json)、[図表生成](https://raw.githubusercontent.com/wiki/predicatejp/integral-vsti/logs/assets/effects-2026-11-05/dynamics/summarize_truepeak_matched.py)。DX02の設定差を含む比較を保持し、検出方式のCPU費用を判断する際は本表を使う。
