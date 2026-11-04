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

fn cases() -> Vec<Case> {
    let mut cases = vec![
        Case {
            name: "sine-mono",
            phrase: Phrase::Mono,
            settings: &[],
            extra: &[],
            automation: None,
        },
        Case {
            name: "saw-bass",
            phrase: Phrase::Bass,
            settings: BASS,
            extra: &[],
            automation: None,
        },
        Case {
            name: "triangle-pluck",
            phrase: Phrase::Arpeggio,
            settings: &[
                (0, 1.),
                (1, 2.),
                (3, 250.),
                (4, 0.),
                (5, 180.),
                (8, 4.),
                (9, 1.),
            ],
            extra: &[],
            automation: None,
        },
        Case {
            name: "square-lead",
            phrase: Phrase::Mono,
            settings: LEAD,
            extra: &[],
            automation: None,
        },
        Case {
            name: "saw-chords",
            phrase: Phrase::Chord,
            settings: CHORD,
            extra: &[],
            automation: None,
        },
        Case {
            name: "slow-pad",
            phrase: Phrase::Chord,
            settings: PAD,
            extra: &[],
            automation: None,
        },
        Case {
            name: "three-osc-keys",
            phrase: Phrase::Chord,
            settings: &[
                (0, 3.),
                (5, 400.),
                (8, 8.),
                (9, 1.),
                (22, -6.),
                (23, 1.),
                (24, -1200.),
                (25, -12.),
                (28, -18.),
            ],
            extra: &[],
            automation: None,
        },
        Case {
            name: "phase-mod-bell",
            phrase: Phrase::Arpeggio,
            settings: BELL,
            extra: &[],
            automation: None,
        },
        Case {
            name: "soft-bass",
            phrase: Phrase::Bass,
            settings: BASS,
            extra: &[(31, 1.), (32, 9.), (33, 40.)],
            automation: None,
        },
        Case {
            name: "hard-lead",
            phrase: Phrase::Mono,
            settings: LEAD,
            extra: &[(31, 2.), (32, 6.), (33, 25.)],
            automation: None,
        },
        Case {
            name: "idle-pad",
            phrase: Phrase::Idle,
            settings: PAD,
            extra: &[],
            automation: None,
        },
    ];
    for (name, index, low, high, seconds) in [
        ("auto-cutoff", 10, 1200., 4800., 4.),
        ("auto-resonance", 11, 0.7, 2.5, 4.),
        ("auto-drive", 32, 3., 15., 4.),
        ("auto-mix", 33, 10., 50., 4.),
        ("auto-pan", 21, -40., 40., 4.),
        ("auto-volume", 13, -12., 0., 4.),
        ("auto-width", 20, 20., 80., 4.),
        ("auto-phase-mod", 29, 10., 40., 4.),
    ] {
        let distortion = index == 32 || index == 33;
        cases.push(Case {
            name,
            phrase: if index == 29 {
                Phrase::Arpeggio
            } else {
                Phrase::Chord
            },
            settings: if index == 29 { BELL } else { CHORD },
            extra: if distortion {
                &[(31, 1.), (32, 9.), (33, 40.)]
            } else {
                &[]
            },
            automation: Some(Automation {
                index,
                low,
                high,
                period_seconds: seconds,
            }),
        });
    }
    for (name,index,low,high) in [
        ("extra-auto-detune",7,0.0,25.0),
        ("extra-auto-amp-sustain",4,0.2,1.0),
        ("extra-auto-osc-volume",25,-36.0,0.0),
        ("extra-auto-osc-tune",24,-1200.0,1200.0),
    ] {
        cases.push(Case {name,phrase:Phrase::Chord,settings:CHORD,
            extra:&[(25,-12.0)],automation:Some(Automation{index,low,high,period_seconds:4.0})});
    }
    cases
}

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
        Phrase::Chord => (2000, 1750),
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
                Phrase::Idle => unreachable!(),
            };
            for (i, &pitch) in pitches.iter().enumerate() {
                let note = Note {
                    id: (n * 4 + i + 1) as i32,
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
        for value in output { *value = self.generate_sample(); }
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
                        if event.at != s.position { break; }
                        if event.on { assert!(s.synth.note_on(event.note, 0., event.velocity)); }
                        else { s.synth.note_off(event.note); }
                        s.event += 1;
                    }
                    let end = scenario.events.get(s.event).map_or(s.position + chunk.len() - at, |e| e.at.min(s.position + chunk.len() - at));
                    let count = end - s.position;
                    black_box(&mut s.synth).generate_samples(&mut chunk[at..at+count]);
                    at += count; s.position += count;
                }
            } else {
                for sample in chunk {
                    if let Some(index) = scenario.parameter {
                        s.parameters[index] = scenario.automation[s.position];
                        s.synth.set_parameters(black_box(s.parameters));
                    }
                    while let Some(event) = scenario.events.get(s.event) {
                        if event.at != s.position { break; }
                        if event.on { assert!(s.synth.note_on(event.note, 0., event.velocity)); }
                        else { s.synth.note_off(event.note); }
                        s.event += 1;
                    }
                    *sample = black_box(&mut s.synth).generate_sample();s.position += 1;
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

fn fixture_standard() {
    use std::io::Write;
    let args: Vec<_> = std::env::args().collect();
    let destination=std::path::Path::new(&args[1]);
    let rate:usize=args[2].parse().unwrap();
    let seconds:usize=args[3].parse().unwrap();
    let block:usize=args[4].parse().unwrap();
    for case in cases() {
        let sc=scenario(&case,rate,block,rate*seconds);
        let mut playback=Playback::new(&sc,rate);
        let mut output=vec![[0.0;2];rate*seconds];
        playback.generate_samples(&sc,block,&mut output);
        let mut file=std::io::BufWriter::new(std::fs::File::create(destination.join(format!("{}-{}.f64",case.name,rate))).unwrap());
        for sample in output.iter().flatten(){file.write_all(&sample.to_le_bytes()).unwrap();}
    }
}

fn fixture_stress() {
    use std::io::Write;
    let args:Vec<_>=std::env::args().collect();
    let destination=std::path::Path::new(&args[1]);
    let rate:usize=args[2].parse().unwrap();
    let seconds:usize=args[3].parse().unwrap();
    for (mode,name) in ["stepped","smooth","overload","noise"].into_iter().enumerate() {
        let mut synth=synth::Synthesizer::new();synth.set_sample_rate(rate as f64);
        let mut plain=BASE;plain[8]=32.;plain[6]=7.;plain[7]=25.;plain[20]=100.;plain[12]=1.;
        plain[13]=12.;plain[22]=12.;plain[25]=0.;plain[28]=0.;plain[29]=200.;plain[30]=200.;
        plain[1]=1.;plain[3]=10.;plain[4]=1.;plain[5]=100.;plain[9]=2.;plain[11]=10.;
        plain[31]=1.;plain[32]=48.;plain[33]=100.;
        let mut rng=0x12345678_u64;
        let mut random=||{rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;(rng>>11) as f64/(1_u64<<53) as f64};
        let mut file=std::io::BufWriter::new(std::fs::File::create(destination.join(format!("stress-{}-{}.f64",name,rate))).unwrap());
        let mut values=std::array::from_fn(|i|parameters::to_normalized(i,plain[i]));
        synth.set_parameters(values);
        let _float_mode=float_mode::FloatMode::flush_subnormals();
        for n in 0..rate*seconds {
            if n%997==0 {
                let pitch=(36.+random()*60.) as i16;
                assert!(synth.note_on(Note{id:(n/997) as i32,channel:0,pitch},0.,0.65+(random()*0.35) as f32));
            }
            if n%997==499 && n/997>4 {synth.note_off(Note{id:(n/997-4) as i32,channel:0,pitch:60});}
            if n%2048==0 {
                for (i,lo,hi) in [(0,0.,4.),(9,0.,7.),(23,0.,4.),(26,0.,4.),(31,0.,3.)] {
                    plain[i]=(lo+random()*(hi-lo)).floor();
                }
                plain[10]=-2400.+random()*12000.;plain[19]=-4800.+random()*9600.;
                plain[29]=random()*200.;plain[30]=random()*200.;plain[21]=random()*200.-100.;
                if mode==3 {plain[0]=4.;plain[23]=4.;plain[26]=4.;}
                values=std::array::from_fn(|i|parameters::to_normalized(i,plain[i]));synth.set_parameters(values);
            }
            if mode==0 && n%257==0 {
                for i in [1,2,3,5,14,15,16,18] {plain[i]=if random()<0.3 {0.} else {10_f64.powf(random()*4.)};}
                plain[4]=random();plain[17]=random();plain[11]=0.5+random()*9.5;
                values=std::array::from_fn(|i|parameters::to_normalized(i,plain[i]));synth.set_parameters(values);
            }
            if mode==1 {
                let q=(n as f64/(rate as f64*0.05)).fract();
                values[10]=q;values[11]=0.01+0.98*q;values[32]=q;
                values[29]=q;values[30]=1.-q;synth.set_parameters(values);
            }
            if mode==2 && n%(rate/2)==0 {values[31]=if n/rate%2==0 {0.5} else {1.};synth.set_parameters(values);}
            if n==rate*seconds/2 {synth.stop();}
            let sample=synth.generate_sample();
            for value in sample {file.write_all(&value.to_le_bytes()).unwrap();}
        }
    }
}

fn fixture_coherent() {
 use std::io::Write;
 let args:Vec<_>=std::env::args().collect();let directory=std::path::Path::new(&args[1]);
 let rate:usize=args[2].parse().unwrap();let seconds:usize=args[3].parse().unwrap();
 for (pitch,tuning) in [(60,0.),(96,0.),(112,0.),(127,800.)] {for depth in [0.000001,0.1] {for kind in [2.,4.,6.] {for moving in [false,true] {
  let mut synth=synth::Synthesizer::new();synth.set_sample_rate(rate as f64);
  let mut p=BASE;p[0]=0.;p[23]=0.;p[26]=0.;p[8]=32.;p[6]=1.;p[7]=0.;p[12]=1.;
  p[1]=0.;p[2]=0.;p[3]=0.;p[4]=1.;p[5]=0.;p[14]=0.;p[15]=0.;p[16]=0.;p[17]=1.;p[18]=0.;p[19]=0.;
  p[9]=kind;p[10]=0.;p[11]=10.;p[13]=12.;p[22]=12.;p[25]=12.;p[28]=12.;p[24]=0.;p[27]=0.;p[29]=depth;p[30]=depth;p[31]=0.;
  synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));
  for id in 0..32 {assert!(synth.note_on(Note{id,channel:0,pitch},tuning,1.));}
  let mut file=std::io::BufWriter::new(std::fs::File::create(directory.join(format!("coherent-{pitch}-{depth}-{kind}-{moving}-{rate}.f64"))).unwrap());
  let _float_mode=float_mode::FloatMode::flush_subnormals();
  for n in 0..rate*seconds {
   if moving && n%29==0 {p[10]=[-600.,0.,600.][n/29%3];synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));}
   for value in synth.generate_sample(){file.write_all(&value.to_le_bytes()).unwrap();}
  }
 }}}}
}

