#![allow(dead_code)]
#[path="<experiment>/snapshots/c23-delay-feedback/src/phaser.rs"] mod baseline;
#[path="<experiment>/effects-c23-phaser-windows-exp/src/phaser.rs"] mod candidate;
#[path="<experiment>/snapshots/c23-delay-feedback/src/eq.rs"] mod eq;
#[path="<experiment>/snapshots/c23-delay-feedback/src/float_mode.rs"] mod float_mode;
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();
 println!("rate,amplitude,eq,frames,output_peak,peak_f64,rms_f64,peak_f32,rms_f32,over_limit_samples");
 for rate in [44100.,48000.,96000.,192000.] {for amplitude in [1.,100000.] {for equalize in [false,true] {
 let mut p=baseline::PhaserParameters{center_hz:1000.,depth_cents:2400.,rate_hz:0.5,feedback:0.95,mix:1.};
 let cv=|p:baseline::PhaserParameters|candidate::PhaserParameters{center_hz:p.center_hz,depth_cents:p.depth_cents,rate_hz:p.rate_hz,feedback:p.feedback,mix:p.mix};
 let mut a=baseline::Phaser::new(p);let mut b=candidate::Phaser::new(cv(p));assert!(a.prepare(rate));assert!(b.prepare(rate));
 let e=eq::EqParameters{enabled:equalize,frequencies_hz:[20000.,0.13*rate/std::f64::consts::TAU,20.],gains_db:[18.;3],mid_q:10.};
 let mut ea=eq::Eq::new(rate,e);let mut eb=eq::Eq::new(rate,e);let master=if equalize{10_f64.powf(12./20.)}else{1.};
 let mut peak:f64=0.;let mut squared=0.;let mut peak32:f64=0.;let mut squared32=0.;let mut output:f64=0.;let mut over=0;
 for n in 0..200000 {
 if n%40001==0{a.reset();b.reset();ea.reset();eb.reset();}
 if n%97==0{let t=n/97;p.center_hz=100.+(t%391)as f64*10.;p.depth_cents=(t%241)as f64*10.;p.rate_hz=0.05+(t%100)as f64*0.05;p.feedback=if t%2==0{0.95}else{-0.95};p.mix=(t%101)as f64*0.01;a.set_parameters(p);b.set_parameters(cv(p));}
 let x=[(n as f64*0.13).sin()*amplitude,(n as f64*0.73).cos()*amplitude*0.3];
 for(x,y)in ea.process_sample(a.process_sample(x)).into_iter().zip(eb.process_sample(b.process_sample(x))){let x=x*master;let y=y*master;assert!(x.is_finite()&&y.is_finite());output=output.max(x.abs());let d=(x-y).abs();peak=peak.max(d);squared+=d*d;let d=((x as f32)as f64-(y as f32)as f64).abs();peak32=peak32.max(d);squared32+=d*d;over+=usize::from(d>1e-4);}
 }
 println!("{rate},{amplitude},{equalize},200000,{output:.17e},{peak:.17e},{:.17e},{peak32:.17e},{:.17e},{over}",(squared/400000.).sqrt(),(squared32/400000.).sqrt());
 }}}
}
