#![allow(dead_code)]
#[path="effects-envelope-four/src/envelope.rs"]mod envelope;
#[unsafe(no_mangle)]pub fn step(e:&mut envelope::Envelope)->f64 { let out=e.generate_sample(); e.update_sample(); out }