fn fixture_coincident_unison() {
 use std::io::Write;
 let args:Vec<_>=std::env::args().collect();let directory=std::path::Path::new(&args[1]);
 let rate:usize=args[2].parse().unwrap();let seconds:usize=args[3].parse().unwrap();
 for detune in [0.00000000000000000001] {for kind in [0.,4.] {for cutoff in [0.,3600.] {let wave=2.;let pitch=0;let tune=-500.;let depth=200.;let moving=false;
  let mut synth=synth::Synthesizer::new();synth.set_sample_rate(rate as f64);
  let mut p=BASE;p[0]=wave;p[23]=0.;p[26]=0.;p[8]=32.;p[6]=7.;p[7]=detune;p[12]=1.;
  p[1]=0.;p[2]=0.;p[3]=0.;p[4]=1.;p[5]=0.;p[14]=0.;p[15]=0.;p[16]=0.;p[17]=1.;p[18]=0.;p[19]=0.;
  p[9]=kind;p[10]=cutoff;p[11]=10.;p[13]=12.;p[22]=12.;p[25]=12.;p[28]=12.;p[24]=tune;p[27]=2400.;p[29]=200.;p[30]=depth;p[31]=0.;
  synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));
  for id in 0..32 {assert!(synth.note_on(Note{id,channel:0,pitch},0.,1.));}
  let mut file=std::io::BufWriter::new(std::fs::File::create(directory.join(format!("unison-steep-{detune}-{kind}-{cutoff}-{rate}.f64"))).unwrap());
  let _float_mode=float_mode::FloatMode::flush_subnormals();
  for n in 0..rate*seconds {
   if moving && n%29==0 {p[10]=[-600.,0.,600.][n/29%3];synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));}
   for value in synth.generate_sample(){file.write_all(&value.to_le_bytes()).unwrap();}
  }
 }}}
}

