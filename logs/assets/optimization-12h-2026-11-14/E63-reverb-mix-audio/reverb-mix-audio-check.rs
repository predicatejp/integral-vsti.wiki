#![allow(dead_code)]
#[path="<experiment>/snapshots/c23-delay-feedback/src/reverb.rs"] mod baseline;
#[path="<experiment>/effects-c23-reverb-mix/src/reverb.rs"] mod candidate;
#[path="<experiment>/snapshots/c23-delay-feedback/src/eq.rs"] mod eq;
#[path="<experiment>/snapshots/c23-delay-feedback/src/float_mode.rs"] mod float_mode;
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();
 let rate:f64=std::env::args().nth(1).unwrap().parse().unwrap();
 println!("rate,amplitude,mix_pattern,eq,frames,output_peak,peak_f64,rms_f64,peak_f32,rms_f32,over_limit_samples,bit_differences");
 for amplitude in [1.,100000.] {for pattern in 0..4 {for equalize in [false,true] {
 let size=1.;let damping=6000.;
 let p=baseline::ReverbParameters{decay_seconds:10.,damping_hz:damping,size,mix:1.};
 let q=candidate::ReverbParameters{decay_seconds:10.,damping_hz:damping,size,mix:1.};
 let mut a=baseline::Reverb::new(p);let mut b=candidate::Reverb::new(q);assert!(a.prepare(rate));assert!(b.prepare(rate));
 let e=eq::EqParameters{enabled:equalize,frequencies_hz:[20000.,300.,20.],gains_db:[18.;3],mid_q:10.};
 let mut ea=eq::Eq::new(rate,e);let mut eb=eq::Eq::new(rate,e);let master=if equalize{10_f64.powf(12./20.)}else{1.};
 let mut peak:f64=0.;let mut squared=0.;let mut peak32:f64=0.;let mut squared32=0.;let mut output:f64=0.;let mut over=0;let mut bit_differences=0;
 let frames=(rate*20.)as usize;
 for n in 0..frames {
 let mix=match pattern{0=>0.,1=>1.,2=>0.37,_=>(n%2001)as f64/2000.};a.set_mix(mix);b.set_mix(mix);
 let input=if n==0 {[amplitude,-amplitude]}else if n<(rate*0.5)as usize {let t=n as f64/rate;[amplitude*(std::f64::consts::TAU*300.*t).sin(),amplitude*(std::f64::consts::TAU*913.*t).sin()*0.3]}else{[0.;2]};
 for(x,y)in ea.process_sample(a.process_sample(input)).into_iter().zip(eb.process_sample(b.process_sample(input))){let x=x*master;let y=y*master;assert!(x.is_finite()&&y.is_finite());output=output.max(x.abs());bit_differences+=usize::from(x.to_bits()!=y.to_bits());let d=(x-y).abs();peak=peak.max(d);squared+=d*d;let d=((x as f32)as f64-(y as f32)as f64).abs();peak32=peak32.max(d);squared32+=d*d;over+=usize::from(d>1e-4);}
 }
 println!("{rate},{amplitude},{pattern},{equalize},{frames},{output:.17e},{peak:.17e},{:.17e},{peak32:.17e},{:.17e},{over},{bit_differences}",(squared/(frames*2)as f64).sqrt(),(squared32/(frames*2)as f64).sqrt());
 }}}
}
