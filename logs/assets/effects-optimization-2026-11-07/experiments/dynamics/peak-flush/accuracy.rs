#![allow(dead_code)]
#[path="reference.rs"]mod reference;
#[path="compressor.rs"]mod candidate;
#[path="../../../before/compressor/src/float_mode.rs"]mod float_mode;
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();
 for rate in [44100_u32,48000,96000,192000]{
  for case in 0..3{
   let mut p=reference::CompressorParameters{enabled:true,threshold_db:-18.0,ratio:4.0,attack_ms:10.0,release_ms:if case==0{100.0}else{10000.0},knee_db:6.0,makeup_db:0.0,mix:1.0};
   let mut a=reference::Compressor::new(p,f64::from(rate));
   let mut b=candidate::Compressor::new(candidate::CompressorParameters{enabled:p.enabled,threshold_db:p.threshold_db,ratio:p.ratio,attack_ms:p.attack_ms,release_ms:p.release_ms,knee_db:p.knee_db,makeup_db:p.makeup_db,mix:p.mix},f64::from(rate));
   let frames=rate as usize*if case==0{4}else{34};
   let(mut differences,mut max_abs,mut sum_diff,mut sum_ref,mut zero_frames)=(0_u64,0.0_f64,0.0,0.0,0_u64);
   for n in 0..frames{
    if case==2 && n%127==0{
     p.mix=[0.0,0.25,0.7,1.0][(n/127)%4];p.makeup_db=[0.0,6.0,12.0,24.0][(n/127)%4];
     a.set_parameters(p,f64::from(rate));b.set_parameters(candidate::CompressorParameters{enabled:p.enabled,threshold_db:p.threshold_db,ratio:p.ratio,attack_ms:p.attack_ms,release_ms:p.release_ms,knee_db:p.knee_db,makeup_db:p.makeup_db,mix:p.mix},f64::from(rate));
    }
    let input=if case>0 && n>=rate as usize*2 && n<rate as usize*32{
     zero_frames+=1;
     if n%2==0{[-0.0,0.0]}else{[0.0,-0.0]}
    }else{
     let t=n as f64/f64::from(rate);
     let x=0.7*(std::f64::consts::TAU*110.0*t).sin()+0.3*(std::f64::consts::TAU*173.0*t).sin();[x,-0.37*x]
    };
    let y=a.process_sample(input);let z=b.process_sample(input);
    for ch in 0..2{
     assert!(z[ch].is_finite());differences+=u64::from(y[ch].to_bits()!=z[ch].to_bits());let d=z[ch]-y[ch];max_abs=max_abs.max(d.abs());sum_diff+=d*d;sum_ref+=y[ch]*y[ch];
     if input[ch]==0.0 && input[1-ch]==0.0{assert_eq!(z[ch].to_bits(),input[ch].to_bits());}
    }
   }
   let relative=(sum_diff/sum_ref).sqrt();assert!(relative<=1e-4);assert_eq!(differences,0,"rate={rate},case={case}");
   println!("{{\"rate\":{rate},\"case\":{case},\"frames\":{frames},\"zero_frames\":{zero_frames},\"different_samples\":{differences},\"relative_rms\":{relative},\"max_absolute_error\":{max_abs}}}");
  }
 }
}
