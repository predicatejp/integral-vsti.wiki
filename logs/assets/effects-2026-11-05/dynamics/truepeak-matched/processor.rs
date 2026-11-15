// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
use crate::{
    dynamics::{Limiter, LimiterMethod, LimiterParameters, StereoLink},
    true_peak::ItuDetector,
};
#[derive(Clone)]
pub struct TruePeakLimiter {
    detector: ItuDetector,
    limiter: Limiter,
    input_gain: f64,
}
impl TruePeakLimiter {
    pub fn new(rate: f64, lookahead_ms: f64) -> Self {
        let mut out = Self {
            detector: ItuDetector::new(),
            limiter: Limiter::new(
                LimiterMethod::MaxBox,
                StereoLink::Maximum,
                rate,
                lookahead_ms,
            ),
            input_gain: 1.0,
        };
        out.set_parameters(LimiterParameters::default());
        out
    }
    pub fn set_parameters(&mut self, mut p: LimiterParameters) {
        self.input_gain = 10_f64.powf(p.input_gain_db / 20.0);
        p.input_gain_db = 0.0;
        self.limiter.set_parameters(p);
    }
    pub fn reset(&mut self) {
        self.detector.reset();
        self.limiter.reset();
    }
    pub fn effective_parameters(&self) -> [f64; 3] {
        let mut values = self.limiter.effective_parameters();
        values[1] = self.input_gain;
        values
    }
    pub fn gains(&self) -> [f64; 2] {
        self.limiter.gains()
    }
    pub fn latency_samples(&self) -> usize {
        self.detector.latency_samples() + self.limiter.latency_samples()
    }
    pub fn state_bytes(&self) -> usize {
        std::mem::size_of::<Self>()
            - std::mem::size_of::<Limiter>()
            - std::mem::size_of::<ItuDetector>()
            + self.limiter.state_bytes()
            + self.detector.state_bytes()
    }
    #[inline]
    pub fn process_sample(&mut self, input: [f64; 2]) -> [f64; 2] {
        let input = [input[0] * self.input_gain, input[1] * self.input_gain];
        let (delayed, peaks) = self.detector.process_sample(input);
        self.limiter.process_detected_sample(delayed, peaks)
    }
    pub fn process_samples(&mut self, input: &[[f64; 2]], output: &mut [[f64; 2]]) {
        assert_eq!(input.len(), output.len());
        for (x, y) in input.iter().zip(output) {
            *y = self.process_sample(*x);
        }
    }
}
