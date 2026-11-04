fn main() {
    use std::io::Write;
    let args: Vec<_> = std::env::args().collect();
    let destination = std::path::Path::new(&args[1]);
    let rate: usize = args[2].parse().unwrap();
    let seconds: usize = args[3].parse().unwrap();
    for (name, pitch, filter, resonance, gain) in [
        ("coherent-low", 0, 0., 1., 0.),
        ("coherent-mid", 60, 0., 1., 0.),
        ("coherent-high", 96, 0., 1., 0.),
        ("coherent-drive", 0, 0., 1., 12.),
        ("coherent-resonance", 60, 1., 10., 0.),
        ("coherent-overload", 60, 1., 10., 48.),
    ] {
        let mut synth = synth::Synthesizer::new();
        synth.set_sample_rate(rate as f64);
        let mut plain = BASE;
        plain[0] = 0.; // Sine
        plain[1] = 0.; plain[2] = 0.; plain[3] = 0.; plain[4] = 1.;
        plain[6] = 1.; plain[7] = 0.; plain[8] = 32.;
        plain[9] = filter; plain[10] = 0.; plain[11] = resonance;
        plain[12] = 1.; // Phase Zero
        plain[13] = 12.; // Master +12 dB
        plain[19] = 0.; plain[20] = 0.; plain[21] = 0.;
        plain[22] = 0.; plain[25] = -60.; plain[28] = -60.;
        plain[29] = 0.; plain[30] = 0.;
        plain[31] = 1.; plain[32] = gain; plain[33] = 100.;
        synth.set_parameters(std::array::from_fn(|i| parameters::to_normalized(i, plain[i])));
        for id in 0..32 { assert!(synth.note_on(Note {id, channel: 0, pitch}, 0., 1.)); }
        let mut file = std::io::BufWriter::new(std::fs::File::create(destination.join(format!("{}-{}.f64", name, rate))).unwrap());
        let _float_mode = float_mode::FloatMode::flush_subnormals();
        for _ in 0..rate * seconds {
            for value in synth.generate_sample() { file.write_all(&value.to_le_bytes()).unwrap(); }
        }
    }
}
