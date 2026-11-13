#[test]
fn review_parameter_mask_matches_scalar_special_values() {
    let special = [0.0, -0.0, f64::NAN, f64::INFINITY, f64::NEG_INFINITY,
        f64::MIN_POSITIVE, f64::from_bits(1), 0.5, 1.0];
    let mut seed = 0x8382_17a4_5c6d_20e1_u64;
    for pass in 0..4096 {
        let mut a = [0.0; parameters::COUNT];
        let mut b = a;
        for i in 0..parameters::COUNT {
            seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1);
            a[i] = special[(seed >> 32) as usize % special.len()];
            b[i] = if seed & 3 == 0 { special[(seed >> 40) as usize % special.len()] } else { a[i] };
        }
        let mask = parameters::ParameterChanges::new(&a, &b);
        let scalar: [bool; parameters::COUNT] = std::array::from_fn(|i| a[i] != b[i]);
        for (i, &changed) in scalar.iter().enumerate() {
            assert_eq!(mask.contains(i), changed, "pass={pass}, index={i}");
        }
        for first in 0..parameters::COUNT {
            let end = first + 1 + pass % (parameters::COUNT - first);
            assert_eq!(mask.any(first, end), scalar[first..end].iter().any(|x| *x));
        }
        assert_eq!(mask.words().iter().map(|w| w.count_ones()).sum::<u32>(), scalar.iter().filter(|&&x| x).count() as u32);
    }
}

#[test]
fn review_shared_cutoff_invalid_rate_and_input_transitions() {
    use envelope::EnvelopeParameters;
    use filter::FilterType;
    use oscillator::{Waveform, PhaseMode};
    use voice::{Voice, Note, CutoffRatioCache};
    let _mode = float_mode::FloatMode::flush_subnormals();
    let envelope = EnvelopeParameters {attack_ms: 0.0, hold_ms: 0.0, decay_ms: 10.0, sustain: 0.7, release_ms: 1.0};
    let mut voices: [Voice; 4] = std::array::from_fn(|i| {
        let mut v = Voice::new();
        v.set_parameters(Waveform::Sawtooth, envelope, 7, 25.0, PhaseMode::Zero);
        v.set_filter(FilterType::LowPass2, 1200.0, 3.0);
        v.set_cutoff_envelope(envelope, 4800.0);
        v.set_oscillator(1, Waveform::Square, 1.25, 0.2);
        v.set_oscillator(2, Waveform::Triangle, 0.5, 0.2);
        assert!(v.note_on(Note{id:i as i32,channel:0,pitch:48+i as i16*7},0.0,0.8));
        v
    });
    let mut reference = voices.clone();
    let mut frames = 0;
    for pass in 0..48 {
        for length in [0, 1, 2, 7, 31, 32] {
            let rate = [44100., f64::NAN, 48000., f64::INFINITY, 0., 96000., -1., 44100.][pass % 8];
            let mut cache = [CutoffRatioCache::new(); 32];
            for i in 0..4 {
                for v in [&mut voices[i], &mut reference[i]] {
                    v.set_phase_modulation([[0.,0.],[0.5,0.25],[0.,1.],[1.,0.]][pass % 4]);
                    v.set_filter([FilterType::None,FilterType::LowPass2,FilterType::HighPass1,FilterType::BandPass2][pass % 4], 1200., 3.);
                    v.set_cutoff_amount([-4800., 0., 2400., 4800.][(pass+i)%4]);
                    v.set_portamento(if pass % 2 == 0 { 0.0 } else { 2.0 });
                    if length == 7 && pass % 7 == 0 { v.stop(); }
                    if length == 1 && pass % 3 == 0 {
                        assert!(v.note_on(Note{id:i as i32,channel:0,pitch:48+i as i16*7+(pass%12) as i16},0.,0.8));
                    }
                    if length == 31 && pass % 5 == 0 { v.note_off(Note{id:i as i32,channel:0,pitch:0}); }
                }
                let mut a = [[0.0;2];32]; let mut b = a;
                voices[i].generate_cached_samples(rate,&[[1.;2];7],&[1.;2],&mut a[..length],&mut cache);
                reference[i].generate_samples(rate,&[[1.;2];7],&[1.;2],&mut b[..length]);
                assert_eq!(a.map(|v|v.map(f64::to_bits)), b.map(|v|v.map(f64::to_bits)),"pass={pass}, length={length}, voice={i}, rate={rate}");
                frames += length;
            }
        }
    }
    println!("shared-cache compared frames={frames}");
}
