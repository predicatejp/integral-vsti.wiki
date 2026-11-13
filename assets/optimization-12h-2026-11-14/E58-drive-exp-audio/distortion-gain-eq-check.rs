#![allow(dead_code)]
#[path="<experiment>/snapshots/c23-delay-feedback/src/distortion.rs"] mod distortion;
#[path="<experiment>/snapshots/c23-delay-feedback/src/eq.rs"] mod eq;
use distortion::{Distortion,DistortionParameters,ClipperType};
fn main(){
 println!("method,rate,eq_shape,frames,output_peak,peak_f64,rms_f64,peak_f32,rms_f32,over_limit_samples");
 for exp in [false,true] {for rate in [44100.,48000.,96000.,192000.] {for shape in 0..3 {
 let frequency=0.019*rate/std::f64::consts::TAU;
 let p=eq::EqParameters{enabled:true,frequencies_hz:match shape {0=>[250.,1000.,4000.],1=>[20000.,frequency,20.],_=>[frequency;3]},gains_db:[18.;3],mid_q:10.};
 let mut a=Distortion::new();let mut b=Distortion::new();let mut ea=eq::Eq::new(rate,p);let mut eb=eq::Eq::new(rate,p);
 let mut peak:f64=0.;let mut energy=0.;let mut peak32:f64=0.;let mut energy32=0.;let mut output:f64=0.;let mut over=0;
 let master=10_f64.powf(12./20.);
 for n in 0..200000 {
 if n%40001==0 {a.reset();b.reset();ea.reset();eb.reset();}
 let db=48.*(n%2001) as f64/2000.;let g0=10_f64.powf(db/20.);let g1=if exp {(db*(std::f64::consts::LN_10/20.)).exp()} else {(db*(std::f64::consts::LOG2_10/20.)).exp2()};
 let left=0.5*(n as f64*0.019).sin();let right=if n%97<48 {left} else {0.5*(n as f64*0.137).cos()};
 let p=|gain|DistortionParameters{clipper:ClipperType::Soft,gain,mix:1.};
 let ya=ea.process_sample(a.process_sample([left,right],&p(g0)));let yb=eb.process_sample(b.process_sample([left,right],&p(g1)));
 for (x,y) in ya.into_iter().zip(yb) {let x=x*master;let y=y*master;assert!(x.is_finite()&&y.is_finite());output=output.max(x.abs());let e=(x-y).abs();peak=peak.max(e);energy+=e*e;let d=((x as f32) as f64-(y as f32) as f64).abs();peak32=peak32.max(d);energy32+=d*d;over+=usize::from(d>1e-4);}
 }
 println!("{},{rate},{shape},200000,{output:.17e},{peak:.17e},{:.17e},{peak32:.17e},{:.17e},{over}",if exp {"exp"}else{"exp2"},(energy/400000.).sqrt(),(energy32/400000.).sqrt());
 }}}
}
