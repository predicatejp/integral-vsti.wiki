// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
//! 通常の演奏・音色・オートメーションを固定した性能回帰スイート。
#![allow(dead_code)] // ABI・保存処理など、計測対象以外の既存定義も読み込む。
#[path = "../src/abi.rs"]
mod abi;
#[path = "../src/distortion.rs"]
mod distortion;
#[path = "../src/envelope.rs"]
mod envelope;
#[path = "../src/filter.rs"]
mod filter;
#[path = "../src/float_mode.rs"]
mod float_mode;
#[path = "../src/oscillator.rs"]
mod oscillator;
#[path = "../src/parameters.rs"]
mod parameters;
#[path = "../src/random.rs"]
mod random;
#[path = "../src/synth.rs"]
mod synth;
#[path = "../src/voice.rs"]
mod voice;
#[path = "../src/volume.rs"]
mod volume;

use std::{
    hint::black_box,
    time::{Duration, Instant},
};
use voice::Note;

// 設定はUIの初期値から独立させ、新パラメーターの追加時には明示的に見直す。
const BASE: [f64; parameters::COUNT] = [
    0.,
    10.,
    0.,
    120.,
    0.7,
    100.,
    1.,
    0.,
    1.,
    0.,
    3600.,
    1.,
    1.,
    -6.,
    10.,
    0.,
    100.,
    0.7,
    100.,
    0.,
    0.,
    0.,
    0.,
    0.,
    0.,
    f64::NEG_INFINITY,
    0.,
    0.,
    f64::NEG_INFINITY,
    0.,
    0.,
    0.,
    0.,
    100.,
];
const BASS: &[(usize, f64)] = &[
    (0, 3.),
    (1, 5.),
    (3, 180.),
    (4, 0.45),
    (9, 2.),
    (10, 1200.),
    (11, 1.2),
    (14, 0.),
    (16, 250.),
    (17, 0.),
    (19, 2400.),
];
const LEAD: &[(usize, f64)] = &[(0, 2.), (6, 2.), (7, 7.), (9, 2.), (10, 2400.), (11, 0.9)];
const CHORD: &[(usize, f64)] = &[
    (0, 3.),
    (1, 15.),
    (3, 200.),
    (4, 0.6),
    (5, 400.),
    (6, 3.),
    (7, 9.),
    (8, 8.),
    (9, 2.),
    (11, 0.8),
    (20, 60.),
];
const PAD: &[(usize, f64)] = &[
    (0, 3.),
    (1, 300.),
    (3, 500.),
    (5, 800.),
    (6, 5.),
    (7, 12.),
    (8, 8.),
    (9, 2.),
    (10, 2400.),
    (14, 600.),
    (16, 500.),
    (19, 1200.),
    (20, 80.),
];
const BELL: &[(usize, f64)] = &[
    (1, 2.),
    (3, 1000.),
    (4, 0.),
    (5, 300.),
    (8, 4.),
    (24, 1200.),
    (27, 1900.),
    (29, 30.),
    (30, 10.),
];

#[derive(Clone, Copy)]
enum Phrase {
    Mono,
    Bass,
    Arpeggio,
    Chord,
    Eight,
    Full,
    Idle,
}
#[derive(Clone, Copy)]
struct Automation {
    index: usize,
    low: f64,
    high: f64,
    period_seconds: f64,
}
struct Case {
    name: &'static str,
    phrase: Phrase,
    settings: &'static [(usize, f64)],
    extra: &'static [(usize, f64)],
    automation: Option<Automation>,
}

