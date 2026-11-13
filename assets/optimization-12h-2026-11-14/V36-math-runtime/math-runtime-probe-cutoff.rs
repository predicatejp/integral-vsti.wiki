use std::{hint::black_box, time::{Duration, Instant}};

#[inline(never)]
fn generate_samples<const OP: u8>(input: &[f64; 256], iterations: usize) -> f64 {
    let mut last = 0.0;
    for _ in 0..iterations {
        for x in input {
            let x = black_box(*x);
            last = black_box(match OP {
                0 => x,
                1 => x.exp2(),
                2 => x.tan(),
                3 => 1.0 / x,
                _ => (x * std::f64::consts::LN_2).exp(),
            });
        }
    }
    last
}

fn run<const OP: u8>(lo: f64, hi: f64) {
    let input = std::array::from_fn(|i| lo + (hi - lo) * i as f64 / 255.0);
    let started = Instant::now();
    while started.elapsed() < Duration::from_millis(100) {
        black_box(generate_samples::<OP>(&input, 1024));
    }
    let count = 32768;
    let started = Instant::now();
    let last = generate_samples::<OP>(&input, count);
    let duration = started.elapsed().as_nanos();
    println!("{} {} {}", duration, count * 256, last.to_bits());
}

fn accuracy() {
    let mut maximum = 0.0_f64;
    let mut relative = 0.0_f64;
    let mut ulps = 0_u64;
    let mut changed = 0_u64;
    let mut worst_x = 0.0_f64;
    let count = 1_048_576;
    for i in 0..=count {
        let x = -4.0 + 8.0 * f64::from(i) / f64::from(count);
        let reference = black_box(x).exp2();
        let actual = (black_box(x) * std::f64::consts::LN_2).exp();
        let difference = (actual - reference).abs();
        if difference > maximum { maximum = difference; worst_x = x; }
        relative = relative.max(difference / reference);
        ulps = ulps.max(actual.to_bits().abs_diff(reference.to_bits()));
        changed += u64::from(actual.to_bits() != reference.to_bits());
    }
    println!("{{\"points\":{},\"peak_absolute\":{},\"peak_relative\":{},\"max_ulp\":{},\"changed\":{},\"worst_x\":{}}}", count + 1, maximum, relative, ulps, changed, worst_x);
}

fn main() {
    let case = std::env::args().nth(1).unwrap();
    match case.as_str() {
        "identity" => run::<0>(2.0, 3.0),
        "exp2-cutoff" => run::<1>(0.0, 1.0),
        "exp2-cutoff-range" => run::<1>(-4.0, 4.0),
        "exp-cutoff" => run::<4>(0.0, 1.0),
        "exp-cutoff-range" => run::<4>(-4.0, 4.0),
        "accuracy" => accuracy(),
        "tan-pad" => run::<2>(0.02, 0.25),
        "tan-range" => run::<2>(0.001, 1.4247585730565963),
        "reciprocal" => run::<3>(0.5, 10.0),
        _ => panic!("unknown case"),
    }
}
