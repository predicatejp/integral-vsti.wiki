use std::io::{BufWriter, Write};
fn update(effect: &mut effects::Effects, values: &[f64; parameters::COUNT], previous: &[f64; parameters::COUNT]) {
    #[cfg(old)] effect.set_parameters(values, previous);
    #[cfg(not(old))] effect.set_parameters(values, &parameters::ParameterChanges::new(values, previous));
}
fn emit(effect: &mut effects::Effects, len: usize, clock: &mut usize, out: &mut impl Write, serial: bool) {
    let mut buffer = [[0.; 2]; 256];
    for sample in &mut buffer[..len] {
        let t = *clock as f64;
        *sample = [(t * 0.103).sin() * 0.125, (t * 0.173).cos() * 0.125];
        *clock += 1;
    }
    if serial {
        for sample in &mut buffer[..len] { *sample = effect.process_sample(*sample); }
    } else { effect.process_samples(&mut buffer[..len]); }
    for sample in &buffer[..len] {
        for value in sample { assert!(value.is_finite()); out.write_all(&value.to_le_bytes()).unwrap(); }
    }
}
fn main() {
    let _mode = float_mode::FloatMode::flush_subnormals();
    let mut out = BufWriter::new(std::io::stdout().lock());
    let mut clock = 0;
    let lengths = [0, 1, 2, 3, 17, 64, 65, 256];
    for rate in [44100., 48000., 96000.] {
        let mut effect = effects::Effects::new();
        let mut values = parameters::defaults();
        let previous = values;
        for (slot, ids) in parameters::EFFECT_SLOTS.iter().enumerate() {
            for (field, &id) in ids.iter().enumerate() { values[id] = ((field + slot) % 5) as f64 / 4.; }
        }
        update(&mut effect, &values, &previous);
        assert!(effect.prepare(rate, &values));
        let mut step = 0;
        for kind in 0..7 {
            let previous = values;
            for (slot, ids) in parameters::EFFECT_SLOTS.iter().enumerate() {
                values[ids[0]] = parameters::to_normalized(ids[0], ((kind + slot) % 7) as f64);
            }
            update(&mut effect, &values, &previous);
            for (slot, ids) in parameters::EFFECT_SLOTS.iter().enumerate() {
                for &id in &ids[1..] {
                    for x in [0., 0.25, 0.5, 0.75, 1., -0.] {
                        let previous = values; values[id] = x;
                        update(&mut effect, &values, &previous);
                        if step % 97 == 0 { effect.set_tempo([240., 1., f64::NAN, 137.][step / 97 % 4]); }
                        if step % 257 == 0 { effect.reset(); }
                        if step % 173 == 0 { assert!(!effect.prepare(f64::NAN, &values)); }
                        emit(&mut effect, lengths[step % 8], &mut clock, &mut out, (step + slot) % 2 == 0);
                        step += 1;
                    }
                }
            }
            let previous = values;
            parameters::swap_effects(&mut values, kind % 2);
            update(&mut effect, &values, &previous);
            for _ in 0..16 { emit(&mut effect, 256, &mut clock, &mut out, false); }
        }
        let ids = parameters::EFFECT_SLOTS.into_iter().flatten().collect::<Vec<_>>();
        let mut random = 0x7353_2312_a4ef_16df_u64;
        for n in 0..600 {
            let previous = values;
            for _ in 0..1 + n % 13 {
                random = random.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);
                let id = ids[((random >> 32) as usize) % ids.len()];
                values[id] = ((random & 1023) as f64) / 1023.;
            }
            update(&mut effect, &values, &previous);
            if n % 113 == 0 { assert!(effect.prepare(rate, &values)); }
            if n % 131 == 0 { assert!(!effect.prepare(1e9, &values)); }
            emit(&mut effect, lengths[n % 8], &mut clock, &mut out, n % 2 == 0);
        }
        effect.reset();
        for _ in 0..16 { emit(&mut effect, 256, &mut clock, &mut out, false); }
    }
    out.flush().unwrap();
    eprintln!("frames={clock}");
}