fn fixture_sustain() {
    use std::io::Write;
    let args:Vec<_>=std::env::args().collect();
    let destination=std::path::Path::new(&args[1]);let rate:usize=args[2].parse().unwrap();let seconds:usize=args[3].parse().unwrap();
    for filter in [0.,2.] {
        for (a,b) in [(30.,10.),(100.,0.),(200.,200.)] {
            let mut synth=synth::Synthesizer::new();synth.set_sample_rate(rate as f64);
            let mut plain=BASE;plain[8]=32.;plain[6]=1.;plain[12]=1.;
            plain[13]=12.;plain[22]=12.;plain[25]=12.;plain[28]=12.;plain[24]=600.;plain[27]=1900.;plain[29]=a;plain[30]=b;
            plain[1]=0.;plain[2]=0.;plain[3]=0.;plain[4]=1.;plain[5]=0.;plain[9]=filter;plain[10]=-1550.;plain[11]=10.;plain[19]=0.;plain[31]=0.;
            synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,plain[i])));
            for id in 0..32 {assert!(synth.note_on(Note{id,channel:0,pitch:31},0.,1.));}
            let mut file=std::io::BufWriter::new(std::fs::File::create(destination.join(format!("sustain-filter{filter}-mod{a}-{b}-{rate}.f64"))).unwrap());
            let _float_mode=float_mode::FloatMode::flush_subnormals();
            for _ in 0..rate*seconds {for value in synth.generate_sample() {file.write_all(&value.to_le_bytes()).unwrap();}}
        }
    }
}

