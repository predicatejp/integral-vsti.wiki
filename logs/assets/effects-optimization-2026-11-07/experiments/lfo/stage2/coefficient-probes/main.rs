#![allow(dead_code)]
#[path="base.rs"] mod base;
#[path="rational.rs"] mod rational;
#[path="dependent_b.rs"] mod dependent_b;

fn main() {
 let rates=[44100.0,48000.0,96000.0,192000.0,384000.0,1e6,1e9,1e12,
     1e18,1e30,1e100,1e200,f64::MAX];
 for candidate in ["rational","dependent_b"] {
  let mut worst_error=0.0_f64; let mut worst_norm=0.0_f64;
  let mut minimum_b=f64::INFINITY;let mut count=0; let mut all_finite=true;
  for fs in rates {
   for center_index in 0..=78 {let center=100.0+50.0*center_index as f64;
    for depth in [0.0,1200.0,2400.0] {
     for phase_index in 0..=100 {let sine=phase_index as f64*0.02-1.0;
      let reference=base::Phaser::inspect(fs,center,depth,sine);
      let result=if candidate=="rational" {rational::Phaser::inspect(fs,center,depth,sine)}
          else {dependent_b::Phaser::inspect(fs,center,depth,sine)};
      worst_error=worst_error.max((result[0]-reference[0]).abs()).max((result[1]-reference[1]).abs());
      worst_norm=worst_norm.max((result[0]*result[0]+result[1]*result[1]-1.0).abs());
      minimum_b=minimum_b.min(result[1]);
      all_finite &= result.into_iter().all(f64::is_finite); count+=1;
     }
    }
   }
  }
  println!("{} {} {} {} {} {}",candidate,count,worst_error,worst_norm,minimum_b,all_finite);
 }
}
