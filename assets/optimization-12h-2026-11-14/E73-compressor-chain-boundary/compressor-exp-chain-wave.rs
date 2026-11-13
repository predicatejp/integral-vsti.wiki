#![allow(dead_code)]
#[path="<experiment>/snapshots/c23-delay-feedback/src/compressor.rs"] mod before;
#[path="<experiment>/effects-c23-compressor-windows-exp/src/compressor.rs"] mod after;
#[path="<experiment>/snapshots/c23-delay-feedback/src/float_mode.rs"] mod float_mode;
fn convert(p:before::CompressorParameters)->after::CompressorParameters{after::CompressorParameters{threshold_db:p.threshold_db,ratio:p.ratio,attack_ms:p.attack_ms,release_ms:p.release_ms,knee_db:p.knee_db,makeup_db:p.makeup_db,mix:p.mix}}
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();
 let p=before::CompressorParameters{threshold_db:std::hint::black_box(5.50000000000000033e-4)*60.-60.,ratio:4.,attack_ms:0.,release_ms:0.,knee_db:0.,makeup_db:0.,mix:1.};
 let q=before::CompressorParameters{threshold_db:std::hint::black_box(2.90172604559971736e-1)*60.-60.,knee_db:(std::hint::black_box(1e-200)/24.)*24.,..p};
 let mut a1=before::Compressor::new(p);let mut a2=before::Compressor::new(q);let mut b1=after::Compressor::new(convert(p));let mut b2=after::Compressor::new(convert(q));
 println!("sample,input,up_before,up_after,before,after,error");let mut peak=0f64;let mut sum=0.;
 for n in 0..128{
  let input=if(16..112).contains(&n){3.}else{0.};let a=a1.process_sample([input;2])[0];let b=b1.process_sample([input;2])[0];let x=a2.process_sample([a;2])[0];let y=b2.process_sample([b;2])[0];let error=y-x;peak=peak.max(error.abs());sum+=error*error;
  println!("{n},{input:.17e},{a:.17e},{b:.17e},{x:.17e},{y:.17e},{error:.17e}");
 }
 eprintln!("frames=128 peak={peak:.17e} rms={:.17e}",(sum/128.).sqrt());
}
