#![allow(dead_code)]
#[path="<experiment>/snapshots/c23-delay-feedback/src/compressor.rs"] mod before;
#[path="<experiment>/effects-c23-compressor-windows-exp/src/compressor.rs"] mod after;
#[path="<experiment>/snapshots/c23-delay-feedback/src/float_mode.rs"] mod float_mode;
fn convert(p:before::CompressorParameters)->after::CompressorParameters{after::CompressorParameters{threshold_db:p.threshold_db,ratio:p.ratio,attack_ms:p.attack_ms,release_ms:p.release_ms,knee_db:p.knee_db,makeup_db:p.makeup_db,mix:p.mix}}
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();
 let mut tested=[0usize;6];let mut failed=[0usize;6];let mut peak=[0f64;6];let mut up_different=0;let mut up_tested=0;
 println!("knee,up_threshold_normalized,input,down_threshold_normalized,down_threshold_db,up_before,up_after,before,after,absolute_error,up_before_bits,up_after_bits");
 for n in 0..=20000{
  let normalized=std::hint::black_box(n as f64/20000.);let threshold=normalized*60.-60.;
  let p=before::CompressorParameters{threshold_db:threshold,ratio:4.,attack_ms:0.,release_ms:0.,knee_db:0.,makeup_db:0.,mix:1.};
  for input in [0.1,0.3,1.,3.]{
   up_tested+=1;
   let a=before::Compressor::new(p).process_sample([input;2])[0];let b=after::Compressor::new(convert(p)).process_sample([input;2])[0];
   if a.to_bits()==b.to_bits()||!(0.001..=1.).contains(&a){continue}up_different+=1;
   let norm=(20.*a.log10()+60.)/60.;
   for step in -4i64..=4{
    let tnorm=f64::from_bits(norm.to_bits().wrapping_add_signed(step));if !(0.0..=1.0).contains(&tnorm){continue}
    let threshold=tnorm*60.-60.;
    for (j,knee_requested)in [0.,1e-200,1e-12,1e-6,0.1,6.].into_iter().enumerate(){
     let knee=(std::hint::black_box(knee_requested)/24.)*24.;
     let q=before::CompressorParameters{threshold_db:threshold,ratio:4.,attack_ms:0.,release_ms:0.,knee_db:knee,makeup_db:0.,mix:1.};
     let x=before::Compressor::new(q).process_sample([a;2])[0];let y=after::Compressor::new(convert(q)).process_sample([b;2])[0];
     let error=(x-y).abs();assert!(x.is_finite()&&y.is_finite());tested[j]+=1;peak[j]=peak[j].max(error);
     if error>1e-4{if failed[j]<40{println!("{knee:.17e},{normalized:.17e},{input:.17e},{tnorm:.17e},{threshold:.17e},{a:.17e},{b:.17e},{x:.17e},{y:.17e},{error:.17e},{:016x},{:016x}",a.to_bits(),b.to_bits());}failed[j]+=1;}
    }
   }
  }
 }
 eprintln!("up_tested={up_tested} up_different_in_range={up_different}");
 for(j,knee)in [0.,1e-200,1e-12,1e-6,0.1,6.].into_iter().enumerate(){eprintln!("knee={knee:.17e} tested={} over_limit={} peak={:.17e}",tested[j],failed[j],peak[j]);}
}
