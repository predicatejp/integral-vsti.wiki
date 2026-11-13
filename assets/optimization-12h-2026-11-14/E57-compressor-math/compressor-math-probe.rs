use std::{hint::black_box,time::{Duration,Instant}};
#[inline(never)] fn generate_samples<const OP:u8>(input:&[f64;256], iterations:usize)->f64 {
 let mut last=0.;
 for _ in 0..iterations { for &x in input {let x=black_box(x);last=black_box(match OP {0=>x,1=>20.*x.log10(),2=>x.log2()*(20.*std::f64::consts::LOG10_2),3=>x.ln()*(20.*std::f64::consts::LOG10_E),4=>(-x*(std::f64::consts::LOG2_10/20.)).exp2(),5=>(-x*(std::f64::consts::LN_10/20.)).exp(),6=>10_f64.powf(-x/20.),7=>10_f64.powf(x/20.),8=>(x*(std::f64::consts::LOG2_10/20.)).exp2(),_=>(x*(std::f64::consts::LN_10/20.)).exp()});}}
 last
}
fn run<const OP:u8>() {
 let input=std::array::from_fn(|i| if OP<=3 {(-10.+20.*i as f64/255.).exp2()} else if OP<=6 {80.*i as f64/255.} else {48.*i as f64/255.});
 let started=Instant::now();while started.elapsed()<Duration::from_millis(100){black_box(generate_samples::<OP>(&input,1024));}
 let count=32768;let started=Instant::now();let last=generate_samples::<OP>(&input,count);let ns=started.elapsed().as_nanos();println!("{ns} {} {}",count*256,last.to_bits());
}
fn main(){match std::env::args().nth(1).unwrap().as_str(){"identity"=>run::<0>(),"detect-log10"=>run::<1>(),"detect-log2"=>run::<2>(),"detect-ln"=>run::<3>(),"gain-exp2"=>run::<4>(),"gain-exp"=>run::<5>(),"gain-pow10"=>run::<6>(),"drive-pow10"=>run::<7>(),"drive-exp2"=>run::<8>(),"drive-exp"=>run::<9>(),_=>panic!("unknown case")}}
