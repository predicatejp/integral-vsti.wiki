// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
//! 通常の演奏・音色・オートメーションを固定した性能回帰スイート。
#![allow(dead_code)] // ABI・保存処理など、計測対象以外の既存定義も読み込む。
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/abi.rs"]
mod abi;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/distortion.rs"]
mod distortion;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/reverb.rs"]
mod reverb;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/envelope.rs"]
mod envelope;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/filter.rs"]
mod filter;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/float_mode.rs"]
mod float_mode;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/oscillator.rs"]
mod oscillator;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/parameters.rs"]
mod parameters;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/random.rs"]
mod random;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/synth.rs"]
mod synth;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/voice.rs"]
mod voice;
#[path = "@EXPERIMENT_ROOT@/before/reverb/src/volume.rs"]
mod volume;

#[path="@EXPERIMENT_ROOT@/experiments/reverb-eq/parameter-variants/reverb-exp2.rs"] mod optimized;
use std::{hint::black_box,time::{Duration,Instant}};
fn bench<F,T>(mut convert:F,burn:u64) where F:FnMut(&[f64;parameters::COUNT])->T {
    let mut values=parameters::defaults();
    let positions:Vec<_>=(0..192000).map(|n|0.2+0.6*n as f64/192000.).collect();
    let start=Instant::now();let mut cycles=0;
    while cycles==0 || start.elapsed()<Duration::from_millis(burn) {
        for &v in &positions {values[35]=v;black_box(convert(black_box(&values)));}cycles+=1;
    }
    let start=Instant::now();
    for &v in &positions {values[35]=v;black_box(convert(black_box(&values)));}
    let elapsed=start.elapsed().as_nanos();
    println!("parameters,48000,{:.9},{elapsed},{cycles}",elapsed as f64/positions.len() as f64);
}
fn main(){
    let args:Vec<_>=std::env::args().collect();
    match args[1].as_str(){
        "before"=>bench(parameters::reverb,args[2].parse().unwrap()),
        "after"=>bench(optimized::reverb,args[2].parse().unwrap()),
        "error"=>{
            let mut maximum=0_f64;let mut relative=0_f64;
            for i in 34..parameters::COUNT {for n in 0..=100000 {
                let value=n as f64/100000.;let a=parameters::to_plain(i,value);let b=optimized::to_plain(i,value);
                assert!(optimized::valid_plain(i,b),"{i} {value} {b}");
                maximum=maximum.max((a-b).abs());relative=relative.max(((a-b)/a).abs());
            }}
            println!("reverb,max_absolute={maximum:e},max_relative={relative:e}");
        },
        _=>panic!("usage: before|after BURN_MS; error")
    }
}
