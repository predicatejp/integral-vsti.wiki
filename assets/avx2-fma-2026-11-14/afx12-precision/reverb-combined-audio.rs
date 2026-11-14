#![allow(dead_code)]
#[path="baseline/src/reverb.rs"] mod before;
#[path="effects-reverb-combined/src/reverb.rs"] mod after;
#[path="baseline/src/float_mode.rs"] mod float_mode;
fn convert(p:before::ReverbParameters)->after::ReverbParameters {after::ReverbParameters{decay_seconds:p.decay_seconds,damping_hz:p.damping_hz,size:p.size,mix:p.mix}}
fn main(){let _mode=float_mode::FloatMode::flush_subnormals();println!("rate,size,damping,decay,frames,bit_mismatches,peak,rms,nonfinite");
for rate in [44100.,48000.,96000.,192000.] {for size in [0.5,1.,2.] {for damping in [500.,6000.,20000.] {for decay in [0.1,10.] {
let mut p=before::ReverbParameters{decay_seconds:decay,damping_hz:damping,size,mix:0.75};let mut a=before::Reverb::new(p);let mut b=after::Reverb::new(convert(p));assert!(a.prepare(rate)&&b.prepare(rate));let frames=rate as usize;let mut bits=0;let mut peak:f64=0.;let mut square=0.;let mut nonfinite=0;
for n in 0..frames {
 if n==frames/5 {a.reset();b.reset();} else if n==2*frames/5 {p.size=2.5-size;p.mix=1.;a.set_parameters(p);b.set_parameters(convert(p));} else if n==3*frames/5 {p.decay_seconds=10.1-decay;p.damping_hz=20500.-damping;p.mix=0.25;a.set_parameters(p);b.set_parameters(convert(p));} else if n==4*frames/5 {assert!(!a.prepare(f64::NAN)&&!b.prepare(f64::NAN));}
 let x=if n%997==0{[1.,-0.7]} else if n%7==0 {[0.;2]} else {let t=n as f64/rate;[(t*997.*std::f64::consts::TAU).sin(),0.7*(t*1601.*std::f64::consts::TAU).sin()]};
 for (old,new) in a.process_sample(x).into_iter().zip(b.process_sample(x)){bits+=usize::from(old.to_bits()!=new.to_bits());let d=(old-new).abs();peak=peak.max(d);square+=d*d;nonfinite+=usize::from(!old.is_finite()||!new.is_finite());}
}
println!("{rate},{size},{damping},{decay},{frames},{bits},{peak:e},{:e},{nonfinite}",(square/(2*frames)as f64).sqrt());
}}}}
let maxrate=(1_u32<<18)as f64*48000.0/(3917.0*2.0);let p=before::ReverbParameters{decay_seconds:10.,damping_hz:20000.,size:2.,mix:1.};let mut a=before::Reverb::new(p);let mut b=after::Reverb::new(convert(p));assert_eq!(a.prepare(maxrate),b.prepare(maxrate));assert_eq!(a.prepare(maxrate+1.),b.prepare(maxrate+1.));assert_eq!(a.prepare(44100.),b.prepare(44100.));for _ in 0..10000 {assert_eq!(a.process_sample([0.1,-0.2]).map(f64::to_bits),b.process_sample([0.1,-0.2]).map(f64::to_bits));}
}