fn cases() -> Vec<Case> {vec![
Case { name: "hard-lead", phrase: Phrase::Mono, settings: LEAD,
 extra: &[(31,2.),(32,6.),(33,25.)], automation: None },
Case { name: "hard-noise0", phrase: Phrase::Chord, settings: CHORD,
 extra: &[(0,4.),(6,1.),(8,4.),(9,0.),(31,2.),(32,0.),(33,100.)], automation: None },
Case { name: "hard-noise9", phrase: Phrase::Chord, settings: CHORD,
 extra: &[(0,4.),(6,1.),(8,4.),(9,0.),(31,2.),(32,9.),(33,100.)], automation: None },
Case { name: "soft-noise0", phrase: Phrase::Chord, settings: CHORD,
 extra: &[(0,4.),(6,1.),(8,4.),(9,0.),(31,1.),(32,0.),(33,100.)], automation: None },
Case { name: "soft-noise9", phrase: Phrase::Chord, settings: CHORD,
 extra: &[(0,4.),(6,1.),(8,4.),(9,0.),(31,1.),(32,9.),(33,100.)], automation: None },

Case { name: "soft-stereo-normal", phrase: Phrase::Chord, settings: CHORD,
            extra: &[(8,4.),(31,1.),(32,9.),(33,100.)], automation: None },
Case { name: "soft-stereo-drive", phrase: Phrase::Chord, settings: CHORD,
            extra: &[(8,4.),(31,1.),(32,36.),(33,100.)], automation: None },
Case { name: "soft-drive-8voices", phrase: Phrase::Eight, settings: CHORD,
            extra: &[(8,8.),(31,1.),(32,36.),(33,100.)], automation: None },
Case { name: "soft-drive-32voices", phrase: Phrase::Full, settings: CHORD,
            extra: &[(8,32.),(31,1.),(32,36.),(33,100.)], automation: None },
Case { name: "hard-stereo-normal", phrase: Phrase::Chord, settings: CHORD,
            extra: &[(8,4.),(31,2.),(32,6.),(33,100.)], automation: None },
Case { name: "hard-stereo-drive", phrase: Phrase::Chord, settings: CHORD,
            extra: &[(8,4.),(31,2.),(32,36.),(33,100.)], automation: None },
Case { name: "hard-drive-8voices", phrase: Phrase::Eight, settings: CHORD,
            extra: &[(8,8.),(31,2.),(32,36.),(33,100.)], automation: None },
Case { name: "hard-drive-32voices", phrase: Phrase::Full, settings: CHORD,
            extra: &[(8,32.),(31,2.),(32,36.),(33,100.)], automation: None },
Case { name: "soft-width", phrase: Phrase::Chord, settings: CHORD,
            extra: &[(8,4.),(31,1.),(32,12.),(33,100.)],
            automation: Some(Automation {index:20,low:0.,high:100.,period_seconds:4.}) },
Case { name: "soft-pan", phrase: Phrase::Chord, settings: CHORD,
            extra: &[(8,4.),(31,1.),(32,12.),(33,100.)],
            automation: Some(Automation {index:21,low:-70.,high:70.,period_seconds:4.}) }
]}

