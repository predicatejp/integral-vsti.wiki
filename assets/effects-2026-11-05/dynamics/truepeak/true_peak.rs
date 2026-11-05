// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
//! Independent interpolation sidechain; ITU coefficients are numeric specification data.
//! Source: ITU-R BS.1770-5 (2023), Annex 2, Table 1.
#[derive(Clone)]
struct DetectorState {
    history: [[f64; 2]; 12],
    position: usize,
}
#[derive(Clone)]
pub struct ItuDetector {
    state: DetectorState,
}
const COEFFICIENTS: [[f64; 12]; 4] = [
    [
        0.001708984375,
        0.010986328125,
        -0.0196533203125,
        0.033203125,
        -0.0594482421875,
        0.1373291015625,
        0.97216796875,
        -0.102294921875,
        0.047607421875,
        -0.026611328125,
        0.014892578125,
        -0.00830078125,
    ],
    [
        -0.0291748046875,
        0.029296875,
        -0.0517578125,
        0.089111328125,
        -0.16650390625,
        0.465087890625,
        0.77978515625,
        -0.2003173828125,
        0.1015625,
        -0.0582275390625,
        0.0330810546875,
        -0.0189208984375,
    ],
    [
        -0.0189208984375,
        0.0330810546875,
        -0.0582275390625,
        0.1015625,
        -0.2003173828125,
        0.77978515625,
        0.465087890625,
        -0.16650390625,
        0.089111328125,
        -0.0517578125,
        0.029296875,
        -0.0291748046875,
    ],
    [
        -0.00830078125,
        0.014892578125,
        -0.026611328125,
        0.047607421875,
        -0.102294921875,
        0.97216796875,
        0.1373291015625,
        -0.0594482421875,
        0.033203125,
        -0.0196533203125,
        0.010986328125,
        0.001708984375,
    ],
];
impl ItuDetector {
    pub fn new() -> Self {
        Self {
            state: DetectorState {
                history: [[0.0; 2]; 12],
                position: 0,
            },
        }
    }
    pub fn reset(&mut self) {
        self.state.history.fill([0.0; 2]);
        self.state.position = 0;
    }
    pub fn latency_samples(&self) -> usize {
        6
    }
    pub fn state_bytes(&self) -> usize {
        std::mem::size_of::<Self>()
    }
    pub fn process_sample(&mut self, input: [f64; 2]) -> ([f64; 2], [f64; 2]) {
        self.state.history[self.state.position] = input;
        let audio = self.state.history[(self.state.position + 6) % 12];
        let mut peak = [audio[0].abs(), audio[1].abs()];
        for coefficients in COEFFICIENTS {
            let mut y = [0.0; 2];
            for (k, c) in coefficients.iter().enumerate() {
                let x = self.state.history[(self.state.position + 12 - k) % 12];
                y[0] += c * x[0];
                y[1] += c * x[1];
            }
            peak[0] = peak[0].max(y[0].abs());
            peak[1] = peak[1].max(y[1].abs());
        }
        self.state.position = (self.state.position + 1) % 12;
        (audio, peak)
    }
}
#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn under_threshold_impulse_has_six_frame_delay() {
        let mut d = ItuDetector::new();
        for n in 0..30 {
            let x = if n == 0 { [0.1; 2] } else { [0.0; 2] };
            let (y, _) = d.process_sample(x);
            assert_eq!(y, if n == 6 { [0.1; 2] } else { [0.0; 2] });
        }
    }
}
