#![allow(dead_code)]
#[path="BEFORE_ROOT/src/float_mode.rs"] mod float_mode;
#[path="BEFORE_ROOT/src/distortion.rs"] mod before;
#[path="AFTER_ROOT/src/distortion.rs"] mod after;
use std::hint::black_box;
fn random(seed:&mut u64)->f64{*seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1);(*seed>>11)as f64/9007199254740992.0*2.-1.}
fn main(){
 let _mode=float_mode::FloatMode::flush_subnormals();let mut seed=31245;let mut n=0_u64;let mut max=0.0_f64;
 for (bt,at) in [(before::ClipperType::None,after::ClipperType::None),(before::ClipperType::Soft,after::ClipperType::Soft),(before::ClipperType::Hard,after::ClipperType::Hard)]{
  let mut b=before::Distortion::new();let mut a=after::Distortion::new();
  for block in 0..100000 {
   if block%97==0{a.reset();b.reset();}
   let gain=10.0_f64.powf((random(&mut seed)+1.)*1.2);
   let bp=before::DistortionParameters{clipper:bt,gain,mix:1.};let ap=after::DistortionParameters{clipper:at,gain,mix:1.};
   let len=(block%65)as usize;let mut input=[[0.;2];64];let mut output=[[0.;2];64];
   let scale=black_box([1e-307,1e-6,0.01,0.4,1.,6.5,16.,1e6,1e100,1e150][block as usize%10]);
   for x in &mut input[..len]{let l=random(&mut seed)*scale;*x=[l,if block%5<3{l}else{random(&mut seed)*scale}];}
   a.process_samples(&input[..len],&mut output[..len],&ap);
   for (x,ao)in input[..len].iter().zip(&output[..len]){
    let bo=b.process_sample(*x,&bp);
    for ch in 0..2{assert!(bo[ch].is_finite()&&ao[ch].is_finite(),"{block} {bo:?} {ao:?}");max=max.max((bo[ch]-ao[ch]).abs());assert_eq!(bo[ch].to_bits(),ao[ch].to_bits(),"{block} {x:?}");}n+=1;
   }
  }
 }
 println!("stereo_frames={n} max_error={max:e} all_bit_identical=true");
}