struct Event {
    at: usize,
    note: Note,
    velocity: f32,
    on: bool,
}
struct Scenario {
    parameters: [f64; parameters::COUNT],
    events: Vec<Event>,
    // ホスト相当の変更点から計算した現在値。計測前に用意する。
    automation: Vec<f64>,
    parameter: Option<usize>,
}
fn scenario(case: &Case, rate: usize, block: usize, length: usize) -> Scenario {
    let mut plain = BASE;
    for &(i, v) in case.settings.iter().chain(case.extra) {
        plain[i] = v;
    }
    if let Some(a) = case.automation {
        plain[a.index] = a.low;
    }
    assert!(
        plain
            .iter()
            .enumerate()
            .all(|(i, &v)| parameters::valid_plain(i, v))
    );
    let parameters = std::array::from_fn(|i| parameters::to_normalized(i, plain[i]));
    let mut events = Vec::new();
    let (step_ms, gate_ms) = match case.phrase {
        Phrase::Mono => (500, 400),
        Phrase::Bass => (250, 190),
        Phrase::Arpeggio => (250, 160),
        Phrase::Chord | Phrase::Eight | Phrase::Full => (2000, 1750),
        Phrase::Idle => (2000, 0),
    };
    if !matches!(case.phrase, Phrase::Idle) {
        for n in 0.. {
            let at = n * step_ms * rate / 1000;
            if at >= length {
                break;
            }
            let pitches: &[i16] = match case.phrase {
                Phrase::Mono => &[60, 64, 67, 65, 62, 60, 67, 64][n % 8..n % 8 + 1],
                Phrase::Bass => &[36, 36, 43, 39, 41, 41, 43, 39][n % 8..n % 8 + 1],
                Phrase::Arpeggio => &[60, 64, 67, 72, 67, 64, 62, 67][n % 8..n % 8 + 1],
                Phrase::Chord if n % 2 == 0 => &[48, 55, 60, 64],
                Phrase::Chord => &[53, 60, 65, 69],
                Phrase::Eight if n % 2 == 0 => &[48, 55, 60, 64, 67, 72, 76, 79],
                Phrase::Eight => &[53, 60, 65, 69, 72, 77, 81, 84],
                Phrase::Full if n % 2 == 0 => &[48, 55, 60, 64, 67, 72, 76, 79, 48, 55, 60, 64, 67, 72, 76, 79, 48, 55, 60, 64, 67, 72, 76, 79, 48, 55, 60, 64, 67, 72, 76, 79],
                Phrase::Full => &[53, 60, 65, 69, 72, 77, 81, 84, 53, 60, 65, 69, 72, 77, 81, 84, 53, 60, 65, 69, 72, 77, 81, 84, 53, 60, 65, 69, 72, 77, 81, 84],
                Phrase::Idle => unreachable!(),
            };
            for (i, &pitch) in pitches.iter().enumerate() {
                let note = Note {
                    id: (n * 32 + i + 1) as i32,
                    channel: 0,
                    pitch,
                };
                let velocity = [0.8, 0.65, 0.75, 0.7][n % 4];
                events.push(Event {
                    at,
                    note,
                    velocity,
                    on: true,
                });
                events.push(Event {
                    at: at + gate_ms * rate / 1000,
                    note,
                    velocity,
                    on: false,
                });
            }
        }
    }
    events.sort_by_key(|e| (e.at, e.on)); // 同時刻はNote Off→Note On。
    let mut automation = Vec::new();
    if let Some(a) = case.automation {
        automation.reserve(length);
        let point = |n: usize| {
            let phase = (n as f64 / rate as f64 / a.period_seconds).fract();
            let triangle = 1.0 - (2.0 * phase - 1.0).abs();
            parameters::to_normalized(a.index, a.low + (a.high - a.low) * triangle)
        };
        for start in (0..length).step_by(block) {
            let count = block.min(length - start);
            let before = point(start);
            let after = point(start + count);
            let value = |i: usize| {
                if i == count {
                    after
                } else if parameters::holds_between_points(a.index) {
                    before
                } else {
                    before + (after - before) * i as f64 / count as f64
                }
            };
            // 各ブロック末尾の既知点まで補間する。
            for i in 1..=count {
                automation.push(value(i));
            }
        }
    }
    Scenario {
        parameters,
        events,
        automation,
        parameter: case.automation.map(|a| a.index),
    }
}

trait GenerateSeries {
    fn generate_samples(&mut self, output: &mut [[f64; 2]]);
}
impl GenerateSeries for synth::Synthesizer {
    fn generate_samples(&mut self, output: &mut [[f64; 2]]) {
        for value in output {
            *value = self.generate_sample();
        }
    }
}

struct PlaybackState {
    synth: synth::Synthesizer,
    parameters: [f64; parameters::COUNT],
    event: usize,
    position: usize,
}
struct Playback {
    state: PlaybackState,
}
impl Playback {
    fn new(scenario: &Scenario, rate: usize) -> Self {
        let mut synth = synth::Synthesizer::new();
        synth.set_sample_rate(rate as f64);
        synth.set_parameters(scenario.parameters);
        Self {
            state: PlaybackState {
                synth,
                parameters: scenario.parameters,
                event: 0,
                position: 0,
            },
        }
    }
    fn generate_samples(&mut self, scenario: &Scenario, block: usize, output: &mut [[f64; 2]]) {
        let s = &mut self.state;
        for chunk in output.chunks_mut(block) {
            let _float_mode = float_mode::FloatMode::flush_subnormals();
            if scenario.parameter.is_none() {
                let mut at = 0;
                while at < chunk.len() {
                    while let Some(event) = scenario.events.get(s.event) {
                        if event.at != s.position {
                            break;
                        }
                        if event.on {
                            assert!(s.synth.note_on(event.note, 0., event.velocity));
                        } else {
                            s.synth.note_off(event.note);
                        }
                        s.event += 1;
                    }
                    let end = scenario
                        .events
                        .get(s.event)
                        .map_or(s.position + chunk.len() - at, |e| {
                            e.at.min(s.position + chunk.len() - at)
                        });
                    let count = end - s.position;
                    black_box(&mut s.synth).generate_samples(&mut chunk[at..at + count]);
                    at += count;
                    s.position += count;
                }
            } else {
                for sample in chunk {
                    if let Some(index) = scenario.parameter {
                        s.parameters[index] = scenario.automation[s.position];
                        s.synth.set_parameters(black_box(s.parameters));
                    }
                    while let Some(event) = scenario.events.get(s.event) {
                        if event.at != s.position {
                            break;
                        }
                        if event.on {
                            assert!(s.synth.note_on(event.note, 0., event.velocity));
                        } else {
                            s.synth.note_off(event.note);
                        }
                        s.event += 1;
                    }
                    *sample = black_box(&mut s.synth).generate_sample();
                    s.position += 1;
                }
            }
        }
        black_box(output);
    }
}

