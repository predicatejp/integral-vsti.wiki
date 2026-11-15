#[cfg(test)]
mod tests {
    #[test]
    fn repeated_inputs() {
        let operations: [(&str, fn() -> f64); 3] = [
            ("powf", || std::hint::black_box(2.0_f64).powf(std::hint::black_box(0.12345))),
            ("tan", || std::hint::black_box(0.37_f64).tan()),
            ("multiply", || std::hint::black_box(1.234_f64) * std::hint::black_box(0.567)),
        ];
        for (name, operation) in operations {
            let values: std::collections::BTreeSet<u64> = (0..64).map(|_| operation().to_bits()).collect();
            let first = *values.first().unwrap();
            let last = *values.last().unwrap();
            println!("{name}: distinct={}, ulp_span={}, min_bits={first:#x}, max_bits={last:#x}", values.len(), last-first);
            if name == "multiply" { assert_eq!(values.len(), 1); }
        }
    }
}