fn fixture_low_coherent() {
 use std::io::Write;
 let args:Vec<_>=std::env::args().collect();let directory=std::path::Path::new(&args[1]);
 let rate:usize=args[2].parse().unwrap();let seconds:usize=args[3].parse().unwrap();
 for pitch in [0,12,24] {for tune in [-500.,0.,500.] {for depth in [0.000001,0.1,10.] {for harmonic in [3_f64,5.] {let kind=2.;let moving=false;
  let mut synth=synth::Synthesizer::new();synth.set_sample_rate(rate as f64);
  let mut p=BASE;p[0]=0.;p[23]=0.;p[26]=0.;p[8]=32.;p[6]=1.;p[7]=0.;p[12]=1.;
  p[1]=0.;p[2]=0.;p[3]=0.;p[4]=1.;p[5]=0.;p[14]=0.;p[15]=0.;p[16]=0.;p[17]=1.;p[18]=0.;p[19]=0.;
  p[9]=kind;p[10]=1200.*harmonic.log2();p[11]=10.;p[13]=12.;p[22]=12.;p[25]=12.;p[28]=12.;p[24]=tune;p[27]=tune;p[29]=depth;p[30]=depth;p[31]=0.;
  synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));
  for id in 0..32 {assert!(synth.note_on(Note{id,channel:0,pitch},0.,1.));}
  let mut file=std::io::BufWriter::new(std::fs::File::create(directory.join(format!("low-coherent-{pitch}-{tune}-{depth}-{harmonic}-{rate}.f64"))).unwrap());
  let _float_mode=float_mode::FloatMode::flush_subnormals();
  for n in 0..rate*seconds {
   if moving && n%29==0 {p[10]=[-600.,0.,600.][n/29%3];synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));}
   for value in synth.generate_sample(){file.write_all(&value.to_le_bytes()).unwrap();}
  }
 }}}}
}

fn fixture_steep() {
 use std::io::Write;
 let args:Vec<_>=std::env::args().collect();let directory=std::path::Path::new(&args[1]);
 let rate:usize=args[2].parse().unwrap();let seconds:usize=args[3].parse().unwrap();
 for wave in [1.,2.,3.] {for pitch in [0,12,24] {for tune in [-500.,0.] {for depth in [10.,200.] {let kind=0.;let moving=false;
  let mut synth=synth::Synthesizer::new();synth.set_sample_rate(rate as f64);
  let mut p=BASE;p[0]=wave;p[23]=0.;p[26]=0.;p[8]=32.;p[6]=1.;p[7]=0.;p[12]=1.;
  p[1]=0.;p[2]=0.;p[3]=0.;p[4]=1.;p[5]=0.;p[14]=0.;p[15]=0.;p[16]=0.;p[17]=1.;p[18]=0.;p[19]=0.;
  p[9]=kind;p[10]=0.;p[11]=10.;p[13]=12.;p[22]=12.;p[25]=12.;p[28]=12.;p[24]=tune;p[27]=2400.;p[29]=200.;p[30]=depth;p[31]=0.;
  synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));
  for id in 0..32 {assert!(synth.note_on(Note{id,channel:0,pitch},0.,1.));}
  let mut file=std::io::BufWriter::new(std::fs::File::create(directory.join(format!("steep-carrier-{wave}-{pitch}-{tune}-{depth}-{rate}.f64"))).unwrap());
  let _float_mode=float_mode::FloatMode::flush_subnormals();
  for n in 0..rate*seconds {
   if moving && n%29==0 {p[10]=[-600.,0.,600.][n/29%3];synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));}
   for value in synth.generate_sample(){file.write_all(&value.to_le_bytes()).unwrap();}
  }
 }}}}
}

