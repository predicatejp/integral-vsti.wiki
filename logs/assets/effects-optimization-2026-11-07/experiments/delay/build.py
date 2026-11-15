from pathlib import Path
import subprocess
R=Path(__file__).resolve().parent
ROOT=R.parent.parent
# Expensive input and parameter curves are prepared before all timed regions.
SOURCE=r'''// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
#[path="DELAY_SOURCE"] mod delay;
#[path="FLOAT_SOURCE"] mod float_mode;
use std::{time::{Instant,Duration},hint::black_box};
use delay::{Delay,DelayParameters};
fn run_samples(effect:&mut Delay, input:&[[f64;2]], params:&[(DelayParameters,f64,bool)], output:&mut [[f64;2]]) {
 for ((x,out),(p,bpm,reset)) in input.chunks(64).zip(output.chunks_mut(64)).zip(params) {
  let _mode=float_mode::FloatMode::flush_subnormals();
  effect.set_parameters(*p);effect.set_tempo(*bpm);if *reset {effect.reset();}
  for (x,y) in x.iter().zip(out) {*y=effect.process_sample(*x);}
 }
}
fn main(){
 let args:Vec<_>=std::env::args().collect();let mode=&args[1];let rate:usize=args[2].parse().unwrap();let seconds:usize=args[3].parse().unwrap();let burn:u64=args[4].parse().unwrap();
 let length=(seconds+2)*rate;let mut rng=0x1234_5678_9abc_def0_u64;
 let input:Vec<_>=(0..length).map(|n|{rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;let noise=(rng>>11) as f64*(1.0/9007199254740992.0)-0.5;
  if mode=="silence" || (mode=="tail"&&n>rate) {[0.0;2]} else {let t=n as f64/rate as f64;[0.2*(t*1234.567).sin()+0.05*noise,0.17*(t*2543.21).sin()-0.04*noise]}
 }).collect();
 let params:Vec<_>=(0..length).step_by(64).map(|n|{
  let phase=(n as f64/rate as f64/4.0).fract();let tri=1.0-(2.0*phase-1.0).abs();let mut p=DelayParameters{mode:1,time_ms:333.333,division:2,feedback:0.35,mix:0.5,ping_pong:false};let mut bpm=120.0;let mut reset=false;
  match mode.as_str(){
   "off"=>p.mode=0,"short"=>{p.time_ms=1.0;p.feedback=0.95;p.ping_pong=true;},"sync"=>p.mode=2,
   "tempo"=>{p.mode=2;bpm=80.0+80.0*tri;},"time"=>p.time_ms=1.0+7999.0*tri,
   "feedback"=>{p.feedback=0.95*tri;p.mix=tri;},"toggle"=>{p.mode=if (n/rate)%2==0 {0}else{2};p.ping_pong=(n/(rate/4))%2!=0;},
   "reset"=>reset=(n/64)%997==0,"tail"=>{p.feedback=0.95;p.mix=1.0;},"fixed"|"silence"=>(),_=>panic!("unknown case")
  }(p,bpm,reset)
 }).collect();
 let warm=2*rate;let warm=warm-warm%64;let mut output=vec![[0.0;2];length];let mut effect=Delay::new();assert!(effect.prepare(rate as f64));
 let start=Instant::now();let mut cycles=0;
 loop {effect.reset();run_samples(&mut effect,&input[..warm],&params[..warm/64],&mut output[..warm]);
  if cycles>0&&start.elapsed()>=Duration::from_millis(burn){break;}
  run_samples(&mut effect,&input[warm..],&params[warm/64..],&mut output[warm..]);black_box(&output);cycles+=1;
 }
 let burn_ns=start.elapsed().as_nanos();let start=Instant::now();run_samples(&mut effect,&input[warm..],&params[warm/64..],&mut output[warm..]);black_box(&output);let elapsed=start.elapsed().as_nanos();
 let mut hash=0xcbf29ce484222325_u64;let mut peak=0.0_f64;let mut sum=0.0;
 for frame in &output[warm..] {for x in frame{assert!(x.is_finite());peak=peak.max(x.abs());sum+=x*x;hash=(hash^x.to_bits()).wrapping_mul(0x100000001b3);}}
 if let Ok(path)=std::env::var("RAW_OUTPUT"){let bytes:Vec<_>=output.iter().flat_map(|f|f.iter().flat_map(|x|x.to_le_bytes())).collect();std::fs::write(path,bytes).unwrap();}
 println!("case,ns,burn_in_ns,burn_in_cycles,measurement_ns,fingerprint,peak,rms");println!("{mode},{:.6},{burn_ns},{cycles},{elapsed},{hash:016x},{peak:.12},{:.12}",elapsed as f64/(length-warm) as f64,(sum/((length-warm)*2) as f64).sqrt());
}
'''
for variant in ['baseline','tap-cache','fade-scale','combined']:
 path=R/variant/'unit.rs';path.write_text(SOURCE.replace('DELAY_SOURCE',str(R/variant/'delay.rs')).replace('FLOAT_SOURCE',str(ROOT/'before/delay/src/float_mode.rs')))
 subprocess.run(['rustc','--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(path),'-o',str(R/variant/'unit')],check=True)
