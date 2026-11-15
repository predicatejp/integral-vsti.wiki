#![allow(dead_code)]
#[path = "before/src/chorus.rs"] mod baseline;
#[path = "after/src/chorus.rs"] mod candidate;
use std::{hint::black_box,time::{Duration,Instant}};
macro_rules! run {
 ($module:ident,$mode:expr) => {{
  let mut p=$module::ChorusParameters{time_ms:20.,depth_ms:2.,rate_hz:0.7,detune:0.01,feedback:0.35,mix:0.5};
  let mut effect=$module::Chorus::new(p);assert!(effect.prepare(48000.));
  let mut cycle=||{
   for n in 0..2000000u32 {
    match $mode {"depth"=>p.depth_ms=2.+f64::from(n&1),"mix"=>p.mix=0.2+0.3*f64::from(n&1),_=>{}}
    black_box(&mut effect).set_parameters(black_box(p));
   }
  };
  let warm=Instant::now();while warm.elapsed()<Duration::from_millis(10){cycle();}
  let start=Instant::now();cycle();let ns=start.elapsed().as_nanos() as f64/2000000.;black_box(effect);println!("{ns:.9}");
 }};
}
fn main(){let args:Vec<_>=std::env::args().collect();let mode=args[2].as_str();if args[1]=="before"{run!(baseline,mode)}else{run!(candidate,mode)}}
