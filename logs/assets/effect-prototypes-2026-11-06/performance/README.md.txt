# Effect prototype performance experiment (2026-11-06)

51 conditions, 10 randomized blocks; CPU 2; 48 kHz, 256-frame blocks.
Each invocation has at least 3 seconds of wall-clock burn-in, a 2-second audio
prelude, and a measured 4-second stereo segment. Cooldown between blocks is
5 seconds. The order and seed are fixed in plan.json before measurement.

Full-synth cases use the standard suite's four-note chord progression (eight
voice slots including releases, three-voice unison, Detune 9 cents, LP2 filter,
Master 0 dB). The DSP modules are compiled directly from each final PR commit.
The component cases consume the identical six-second main output, with two
seconds as prelude. Unit measurement includes input reads and output writes.

For every effect: full Off and fixed On. Reverb, Chorus, Flanger, Phaser, EQ,
Compressor and Limiter also have a fixed-value single-sample control and an
automated case. This separates the batch/single-sample entry-point cost from
parameter-change cost. Delay has Free/Sync at 250 ms and both with a matching
80–160 BPM four-second triangle, updating once per block. Free receives the
precomputed normalized time; Sync receives the BPM.

Limiter Off preserves 240 frames of pure delay and continues detection, so
its bypass case is a functional latency path. The waveform audit aligns this
delay before comparing against main. All other bypass waveforms are compared
without a shift. Repeated output fingerprints must match for every condition.

## Statistical report

All measurements finish before analysis. Each block contributes one observation
per condition; conditions are paired by block number. statistics.csv gives N,
mean, sample SD, median, minimum, and maximum. comparisons.csv gives the same
statistics for paired differences, paired two-sided t, degrees of freedom, p,
pointwise 95% CI, and Holm-adjusted p across all 43 predeclared comparisons.
Shapiro–Wilk p and lag-1 correlation are diagnostics for the differences.
After completion, 23 of the 43 paired-difference Shapiro diagnostics were below
0.05. As a clearly secondary, post-hoc sensitivity analysis, the report adds an
exact paired-label permutation test (all 1,024 label swaps) and Holm p over the
same 43 comparisons. This uses the exchangeability from the randomized design;
it is not a substitute for independence or an additional predeclared endpoint.
At N=10 the exact two-sided minimum is 2/1024: with 43 comparisons Holm cannot
reach 0.05 even at that minimum. The secondary p-values are diagnostic, not an
alternative significance gate. The requested paired t-test remains primary.
No trial is discarded or selected by result. Randomization and cooldown reduce
bias; they do not establish independence or normality. A non-significant result
is not an equivalence claim. This measures added effect costs, not acceptance
against an optimization target.

## Reproduction

The archive contains the main source snapshot, one main-to-final patch per PR,
the generators and runner, the pinned revision manifest, and this experiment's
raw measurements and analysis. The snapshot and patches form each independent
source tree; they are not stacked on one another.

1. Use Rust 1.99.1 and Python 3.11 or later on Linux x86_64.
2. Install `requirements.txt` in a Python virtual environment.
3. Run `python3 reproduce.py ./work` in a new destination.
4. Run the two build commands printed by that script. They use the same
   baseline x86_64 Rust release flags as environment.json.
5. Adjust CPU in `work/performance/run.py` if CPU 2 is unavailable, then run
   the printed measurement command. All build tasks must finish first.
6. Run `python3 work/performance/analyze.py` after complete.json is written.

The harness writes input.f64 during preflight, so no pre-generated audio file
is required. Executables, raw audio and intermediate build directories are
regenerated. `source-manifest.json` records the original PR revisions; the
reproduction script creates local snapshot commits to keep source checks clean.

Code license: AGPL-3.0-only, Copyright (C) 2026 Yusuke Oda. Third-party ABI notices
are included in the source snapshot. Python package licenses are their own.
