#![allow(dead_code)]
#[path="reference.rs"]mod reference;
#[path="compressor.rs"]mod candidate;
#[path="../../../before/compressor/src/float_mode.rs"]mod float_mode;
fn main(){
 for flush in [false,true] {
  let mode=flush.then(float_mode::FloatMode::flush_subnormals);
  let p=reference::CompressorParameters{enabled:true,threshold_db:-18.0,ratio:4.0,attack_ms:10.0,release_ms:100.0,knee_db:6.0,makeup_db:24.0,mix:1.0};
  let mut a=reference::Compressor::new(p,48000.0);
  let mut b=candidate::Compressor::new(candidate::CompressorParameters{enabled:p.enabled,threshold_db:p.threshold_db,ratio:p.ratio,attack_ms:p.attack_ms,release_ms:p.release_ms,knee_db:p.knee_db,makeup_db:p.makeup_db,mix:p.mix},48000.0);
  for bits in [0,1,(1_u64<<52)-1,1_u64<<52] {
   let x=std::hint::black_box(f64::from_bits(bits));let input=std::hint::black_box([x,-x]);
   let y=a.process_sample(input).map(f64::to_bits);let z=b.process_sample(input).map(f64::to_bits);
   println!("{{\"ftz_daz\":{flush},\"input_bits\":{bits},\"reference_bits\":{y:?},\"candidate_bits\":{z:?}}}");
  }
  drop(mode);
 }
}