fn fingerprint(samples: &[[f64; 2]]) -> (u64, f64, f64) {
    let mut hash = 0xcbf29ce484222325_u64;
    let mut peak = 0.0_f64;
    let mut sum = 0.;
    for &x in samples.iter().flatten() {
        assert!(x.is_finite(), "nonfinite audio");
        hash = (hash ^ x.to_bits()).wrapping_mul(0x100000001b3);
        peak = peak.max(x.abs());
        sum += x * x;
    }
    (hash, peak, (sum / (samples.len() * 2) as f64).sqrt())
}
fn main() {
    let args: Vec<_> = std::env::args().collect();
    let cases = cases();
    if args.get(1).is_some_and(|a| a == "--list") {
        for case in &cases {
            println!("{}", case.name);
        }
        return;
    }
    assert_eq!(args.len(), 6, "usage: standard RATE BUFFER AUDIO_SECONDS CASE BURN_IN_MS");
    let rate: usize = args[1].parse().unwrap();
    let block: usize = args[2].parse().unwrap();
    let seconds: usize = args[3].parse().unwrap();
    let burn_in_ms: u64 = args[5].parse().unwrap();
    assert!(
        [44100, 48000, 96000].contains(&rate)
            && (1..=2048).contains(&block)
            && (4..=60).contains(&seconds)
            && burn_in_ms >= 10
    );
    let case = cases.iter().find(|c| c.name == args[4]).expect("unknown case");
    let warmup = 2 * rate;
    let length = seconds * rate;
    let scenario = scenario(case, rate, block, warmup + length);
    let mut warm = vec![[0.; 2]; warmup];
    let mut output = vec![[0.; 2]; length];
    // 演奏全体を最低1周処理して、測定区間で使う処理経路もウォームアップする。
    let burn_start = Instant::now();
    let mut burn_in_cycles = 0;
    let mut playback = loop {
        let mut playback = Playback::new(&scenario, rate);
        playback.generate_samples(&scenario, block, &mut warm);
        // 最終回の音源準備もburn-inに含め、常に同じ演奏位置から計測する。
        if burn_in_cycles > 0 && burn_start.elapsed() >= Duration::from_millis(burn_in_ms) {
            break playback;
        }
        playback.generate_samples(&scenario, block, &mut output);
        burn_in_cycles += 1;
    };
    let burn_in_ns = burn_start.elapsed().as_nanos();
    let start = Instant::now();
    playback.generate_samples(&scenario, block, &mut output);
    let measurement_ns = start.elapsed().as_nanos();
    let ns = measurement_ns as f64 / length as f64;
    let (hash, peak, rms) = fingerprint(&output);
    assert_eq!(matches!(case.phrase, Phrase::Idle), peak == 0.0, "unexpected silence/nonzero");
    println!("case,ns,burn_in_ns,burn_in_cycles,measurement_ns,fingerprint,peak,rms");
    println!("{},{ns:.6},{burn_in_ns},{burn_in_cycles},{measurement_ns},{hash:016x},{peak:.12},{rms:.12}", case.name);
}
