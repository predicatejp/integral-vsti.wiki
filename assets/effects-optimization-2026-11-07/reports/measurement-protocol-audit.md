# 性能探索の測定条件監査

条件は各ケース10ブロック以上、クールタイム3秒以上、burn-in 10ms以上と最低1周。生値から実block数・完了したburn回数を確認した。経過burn時間やblock間隔が保存された系列では、その実値も確認する。

適合は音声の正しさや採用を保証しない。比較方式や正式な全条件判定は別途確認する。条件を満たさない初期診断も原データを保持し、採否の統計根拠と区別する。

|生値|区分|各条件の実block数|cooldown (s)|burn-in (ms)|最低burn周回|
|---|---|---:|---:|---:|---:|
|experiments/compressor-table-safe/result/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/core-inline/result/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/delay/result/raw.jsonl|eligible-protocol|10–10|5|100|23|
|experiments/delay-stage2/result/raw.jsonl|eligible-protocol|10–10|5|100|42|
|experiments/delay-stage3/result/raw.jsonl|eligible-protocol|10–10|5|100|80|
|experiments/dynamics/common-screen/raw.jsonl|eligible-protocol|10–10|5|150|388|
|experiments/dynamics/focused/results/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/dynamics/peak-flush-focused/results/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/dynamics/peak-focused/results/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/dynamics/performance-screen01.json|diagnostic-only|3–3|None|None|None|
|experiments/dynamics/performance-screen02.json|diagnostic-only|5–5|None|None|None|
|experiments/dynamics/performance-screen03.json|diagnostic-only|5–5|None|None|None|
|experiments/dynamics/performance-screen04.json|diagnostic-only|5–5|2|150|None|
|experiments/dynamics/performance-screen05.json|diagnostic-only|5–5|2|150|None|
|experiments/dynamics/performance-screen06.json|diagnostic-only|5–5|2|150|None|
|experiments/dynamics/performance-screen07.json|diagnostic-only|5–5|2|150|None|
|experiments/inline-plain/result/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/integration-final/result/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/layout/result/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/layout-front/result/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/lfo/boundary-bench.json|eligible-protocol|10–10|3|50.0|14|
|experiments/lfo/combined-bench.json|eligible-protocol|10–10|3|50.0|12|
|experiments/lfo/extra-bench-chorus.json|eligible-protocol|10–10|3|50.0|8|
|experiments/lfo/extra-bench-flanger.json|eligible-protocol|10–10|3|50.0|14|
|experiments/lfo/extra-bench-phaser.json|eligible-protocol|10–10|3|50.0|12|
|experiments/lfo/flanger-store/bench.json|eligible-protocol|10–10|3|50.0|14|
|experiments/lfo/initial-bench-chorus.json|eligible-protocol|10–10|3|50.0|17|
|experiments/lfo/initial-bench-flanger.json|eligible-protocol|10–10|3|50.0|14|
|experiments/lfo/initial-bench-phaser.json|eligible-protocol|10–10|3|50.0|14|
|experiments/lfo/inline-bench.json|eligible-protocol|10–10|3|50.0|14|
|experiments/lfo/math-bench.json|eligible-protocol|10–10|3|50.0|14|
|experiments/lfo/phaser-final-bench.json|eligible-protocol|10–10|3|50.0|11|
|experiments/lfo/scaled-bench.json|eligible-protocol|10–10|3|50.0|13|
|experiments/lfo/series-bench.json|eligible-protocol|10–10|3|50.0|14|
|experiments/lfo/simple-bench.json|eligible-protocol|10–10|3|50.0|15|
|experiments/lfo/stage2/stage2-bench.json|eligible-protocol|10–10|3|50.0|12|
|experiments/reverb-eq/screen-eq-gain-exp2-eq-gain-pade.json|eligible-protocol|10–10|5|200|36|
|experiments/reverb-eq/screen-eq-gain-exp2-root-eq-gain-pade-root.json|eligible-protocol|10–10|5|200|22|
|experiments/reverb-eq/screen-eq-v2-eq-canonical.json|eligible-protocol|10–10|5|200|36|
|experiments/reverb-eq/screen-repeat-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json|eligible-protocol|10–10|5|200|17|
|experiments/reverb-eq/screen-reverb-exp-reverb-pade-eq-cache-eq-cache-peak-eq-cache-peak-soa.json|diagnostic-only|10–10|None|None|16|
|experiments/reverb-eq/screen-reverb-pade-cache-damping-reverb-ring-f64-damping-reverb-ring-f32-damping.json|eligible-protocol|10–10|5|200|16|
|experiments/reverb-eq/screen-reverb-pade-cache-reverb-pade-f32-reverb-pade-split-f32-eq-pade-scale-param-reverb-param-eq.json|eligible-protocol|10–10|5|200|8|
|experiments/reverb-eq/screen-reverb-pade-projection-reverb-pade-balanced-reverb-pade-projection-f32.json|eligible-protocol|10–10|5|200|16|
|experiments/reverb-eq/screen-reverb-pade8-reverb-pade4-reverb-pade-split-reverb-pade-paired-eq-cache-peak-soa-pade-eq-cache-peak-pade.json|eligible-protocol|10–10|5|200|10|
|experiments/reverb-eq/screen-reverb-ring-f64-reverb-ring-f32.json|eligible-protocol|10–10|5|200|17|
|experiments/reverb-eq/screen-reverb-ring-pade8-reverb-ring-pade4.json|eligible-protocol|10–10|5|200|17|
|experiments/reverb-eq/stage2/high-rate-observations.json|eligible-protocol|10–10|5|100|6|
|experiments/reverb-eq/stage2/performance-observations.json|eligible-protocol|10–10|5|100|26|
|experiments/reverb-eq/stage3/performance-observations.json|eligible-protocol|10–10|5|100|26|
|experiments/reverb-eq/stage4/performance-observations.json|eligible-protocol|10–10|5|100|30|
|experiments/reverb-eq/stage5/performance-observations.json|eligible-protocol|10–10|5|100|32|
|experiments/shared/guarded-study/result/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/shared/result/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/shared/result-v3/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/shared/result-v4/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/shared/stage2/results/raw.jsonl|eligible-protocol|10–10|5|100|1|
|experiments/time-conversion/result/raw.jsonl|eligible-protocol|10–10|5|100|2|
|round2/formal/raw.jsonl|eligible-protocol|20–20|5|100|1|
|round1/formal/raw.jsonl|eligible-protocol|20–20|5|100|1|
|round4/formal/raw.jsonl|eligible-protocol|16–16|5|100|1|

Dynamics screen01〜03は独立metadataが残っていない。現在のrunnerの既定値を当時の設定とみなさず、保存した生値から確認できるblock数を表示する。

再現: `python3 harness/audit_measurement_protocol.py`。実行中の測定は`incomplete`となるため、最終データ確定後に再実行する。
