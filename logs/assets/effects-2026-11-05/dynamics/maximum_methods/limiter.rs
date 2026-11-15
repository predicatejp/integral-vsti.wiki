// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
use crate::maximum::Maximum;
use std::mem::size_of;

#[derive(Clone, Debug, PartialEq)]
pub struct LimiterState {
    pub envelope: f64, pub gain: f64,
    pub average: Vec<f64>, pub average_sum: f64, pub average_position: usize,
    pub delay: Vec<[f64; 2]>, pub delay_position: usize,
}
#[derive(Clone, Debug, PartialEq)]
pub struct Limiter<M: Maximum> {
    pub state: LimiterState, pub maximum: M,
    rate: f64, ceiling: f64, input_gain: f64, release: f64,
}
impl<M: Maximum> Limiter<M> {
    pub fn new(rate: f64, lookahead_ms: f64) -> Self {
        let delay = (rate * lookahead_ms * 0.001).round() as usize;
        assert!(rate.is_finite() && rate >= 44100.0 && delay > 0);
        let mut result = Self {
            state: LimiterState { envelope: 0.0, gain: 1.0,
                average: vec![0.0; delay+1], average_sum: 0.0, average_position: 0,
                delay: vec![[0.0;2];delay], delay_position: 0 },
            maximum: M::new(delay+1), rate, ceiling: 1.0, input_gain: 1.0, release: 0.0,
        };
        result.set_parameters(-1.0, 6.0, 100.0);
        result.reset();
        result
    }
    pub fn set_parameters(&mut self, ceiling_db: f64, gain_db: f64, release_ms: f64) {
        assert!(ceiling_db.is_finite() && gain_db.is_finite() && release_ms.is_finite() && release_ms >= 0.0);
        self.ceiling = 10_f64.powf(ceiling_db/20.0);
        self.input_gain = 10_f64.powf(gain_db/20.0);
        self.release = if release_ms == 0.0 { 0.0 } else { (-1000.0/(release_ms*self.rate)).exp() };
    }
    pub fn reset(&mut self) {
        self.state.envelope = self.ceiling; self.state.gain = 1.0;
        self.state.average.fill(self.ceiling);
        self.state.average_sum = self.ceiling * self.state.average.len() as f64;
        self.state.average_position = 0;
        self.state.delay.fill([0.0;2]); self.state.delay_position = 0;
        self.maximum.reset();
    }
    #[inline]
    pub fn process_sample(&mut self, raw: [f64; 2]) -> [f64; 2] {
        let input = [raw[0]*self.input_gain, raw[1]*self.input_gain];
        let peak = input[0].abs().max(input[1].abs()).max(self.ceiling);
        let maximum = self.maximum.process_sample(peak);
        let envelope = maximum.max(self.release*self.state.envelope+(1.0-self.release)*maximum);
        self.state.envelope = envelope;
        let old = self.state.average[self.state.average_position];
        self.state.average[self.state.average_position] = envelope;
        self.state.average_sum += envelope-old;
        self.state.average_position += 1;
        if self.state.average_position == self.state.average.len() { self.state.average_position = 0; }
        let smooth = (self.state.average_sum/self.state.average.len() as f64).max(0.0);
        self.state.gain = (self.ceiling/smooth).min(1.0);
        let delayed = self.state.delay[self.state.delay_position];
        self.state.delay[self.state.delay_position] = input;
        self.state.delay_position += 1;
        if self.state.delay_position == self.state.delay.len() { self.state.delay_position = 0; }
        [delayed[0]*self.state.gain, delayed[1]*self.state.gain]
    }
    pub fn process_samples(&mut self, input: &[[f64;2]], output: &mut [[f64;2]]) {
        assert_eq!(input.len(),output.len());
        for (x,y) in input.iter().zip(output) { *y = self.process_sample(*x); }
    }
    pub fn state_bytes(&self) -> usize {
        size_of::<Self>() + self.state.average.capacity()*8 + self.state.delay.capacity()*16 + self.maximum.heap_bytes()
    }
    pub fn latency_samples(&self) -> usize { self.state.delay.len() }
    pub fn valid(&self) -> bool {
        self.maximum.valid() && self.state.envelope.is_finite() && self.state.gain.is_finite()
            && (0.0..=1.0).contains(&self.state.gain) && self.state.average_sum.is_finite()
            && self.state.average.iter().all(|x|x.is_finite())
            && self.state.delay.iter().flatten().all(|x|x.is_finite())
            && self.state.average_position < self.state.average.len() && self.state.delay_position < self.state.delay.len()
    }
}