fn fixture_filtered_steep() {
 use std::io::Write;
 let args:Vec<_>=std::env::args().collect();let directory=std::path::Path::new(&args[1]);
 let rate:usize=args[2].parse().unwrap();let seconds:usize=args[3].parse().unwrap();
 for kind in [2.,4.,6.] {for cutoff in [0.,1200.,3600.,7200.] {let wave=2.;let pitch=0;let tune=-500.;let depth=200.;let moving=false;
  let mut synth=synth::Synthesizer::new();synth.set_sample_rate(rate as f64);
  let mut p=BASE;p[0]=wave;p[23]=0.;p[26]=0.;p[8]=32.;p[6]=1.;p[7]=0.;p[12]=1.;
  p[1]=0.;p[2]=0.;p[3]=0.;p[4]=1.;p[5]=0.;p[14]=0.;p[15]=0.;p[16]=0.;p[17]=1.;p[18]=0.;p[19]=0.;
  p[9]=kind;p[10]=cutoff;p[11]=10.;p[13]=12.;p[22]=12.;p[25]=12.;p[28]=12.;p[24]=tune;p[27]=2400.;p[29]=200.;p[30]=depth;p[31]=0.;
  synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));
  for id in 0..32 {assert!(synth.note_on(Note{id,channel:0,pitch},0.,1.));}
  let mut file=std::io::BufWriter::new(std::fs::File::create(directory.join(format!("filtered-steep-{kind}-{cutoff}-{rate}.f64"))).unwrap());
  let _float_mode=float_mode::FloatMode::flush_subnormals();
  for n in 0..rate*seconds {
   if moving && n%29==0 {p[10]=[-600.,0.,600.][n/29%3];synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));}
   for value in synth.generate_sample(){file.write_all(&value.to_le_bytes()).unwrap();}
  }
 }}
}

fn fixture_unison_steep() {
 use std::io::Write;
 let args:Vec<_>=std::env::args().collect();let directory=std::path::Path::new(&args[1]);
 let rate:usize=args[2].parse().unwrap();let seconds:usize=args[3].parse().unwrap();
 for detune in [0.00000001,1.] {for kind in [2.,4.,6.] {for cutoff in [0.,1200.,3600.,7200.] {let wave=2.;let pitch=0;let tune=-500.;let depth=200.;let moving=false;
  let mut synth=synth::Synthesizer::new();synth.set_sample_rate(rate as f64);
  let mut p=BASE;p[0]=wave;p[23]=0.;p[26]=0.;p[8]=32.;p[6]=7.;p[7]=detune;p[12]=1.;
  p[1]=0.;p[2]=0.;p[3]=0.;p[4]=1.;p[5]=0.;p[14]=0.;p[15]=0.;p[16]=0.;p[17]=1.;p[18]=0.;p[19]=0.;
  p[9]=kind;p[10]=cutoff;p[11]=10.;p[13]=12.;p[22]=12.;p[25]=12.;p[28]=12.;p[24]=tune;p[27]=2400.;p[29]=200.;p[30]=depth;p[31]=0.;
  synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));
  for id in 0..32 {assert!(synth.note_on(Note{id,channel:0,pitch},0.,1.));}
  let mut file=std::io::BufWriter::new(std::fs::File::create(directory.join(format!("unison-steep-{detune}-{kind}-{cutoff}-{rate}.f64"))).unwrap());
  let _float_mode=float_mode::FloatMode::flush_subnormals();
  for n in 0..rate*seconds {
   if moving && n%29==0 {p[10]=[-600.,0.,600.][n/29%3];synth.set_parameters(std::array::from_fn(|i|parameters::to_normalized(i,p[i])));}
   for value in synth.generate_sample(){file.write_all(&value.to_le_bytes()).unwrap();}
  }
 }}}
}

fn main() { match std::env::var("SAMPLE_VSTI_ACCURACY_FIXTURE").unwrap().as_str() {"standard" => fixture_standard(),"stress" => fixture_stress(),"coherent" => fixture_coherent(),"coincident-unison" => fixture_coincident_unison(),"sustain" => fixture_sustain(),"low-coherent" => fixture_low_coherent(),"steep" => fixture_steep(),"filtered-steep" => fixture_filtered_steep(),"unison-steep" => fixture_unison_steep(),_ => panic!("unknown fixture"), } }
