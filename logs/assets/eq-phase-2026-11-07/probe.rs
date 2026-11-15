// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
#![allow(dead_code)]
mod eq;
use eq::{Eq, EqParameters};
use std::io::{self, BufWriter, Write};

fn main() -> io::Result<()> {
    let mut out = BufWriter::new(io::stdout().lock());
    for case in 0..9 {
        let mut p = EqParameters {
            enabled: true,
            frequencies_hz: [1000.0; 3],
            gains_db: [0.0; 3],
            mid_q: 1.0,
        };
        if case < 6 {
            p.gains_db[case / 2] = if case % 2 == 0 { 12.0 } else { -12.0 };
        } else if case == 6 {
            p.frequencies_hz = [120.0, 1200.0, 7000.0];
            p.gains_db = [6.0, -8.0, 4.0];
            p.mid_q = 1.2;
        } else if case == 8 {
            p.enabled = false;
            p.gains_db = [12.0; 3];
        }
        let mut filter = Eq::new(48000.0, p);
        for n in 0..131072 {
            let x = if n == 0 { 1.0 } else { 0.0 };
            let y = filter.process_sample([x, x]);
            assert_eq!(y[0], y[1]);
            out.write_all(&y[0].to_le_bytes())?;
        }
    }
    out.flush()
}
