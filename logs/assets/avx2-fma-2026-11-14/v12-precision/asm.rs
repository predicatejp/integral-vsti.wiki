#![allow(dead_code)]
#[path="effects-envelope-series-explicit/src/envelope.rs"]mod envelope;
#[unsafe(no_mangle)]pub fn step(e:&mut envelope::Envelope)->f64 { let out=e.generate_sample(); e.update_sample(); out }

#[unsafe(no_mangle)]pub fn series(e:&mut envelope::Envelope,out:&mut[f64])->usize {e.generate_samples(out)}
