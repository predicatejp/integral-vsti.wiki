#![allow(dead_code)]
#[path="before/src/float_mode.rs"] mod float_mode;
#[path="before/src/distortion.rs"] mod before;
#[path="after/src/distortion.rs"] mod after;
fn main() {
 let _float_mode=float_mode::FloatMode::flush_subnormals();
 let mut seed=345_u64; let mut worst=0.0_f64; let mut worst_x=[0.;3];
 let bp=before::DistortionParameters{clipper:before::ClipperType::Hard,gain:1.,mix:1.};
 let ap=after::DistortionParameters{clipper:after::ClipperType::Hard,gain:1.,mix:1.};
 for scale in [0.00001,0.1,1.,8.,16.,100.,1e15,1e100,1e149,1e154] {
  let mut max=0.0_f64;
  for _ in 0..200000 {
   let mut random=|| {seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1);(seed>>11) as f64/9007199254740992.0*2.-1.};
   let center=random()*8.;let x=[center+random()*scale,center+random()*scale,center+random()*scale];
   let mut b=before::Distortion::new(); let mut a=after::Distortion::new();
   for input in x {
    let bv=b.process_sample([input,input],&bp);let av=a.process_sample([input,input],&ap);
    assert!(bv[0].is_finite() && av[0].is_finite());
    let err=(bv[0]-av[0]).abs();max=max.max(err);if err>worst{worst=err;worst_x=x;}
   }
  }
  println!("scale={scale}, max={max:e}, worst={worst:e}, input={worst_x:?}");
 }
}
