#![allow(dead_code)]
#[path="<experiment>/snapshots/c23-delay-feedback/src/distortion.rs"] mod distortion;
use distortion::{Distortion,DistortionParameters,ClipperType};
fn main() {
 println!("clipper,amplitude,pattern,frames,peak,rms,coefficient_peak");
 for soft in [false,true] {for amplitude in [0.,1e-10,1e-5,0.01,0.5,1.,10.,1000.,100000.] {for pattern in 0..8 {
 let mut a=Distortion::new();let mut b=Distortion::new();let mut peak:f64=0.;let mut energy=0.;let mut gain_peak:f64=0.;let mut random=1u64;
 for n in 0..20000 {
 if n%4001==0 {a.reset();b.reset();}
 let db=match pattern {0=>0.,1=>48.,2=>6.,3=>48.*(n%2001) as f64/2000.,_=>24.+24.*(n as f64*0.0037).sin()};
 let g0=10_f64.powf(db/20.);let g1=(db*(std::f64::consts::LN_10/20.)).exp();gain_peak=gain_peak.max((g0-g1).abs());
 random=random.wrapping_mul(6364136223846793005).wrapping_add(1);
 let random=((random>>11) as f64*(1.0/(1u64<<53) as f64))*2.-1.;
 let left=amplitude*match pattern {0..=3=>(n as f64*0.019).sin(),4=>1.+(n%19) as f64*1e-10,5=>if n%997==0 {1.} else {0.},6=>random,_=>if n%4<2 {1.} else {-1.}};
 let right=if n%97<48 {left} else {amplitude*(n as f64*0.137).cos()};
 let p=|gain|DistortionParameters{clipper:if soft {ClipperType::Soft} else {ClipperType::Hard},gain,mix:1.};
 for (x,y) in a.process_sample([left,right],&p(g0)).into_iter().zip(b.process_sample([left,right],&p(g1))) {assert!(x.is_finite()&&y.is_finite());let e=(x-y).abs();peak=peak.max(e);energy+=e*e;}
 }
 assert!(peak<=1e-4,"soft={soft}, amp={amplitude}, pattern={pattern}, peak={peak}");
 println!("{},{amplitude},{pattern},20000,{peak:.17e},{:.17e},{gain_peak:.17e}",if soft {"Soft"} else {"Hard"},(energy/40000.).sqrt());
 }}}
}
