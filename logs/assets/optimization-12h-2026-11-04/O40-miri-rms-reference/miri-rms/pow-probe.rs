fn main() {
    for trial in 0..16 {
        let mut bands = Vec::new();
        let mut changed = Vec::new();
        for i in 0..=28 {
            let power = 2.0_f64.powf(f64::from(i) / 2.0);
            let truncated = power as usize;
            if i % 2 == 0 && truncated != 1usize << (i / 2) {
                changed.push((i, power, truncated, 1usize << (i / 2)));
            }
            bands.push(truncated);
        }
        bands.dedup();
        let increment = 1.0 / 256.0;
        let index = bands.iter().rposition(|&h| h as f64 * increment < 0.5).unwrap_or(0);
        let hi = bands[index];
        let lo = bands[index.saturating_sub(1)];
        let fade = ((increment * hi as f64 * 2.0 - 0.9) * 10.0).clamp(0.0, 1.0);
        let energy: f64 = (1..=hi).map(|h| {
            let amp = if h % 2 == 1 { 4.0 / (std::f64::consts::PI * h as f64) } else { 0.0 };
            let value = amp * if index == 0 || h > lo { 1.0-fade } else { 1.0 };
            value * value
        }).sum();
        println!("trial={trial}, hi={hi}, lo={lo}, expected_rms={:.17}, changed={changed:?}", (energy / 2.0).sqrt() * 0.5 * 0.7);
    }
}
