# Final delivery audio precision reproduction

Compare baseline 27ecc45e105abaab7497e26146ca5a6d0c68dce4 with final delivery 4aa7f97eb39324644ef9dd13d0eba16ff00f8f51. Check out the baseline in independent before/after directories, and apply final-src-against-main27.patch to after. The patch contains the entire src delta including generated static data. Rust/compiler flags, source/harness/binary SHA256, and execution timestamps are recorded in the result metadata.

Use Python with NumPy/Matplotlib and Rust 1.99.1. Run the saved driver explicitly:

```sh
taskset -c 4 python3 run_audio_validation.py --before /path/to/before --after /path/to/after --output /path/to/results --execute
```

The source-diff recreation keeps the after git HEAD at baseline; compare source_sha256 against the reference metadata to identify the reproduced implementation. The original execution used HEAD 4aa7f97.

The four fixed groups are standard23 x rates44100/48000/96000 (6sec, block256), rapid changes4 x3rates (6sec, block256), variable-span3 x3rates (6sec, block256; main explicitly exercises1/2/7/31/32/33/127sample spans), coherent high gain5 x3rates (12sec, block127). This is 105 conditions and 90,288,000 channel samples. The driver preserves the original helper's initial seed instrumentation for rapid changes and variable spans only; ordinary/coherent inputs are the identical original fixtures. No time alignment, gain fitting or peak normalization is used. Float32 error is compared after converting final DSP samples to float32.

The source of each input main and the aggregate plotter are included. audio_compare.py writes full JSON and individual group plots, then removes temporary waveform/binary/source copies. run_audio_validation.py aggregates all four groups and invokes plot_audio_precision.py. Execution requires --execute; without it, only the fixed command plan is written. Case names, counts, sample count, and harness digests are validated against the original fixed experiment.
