// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
//! 通常の演奏・音色・オートメーションを固定した性能回帰スイート。
#![allow(dead_code)] // ABI・保存処理など、計測対象以外の既存定義も読み込む。
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/abi.rs"]
mod abi;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/delay.rs"]
mod delay;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/distortion.rs"]
mod distortion;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/envelope.rs"]
mod envelope;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/filter.rs"]
mod filter;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/float_mode.rs"]
mod float_mode;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/oscillator.rs"]
mod oscillator;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/parameters.rs"]
mod parameters;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/random.rs"]
mod random;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/synth.rs"]
mod synth;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/voice.rs"]
mod voice;
#[path = "@EXPERIMENT_ROOT@/round1/source/delay/src/volume.rs"]
mod volume;

use std::time::{Duration,Instant};
fn main() {
    let args: Vec<String> = std::env::args().collect();
    let modes: &[&str] = &["off", "free", "sync"];
    if args.get(1).is_some_and(|s| s=="--list") { for mode in modes { println!("{mode}"); } return; }
    assert_eq!(args.len(),4,"usage: unit MODE BURN_MS INPUT_F64");
    let mode = &args[1];
    assert!(modes.contains(&mode.as_str()));
    let burn_ms: u64 = args[2].parse().unwrap();
    assert!(burn_ms>=10);
    let bytes = std::fs::read(&args[3]).unwrap();
    assert_eq!(bytes.len()%16,0);
    let input: Vec<[f64;2]> = bytes.chunks_exact(16).map(|b| [f64::from_le_bytes(b[..8].try_into().unwrap()), f64::from_le_bytes(b[8..].try_into().unwrap())]).collect();
    assert_eq!(input.len(), 48000*6);
    assert!(input.iter().flatten().all(|x| x.is_finite()));
    let mut values=parameters::defaults();
for (i,v) in [(34, 1.0), (35, 250.0), (36, 2.0), (37, 35.0), (38, 25.0), (39, 0.0)] { values[i]=parameters::to_normalized(i,v); }
    if mode=="off" { values[34]=0.0; }
if mode=="sync" { values[34]=1.0; }

    let p=delay::DelayParameters { mode: parameters::to_plain(34,values[34]) as u32, time_ms:parameters::to_plain(35,values[35]), division:parameters::to_plain(36,values[36]) as usize, feedback:parameters::to_plain(37,values[37])/100.0, mix:parameters::to_plain(38,values[38])/100.0, ping_pong:parameters::to_plain(39,values[39])!=0.0 };
    let mut effect=delay::Delay::new();
    assert!(effect.prepare(48000.0));effect.set_parameters(p);
    let warm=48000*2;
    let mut warm_output=vec![[0.0;2];warm];
    let mut output=vec![[0.0;2];48000*4];
    let begin=Instant::now();
    let mut cycles=0;
    loop {
        effect.reset();
        for (src,dst) in input[..warm].chunks(256).zip(warm_output.chunks_mut(256)) {
            let _mode=float_mode::FloatMode::flush_subnormals();
            let effect=std::hint::black_box(&mut effect);
            let src=std::hint::black_box(src);
            for (input,out) in src.iter().zip(dst) { *out=effect.process_sample(*input); }
        }
        std::hint::black_box(&warm_output);
        if cycles>0 && begin.elapsed()>=Duration::from_millis(burn_ms) { break; }
        for (src,dst) in input[warm..].chunks(256).zip(output.chunks_mut(256)) {
            let _mode=float_mode::FloatMode::flush_subnormals();
            let effect=std::hint::black_box(&mut effect);
            let src=std::hint::black_box(src);
            for (input,out) in src.iter().zip(dst) { *out=effect.process_sample(*input); }
        }
        std::hint::black_box(&output);
        cycles+=1;
    }
    let burn_ns=begin.elapsed().as_nanos();
    let start=Instant::now();
    for (src,dst) in input[warm..].chunks(256).zip(output.chunks_mut(256)) {
        let _mode=float_mode::FloatMode::flush_subnormals();
        let effect=std::hint::black_box(&mut effect);
        let src=std::hint::black_box(src);
        for (input,out) in src.iter().zip(dst) { *out=effect.process_sample(*input); }
    }
    std::hint::black_box(&output);
    std::hint::black_box(&mut effect);
    let elapsed=start.elapsed().as_nanos();
    if let Ok(path) = std::env::var("RAW_OUTPUT") {
        let mut raw=Vec::with_capacity(input.len()*16);
        for frame in warm_output.iter().chain(&output) { for x in frame { raw.extend(x.to_le_bytes()); } }
        std::fs::write(path,raw).unwrap();
    }
    let mut peak=0.0_f64; let mut sum=0.0_f64; let mut hash=0xcbf29ce484222325_u64;
    for frame in &output { for x in frame { assert!(x.is_finite()); peak=peak.max(x.abs());sum+=x*x;hash=(hash^x.to_bits()).wrapping_mul(0x100000001b3); } }
    let rms=(sum/(output.len()*2) as f64).sqrt();
    println!("case,ns,burn_in_ns,burn_in_cycles,measurement_ns,fingerprint,peak,rms");
    println!("{mode},{:.6},{burn_ns},{cycles},{elapsed},{hash:016x},{peak:.12},{rms:.12}",elapsed as f64/output.len() as f64);
}
