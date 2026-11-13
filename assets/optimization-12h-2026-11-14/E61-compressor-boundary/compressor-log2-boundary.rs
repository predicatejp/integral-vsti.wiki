#![allow(dead_code)]
#[path="<experiment>/snapshots/c23-delay-feedback/src/compressor.rs"] mod baseline;
#[path="<experiment>/effects-c23-compressor-linux-log2/src/compressor.rs"] mod candidate;
#[path="<experiment>/snapshots/c23-delay-feedback/src/float_mode.rs"] mod float_mode;
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();let mut count=0;let mut peak:f64=0.;
 println!("normalized_threshold,threshold_db,input,lower_gain,knee_db,before,after,absolute_error");
 for n in 0..=100000 {let normalized=std::hint::black_box(n as f64/100000.);let threshold=normalized*60.-60.;let lower=10_f64.powf(threshold/20.);
 for step in 1..=4 {let input=std::hint::black_box(f64::from_bits(lower.to_bits()+step));
 let p=baseline::CompressorParameters{threshold_db:threshold,ratio:4.,attack_ms:0.,release_ms:0.,knee_db:1e-200,makeup_db:0.,mix:1.};
 let q=candidate::CompressorParameters{threshold_db:threshold,ratio:4.,attack_ms:0.,release_ms:0.,knee_db:1e-200,makeup_db:0.,mix:1.};
 let x=baseline::Compressor::new(p).process_sample([input;2])[0];let y=candidate::Compressor::new(q).process_sample([input;2])[0];let error=(x-y).abs();peak=peak.max(error);
 if error>1e-4 {if count<20 {println!("{normalized:.17e},{threshold:.17e},{input:.17e},{lower:.17e},1e-200,{x:.17e},{y:.17e},{error:.17e}");}count+=1;}
 }}
 eprintln!("tested=400004 over_limit={count} peak={peak:.17e}");
}
