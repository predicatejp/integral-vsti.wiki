#![allow(dead_code)]
#[path = "../src/distortion.rs"] mod distortion;
use distortion::{Distortion,DistortionParameters,ClipperType};
use std::{hint::black_box,time::{Instant,Duration}};
fn generate_samples(d:&mut Distortion,p:&DistortionParameters,input:&[[f64;2]],output:&mut[[f64;2]]){
 for (x,y) in input.iter().zip(output.iter_mut()){*y=black_box(d.process_sample(black_box(*x),black_box(p)));}
}
fn fingerprint(samples: &[[f64; 2]]) -> (u64, f64, f64) {
    let mut hash = 0xcbf29ce484222325_u64;
    let mut peak = 0.0_f64;
    let mut sum = 0.;
    for &x in samples.iter().flatten() {
        assert!(x.is_finite(), "nonfinite audio");
        hash = (hash ^ x.to_bits()).wrapping_mul(0x100000001b3);
        peak = peak.max(x.abs());
        sum += x * x;
    }
    (hash, peak, (sum / (samples.len() * 2) as f64).sqrt())
}

fn main(){
 let args:Vec<_>=std::env::args().collect();
 let cases=[("hard-linear",ClipperType::Hard,true,440.,0.),("soft-mono",ClipperType::Soft,true,65.,12.),("soft-stereo",ClipperType::Soft,false,65.,12.),("hard-mono",ClipperType::Hard,true,440.,24.),("hard-stereo",ClipperType::Hard,false,440.,24.),("soft-fast-drive",ClipperType::Soft,false,2351.,48.),("hard-fast-drive",ClipperType::Hard,false,2351.,48.)];
 if args[1]=="--list" {for (name,_,_,_,_) in cases{println!("{name}");}return;}
 let rate:usize=args[1].parse().unwrap();let seconds:usize=args[3].parse().unwrap();let burn:u64=args[5].parse().unwrap();
 let &(name,clipper,mono,frequency,db)=cases.iter().find(|c|c.0==args[4]).unwrap();
 let p=DistortionParameters{clipper,gain:10.0_f64.powf(db/20.),mix:1.};
 let input:Vec<_>=(0..rate*seconds).map(|i|{let t=i as f64/rate as f64;let l=(t*frequency*std::f64::consts::TAU).sin();[l,if mono{l}else{(t*frequency*1.27*std::f64::consts::TAU+0.31).sin()}]}).collect();
 let mut output=vec![[0.;2];input.len()];let mut warm=vec![[0.;2];2*rate];
 let start=Instant::now();let mut cycles=0;
 let mut d=loop{let mut d=Distortion::new();generate_samples(&mut d,&p,&input[..warm.len()],&mut warm);if cycles>0 && start.elapsed()>=Duration::from_millis(burn){break d;}generate_samples(&mut d,&p,&input,&mut output);cycles+=1;};
 let burn_in_ns=start.elapsed().as_nanos();let start=Instant::now();generate_samples(&mut d,&p,&input,&mut output);let measurement_ns=start.elapsed().as_nanos();
 let (hash,peak,rms)=fingerprint(&output);let ns=measurement_ns as f64/input.len() as f64;
 println!("case,ns,burn_in_ns,burn_in_cycles,measurement_ns,fingerprint,peak,rms");
 println!("{name},{ns:.6},{burn_in_ns},{cycles},{measurement_ns},{hash:016x},{peak:.12},{rms:.12}");
}
