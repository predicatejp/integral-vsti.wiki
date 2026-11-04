fn main() {
    use std::io::Write;
    let args: Vec<_> = std::env::args().collect();
    let directory = std::path::Path::new(&args[1]);
    let rate: usize = args[2].parse().unwrap();
    let seconds: usize = args[3].parse().unwrap();
    for (pitch, mix, quiet) in [16, 36, 69, 96, 127].into_iter()
        .flat_map(|pitch| [1.0,50.0].into_iter().flat_map(move |mix| [false,true].into_iter().map(move |quiet|(pitch,mix,quiet))))
        .chain([(69,0.0,true)]) {
        let mut synth = synth::Synthesizer::new();
        synth.set_sample_rate(rate as f64);
        let mut p = BASE;
        p[0] = 0.; p[23] = 0.; p[26] = 0.;
        p[8] = 32.; p[6] = 1.; p[7] = 0.; p[12] = 1.;
        p[1] = 10000.; p[2] = 0.; p[3] = 0.; p[4] = 1.; p[5] = 0.;
        p[14] = 0.; p[15] = 0.; p[16] = 0.; p[17] = 1.; p[18] = 0.; p[19] = 0.;
        p[9] = 2.; p[10] = 0.; p[11] = 10.;
        p[13] = 12.; p[22] = 12.; p[25] = 12.; p[28] = 12.;
        p[24] = 0.; p[27] = 0.; p[29] = 0.; p[30] = 0.; p[31] = 2.; p[32] = 0.; p[33] = mix;
        synth.set_parameters(std::array::from_fn(|i| parameters::to_normalized(i, p[i])));
        let tuning = if pitch == 127 { 800. } else { 0. };
        for id in 0..32 { assert!(synth.note_on(Note { id, channel: 0, pitch }, tuning, if quiet && id==31 {0.00001} else {1.0})); }
        let mut file = std::io::BufWriter::new(std::fs::File::create(
            directory.join(format!("high-output-note{pitch}-mix{mix}-quiet{quiet}-{rate}.f64"))).unwrap());
        let _float_mode = float_mode::FloatMode::flush_subnormals();
        for _ in 0..rate*seconds {
            for value in synth.generate_sample() { file.write_all(&value.to_le_bytes()).unwrap(); }
        }
    }
}
