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

use abi::*;
use std::ptr;

#[link(name = "kernel32")]
unsafe extern "system" {
    fn LoadLibraryA(path: *const std::ffi::c_char) -> This;
    fn GetProcAddress(handle: This, name: *const std::ffi::c_char) -> This;
    fn GetLastError() -> u32;
}
fn factory() -> This {
    static GET: std::sync::OnceLock<unsafe extern "system" fn() -> This> = std::sync::OnceLock::new();
    let get = GET.get_or_init(|| unsafe {
        let name = std::ffi::CString::new(std::env::var("SAMPLE_VSTI_BENCH_LIB").unwrap()).unwrap();
        let handle = LoadLibraryA(name.as_ptr());
        assert!(!handle.is_null(), "LoadLibrary error {}", GetLastError());
        let get = GetProcAddress(handle, c"GetPluginFactory".as_ptr());
        assert!(!get.is_null());
        std::mem::transmute::<This, unsafe extern "system" fn() -> This>(get)
    });
    unsafe { get() }
}
unsafe extern "system" fn query(_: This, _: *const Tuid, _: *mut This) -> TResult { NO_INTERFACE }
unsafe extern "system" fn retain(_: This) -> u32 { 1 }
const UNKNOWN: UnknownVTable = UnknownVTable { query_interface: query, add_ref: retain, release: retain };
#[repr(C)]
struct Queue { table: &'static ParamValueQueueVTable, id: u32, at: i32, value: f64 }
unsafe extern "system" fn queue_id(p: This) -> u32 { unsafe { (*p.cast::<Queue>()).id } }
unsafe extern "system" fn point_count(_: This) -> i32 { 1 }
unsafe extern "system" fn point_get(p: This, index: i32, at: *mut i32, value: *mut f64) -> TResult {
    if index != 0 { return INVALID_ARGUMENT; }
    unsafe { let q=&*p.cast::<Queue>(); at.write(q.at);value.write(q.value); } OK
}
unsafe extern "system" fn point_add(_: This, _: i32, _: f64, _: *mut i32) -> TResult { NOT_IMPLEMENTED }
static QUEUE_TABLE: ParamValueQueueVTable = ParamValueQueueVTable { unknown: UNKNOWN, get_parameter_id: queue_id, get_point_count: point_count, get_point: point_get, add_point: point_add };
#[repr(C)]
struct Changes { table: &'static ParameterChangesVTable, count: i32, queues: [This; parameters::COUNT] }
unsafe extern "system" fn changes_count(p: This) -> i32 { unsafe { (*p.cast::<Changes>()).count } }
unsafe extern "system" fn changes_get(p: This, index: i32) -> This { unsafe { let c=&*p.cast::<Changes>(); if (0..c.count).contains(&index) { c.queues[index as usize] } else { ptr::null_mut() } } }
unsafe extern "system" fn changes_add(_: This, _: *const u32, _: *mut i32) -> This { ptr::null_mut() }
static CHANGES_TABLE: ParameterChangesVTable = ParameterChangesVTable { unknown: UNKNOWN, get_parameter_count: changes_count, get_parameter_data: changes_get, add_parameter_data: changes_add };
#[repr(C)]
struct Events { table: &'static EventListVTable, events: Vec<abi::Event> }
unsafe extern "system" fn events_count(p: This) -> i32 { unsafe { (*p.cast::<Events>()).events.len() as i32 } }
unsafe extern "system" fn events_get(p: This, index: i32, event: *mut abi::Event) -> TResult {
    unsafe { let events=&(*p.cast::<Events>()).events; if index<0 || index as usize>=events.len() { return INVALID_ARGUMENT; } ptr::copy_nonoverlapping(&events[index as usize],event,1); } OK
}
unsafe extern "system" fn events_add(_: This, _: *mut abi::Event) -> TResult { NOT_IMPLEMENTED }
static EVENTS_TABLE: EventListVTable = EventListVTable { unknown: UNKNOWN, get_event_count: events_count, get_event: events_get, add_event: events_add };
struct Playback {
    component: This,
    processor: This,
    event: usize,
    position: usize,
    left: Vec<f64>,
    right: Vec<f64>,
    events: Events,
    queues: [Queue; parameters::COUNT],
}
impl Playback {
    fn new(scenario: &Scenario, rate: usize) -> Self {
        unsafe {
            let factory=factory(); let table=&**factory.cast::<*const FactoryVTable>();
            let mut component=ptr::null_mut(); assert_eq!((table.create_instance)(factory,&COMPONENT_CID,&COMPONENT_IID,&mut component),OK);
            (table.unknown.release)(factory);
            let table=&**component.cast::<*const ComponentVTable>();
            assert_eq!((table.initialize)(component,component),OK);
            let mut processor=ptr::null_mut();assert_eq!((table.unknown.query_interface)(component,&PROCESSOR_IID,&mut processor),OK);
            let pt=&**processor.cast::<*const ProcessorVTable>();
            assert_eq!((pt.setup_processing)(processor,&ProcessSetup { process_mode: 0, symbolic_sample_size:SAMPLE64, max_samples_per_block:2048, sample_rate:rate as f64 }),OK);
            let mut playback=Self { component,processor,event:0,position:0,left:vec![0.;2048],right:vec![0.;2048],events:Events { table:&EVENTS_TABLE,events:Vec::with_capacity(32) },queues:std::array::from_fn(|i| Queue { table:&QUEUE_TABLE,id:parameters::IDS[i],at:0,value:scenario.parameters[i] }) };
            let mut changes=Changes { table:&CHANGES_TABLE,count:parameters::COUNT as i32,queues:std::array::from_fn(|i| ptr::from_mut(&mut playback.queues[i]).cast()) };
            let mut data:ProcessData=std::mem::zeroed();data.symbolic_sample_size=SAMPLE64;data.input_parameter_changes=ptr::from_mut(&mut changes).cast();
            assert_eq!((pt.process)(processor,&mut data),OK);
            assert_eq!((table.activate_bus)(component,AUDIO,OUTPUT,0,1),OK);assert_eq!((table.activate_bus)(component,EVENT,INPUT,0,1),OK);
            assert_eq!((table.set_active)(component,1),OK);assert_eq!((pt.set_processing)(processor,1),OK);
            playback
        }
    }
    fn generate_samples(&mut self, scenario: &Scenario, block: usize, output: &mut [[f64;2]]) {
        unsafe {
            let pt=&**self.processor.cast::<*const ProcessorVTable>();
            for chunk in output.chunks_mut(block) {
                let n=chunk.len();let end=self.position+n;self.events.events.clear();
                while let Some(e)=scenario.events.get(self.event) {
                    if e.at>=end { break; }
                    assert!(e.at>=self.position);
                    let mut event:abi::Event=std::mem::zeroed();event.sample_offset=(e.at-self.position) as i32;event.event_type=if e.on {0} else {1};
                    if e.on { event.payload.note_on=NoteOnEvent { channel:e.note.channel,pitch:e.note.pitch,tuning:0.,velocity:e.velocity,length:0,note_id:e.note.id }; }
                    else { event.payload.note_off=NoteOffEvent { channel:e.note.channel,pitch:e.note.pitch,velocity:0.,note_id:e.note.id,tuning:0. }; }
                    self.events.events.push(event);self.event+=1;
                }
                let mut changes=Changes { table:&CHANGES_TABLE,count:0,queues:[ptr::null_mut();parameters::COUNT] };
                if let Some(i)=scenario.parameter {
                    self.queues[i].at=(n-1) as i32;self.queues[i].value=scenario.automation[end-1];changes.count=1;changes.queues[0]=ptr::from_mut(&mut self.queues[i]).cast();
                }
                let mut channels=[self.left.as_mut_ptr().cast(),self.right.as_mut_ptr().cast()];
                let mut bus=AudioBusBuffers { num_channels:2,silence_flags:0,channel_buffers:channels.as_mut_ptr() };
                let mut data:ProcessData=std::mem::zeroed();data.symbolic_sample_size=SAMPLE64;data.num_samples=n as i32;data.num_outputs=1;data.outputs=&mut bus;
                if changes.count>0 {data.input_parameter_changes=ptr::from_mut(&mut changes).cast();}
                if !self.events.events.is_empty() {data.input_events=ptr::from_mut(&mut self.events).cast();}
                assert_eq!((pt.process)(self.processor,&mut data),OK);
                for (i,sample) in chunk.iter_mut().enumerate() {*sample=[self.left[i],self.right[i]];}
                self.position=end;
            }
        }
        black_box(output);
    }
}
impl Drop for Playback {
    fn drop(&mut self) {
        unsafe {
            let p=&**self.processor.cast::<*const ProcessorVTable>();let c=&**self.component.cast::<*const ComponentVTable>();
            assert_eq!((p.set_processing)(self.processor,0),OK);assert_eq!((c.set_active)(self.component,0),OK);assert_eq!((c.terminate)(self.component),OK);
            (p.unknown.release)(self.processor);(c.unknown.release)(self.component);
        }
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
