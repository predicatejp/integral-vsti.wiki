//! DM14: linear versus equal-power head weights, before a common feedback loop.
#[path="../snapshots/DM01/delay.rs"]mod delay;
use delay::{DelayLine,Tap,SincTable};
use std::io::Write;
fn main(){
 let a:Vec<String>=std::env::args().collect();assert_eq!(a.len(),6);
 let power=a[1]=="power";let input=std::fs::read(&a[2]).unwrap();let trajectory=std::fs::read(&a[3]).unwrap();assert_eq!(trajectory.len(),input.len()*2);
 let mut line=DelayLine::new(48000);let mut taps=[Tap::default(),Tap::default()];let table=SincTable::new(0);let mut out=std::io::BufWriter::new(std::fs::File::create(&a[4]).unwrap());
 let method=&a[5];assert_eq!(method,"linear");
 for (x,row)in input.chunks_exact(16).zip(trajectory.chunks_exact(32)){
  let p:[f64;4]=std::array::from_fn(|i|f64::from_le_bytes(row[8*i..8*(i+1)].try_into().unwrap()));
  let v0=taps[0].read_sample::<1>(&line,p[0],&table);let v1=taps[1].read_sample::<1>(&line,p[1],&table);
  let (w0,w1)=if power {let a=p[2]*std::f64::consts::FRAC_PI_2;(a.cos(),a.sin())}else{(1.-p[2],p[2])};
  let wet:[f64;2]=std::array::from_fn(|c|w0*v0[c]+w1*v1[c]);let input:[f64;2]=std::array::from_fn(|c|f64::from_le_bytes(x[c*8..(c+1)*8].try_into().unwrap()));
  line.write_sample(std::array::from_fn(|c|input[c]+p[3]*wet[c]));
  for value in wet{out.write_all(&value.to_le_bytes()).unwrap();}
 }
}
