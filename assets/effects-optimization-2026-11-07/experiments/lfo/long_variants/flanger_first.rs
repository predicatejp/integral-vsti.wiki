// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only

//! 線形補間する短い遅延と、遅延出力のフィードバックによるFlanger。

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct FlangerParameters {
    /// Offは原音を返す。
    pub enabled: bool,
    /// 遅延中心（1〜10 ms）。
    pub time_ms: f64,
    /// 遅延の変調幅（0〜0.95 ms）。
    pub depth_ms: f64,
    /// 左右共通LFOの周波数（0.05〜5 Hz）。
    pub rate_hz: f64,
    /// 遅延出力を入力へ戻す倍率（−0.95〜0.95）。
    pub feedback: f64,
    /// 原音0、処理音1の線形混合率。
    pub mix: f64,
}

#[cfg_attr(test, derive(Clone))]
struct FlangerState {
    /// setupで確保する左右独立の履歴。長さは2の累乗。
    buffer: Vec<[f64; 2]>,
    /// 現在入力の書込み位置。
    write: usize,
    /// reset以降の有効履歴数。
    valid: usize,
    /// ホストのsample rate（Hz）。
    sample_rate: f64,
    rate_scale: f64,
    /// 適用中の設定。
    parameters: FlangerParameters,
    /// 遅延中心・変調幅（sample）。
    delay: [f64; 2],
    /// f64 MCFの正弦とずれた余弦。
    lfo: [f64; 2],
    /// MCFの回転係数2*sin(pi*rate/Fs)。
    epsilon: f64,
    /// epsilon/2とsqrt(1−(epsilon/2)^2)。
    half: [f64; 2],
}

#[cfg_attr(test, derive(Clone))]
pub struct Flanger {
    state: FlangerState,
}

impl Flanger {
    const MAX_FRAMES: usize = 1 << 20;

    pub fn new(parameters: FlangerParameters) -> Self {
        let mut result = Self {
            state: FlangerState {
                buffer: vec![[0.0; 2]; 512],
                write: 0,
                valid: 0,
                sample_rate: 44100.0,
                rate_scale: std::f64::consts::PI / 44100.0,
                parameters,
                delay: [0.0; 2],
                lfo: [0.0, 1.0],
                epsilon: 0.0,
                half: [0.0, 1.0],
            },
        };
        result.update_delay();
        result.update_rate();
        result
    }

    /// setupで最大16 MiBまでの履歴を確保する。音声処理中は呼ばない。
    pub fn prepare(&mut self, sample_rate: f64) -> bool {
        let required = (sample_rate * 0.01095).ceil() + 2.0;
        if !sample_rate.is_finite() || sample_rate < 44100.0 || required > Self::MAX_FRAMES as f64 {
            return false;
        }
        let Some(length) = (required as usize).checked_next_power_of_two() else {
            return false;
        };
        if length > Self::MAX_FRAMES {
            return false;
        }
        if length > self.state.buffer.len()
            && self
                .state
                .buffer
                .try_reserve_exact(length - self.state.buffer.len())
                .is_err()
        {
            return false;
        }
        self.state.buffer.resize(length, [0.0; 2]);
        self.state.sample_rate = sample_rate;
        self.state.rate_scale = std::f64::consts::PI / sample_rate;
        self.update_delay();
        self.update_rate();
        self.reset();
        true
    }

    pub fn enabled(&self) -> bool {
        self.state.parameters.enabled
    }
    pub fn set_parameters(&mut self, p: FlangerParameters) {
        let old = self.state.parameters;
        self.state.parameters = p;
        if p.time_ms != old.time_ms || p.depth_ms != old.depth_ms {
            self.update_delay();
        }
        if p.rate_hz != old.rate_hz {
            self.update_rate();
        }
        if p.enabled != old.enabled {
            self.reset();
        }
    }
    fn update_delay(&mut self) {
        self.state.delay = [
            self.state.parameters.time_ms * self.state.sample_rate * 0.001,
            self.state.parameters.depth_ms * self.state.sample_rate * 0.001,
        ];
    }
    fn update_rate(&mut self) {
        let s = &mut self.state;
        let physical_cosine = (s.lfo[1] + s.lfo[0] * s.half[0]) / s.half[1];
        let h = (s.parameters.rate_hz * s.rate_scale).sin();
        let g = (1.0 - h * h).sqrt();
        s.epsilon = 2.0 * h;
        s.half = [h, g];
        s.lfo[1] = physical_cosine * g - s.lfo[0] * h;
    }
    /// 古い領域をゼロ扱いし、音声スレッドでの全領域消去を避ける。
    pub fn reset(&mut self) {
        self.state.write = 0;
        self.state.valid = 0;
        self.state.lfo = [0.0, self.state.half[1]];
    }

    pub fn process_sample(&mut self, input: [f64; 2]) -> [f64; 2] {
        if !self.enabled() {
            return input;
        }
        let s = &mut self.state;
        let mask = s.buffer.len() - 1;
        s.buffer[s.write] = input;
        s.valid = (s.valid + 1).min(s.buffer.len());
        let delay = s.delay[0] + s.delay[1] * s.lfo[0];
        let whole = delay as usize;
        let fraction = delay - whole as f64;
        let a = if whole < s.valid {
            s.buffer[s.write.wrapping_sub(whole) & mask]
        } else {
            [0.0; 2]
        };
        let b = if whole + 1 < s.valid {
            s.buffer[s.write.wrapping_sub(whole + 1) & mask]
        } else {
            [0.0; 2]
        };
        let output = std::array::from_fn(|ch| {
            let wet = a[ch] + (b[ch] - a[ch]) * fraction;
            s.buffer[s.write][ch] = input[ch] + s.parameters.feedback * wet;
            input[ch] + (wet - input[ch]) * s.parameters.mix
        });
        s.lfo[0] += s.epsilon * s.lfo[1];
        s.lfo[1] -= s.epsilon * s.lfo[0];
        s.write = (s.write + 1) & mask;
        output
    }
}

impl Flanger {pub fn advance_lfo_samples(&mut self,n:usize) {for _ in 0..n {self.state.lfo[0] += self.state.epsilon*self.state.lfo[1];self.state.lfo[1] -= self.state.epsilon*self.state.lfo[0];}} pub fn probe(&self)->[[f64;3];2] {[[self.state.lfo[0],(self.state.lfo[1]+self.state.lfo[0]*self.state.half[0])/self.state.half[1],self.state.half[0]];2]} }
