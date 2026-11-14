#![allow(dead_code)]
#[path="effects/src/eq.rs"] mod before;
#[path="effects-eq-simd/src/eq.rs"] mod after;
#[path="baseline/src/limiter.rs"] mod limiter;
#[path="baseline/src/float_mode.rs"] mod float_mode;
#[path="baseline/src/compressor.rs"] mod compressor;
use std::f64::consts::TAU;
fn convert(p:before::EqParameters)->after::EqParameters {after::EqParameters {enabled:p.enabled,frequencies_hz:p.frequencies_hz,gains_db:p.gains_db,mid_q:p.mid_q}}
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();
 println!("rate,pattern,amplitude,limiter,frames,reference_peak,peak64,rms64,peak32,rms32,nonfinite");
 for rate in [44100.,48000.,96000.,192000.] {for pattern in 0..5 {for amplitude in [100000.] {for enabled in [false,true] {
  let mut p=before::EqParameters {enabled:true,frequencies_hz:[250.,1000.,4000.],gains_db:[18.;3],mid_q:10.};
  if pattern==1 {p.frequencies_hz=[20000.;3];} else if pattern==4 {p.frequencies_hz=[20.;3];}
  let mut pre:[compressor::Compressor;3]=std::array::from_fn(|_| {let mut c=compressor::Compressor::new(compressor::CompressorParameters {threshold_db:0.,ratio:1.,attack_ms:0.,release_ms:0.,knee_db:0.,makeup_db:24.,mix:1.});assert!(c.prepare(rate));c});
  let mut a=before::Eq::new(rate,p);let mut b=after::Eq::new(rate,convert(p));let mut la=limiter::Limiter::new();let mut lb=limiter::Limiter::new();assert!(la.prepare(rate)&&lb.prepare(rate));la.set_enabled(enabled);lb.set_enabled(enabled);
  let frames=(rate*2.) as usize;let mut reference_peak:f64=0.;let mut peak64:f64=0.;let mut square64=0.;let mut peak32:f64=0.;let mut square32=0.;let mut nonfinite=0;
  for n in 0..frames {
   if pattern==2 && n%29==0 {let high=(n/29)%2==0;p.frequencies_hz=if high{[20000.;3]}else{[20.;3]};p.gains_db=if high{[18.;3]}else{[-18.;3]};p.mid_q=if high{10.}else{0.1};a.set_parameters(p);b.set_parameters(convert(p));}
   if pattern==3 {let t=(n%12347) as f64/12346.;p.frequencies_hz[1]=20.*1000_f64.powf(t);a.set_parameters(p);b.set_parameters(convert(p));}
   let t=n as f64/rate;let x=if pattern==4 {if n%100003==0{[amplitude,-amplitude]}else{[0.;2]}} else {[((TAU*997.*t).sin()+0.3*(TAU*3751.*t).sin())*amplitude,0.7*(TAU*1601.*t).sin()*amplitude]};
   let x=pre.iter_mut().fold(x, |x,c| c.process_sample(x));
   for (reference,test) in la.process_sample(a.process_sample(x)).into_iter().zip(lb.process_sample(b.process_sample(x))){
    let (reference,test)=(reference*10.0_f64.powf(12.0/20.0),test*10.0_f64.powf(12.0/20.0));
    if !(reference.is_finite()&&test.is_finite()){nonfinite+=1;continue;}
    reference_peak=reference_peak.max(reference.abs());let e=(reference-test).abs();peak64=peak64.max(e);square64+=e*e;let e=(f64::from(reference as f32)-f64::from(test as f32)).abs();peak32=peak32.max(e);square32+=e*e;
   }
  }
  println!("{rate},{pattern},{amplitude},{enabled},{frames},{reference_peak:e},{peak64:e},{:e},{peak32:e},{:e},{nonfinite}",(square64/(2*frames) as f64).sqrt(),(square32/(2*frames) as f64).sqrt());
 }}}}
}
