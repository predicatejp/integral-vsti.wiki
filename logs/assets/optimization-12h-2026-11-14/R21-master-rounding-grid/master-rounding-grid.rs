use std::{env,fs};
fn main() {
 let args:Vec<_>=env::args().collect();
 let bytes=fs::read(&args[1]).unwrap();
 let samples:Vec<f64>=bytes.chunks_exact(16).map(|b|f64::from_le_bytes(b[..8].try_into().unwrap())).collect();
 let mut controls:Vec<f64>=(-599..=120).map(|tick|(f64::from(tick)/10.0+60.0)/72.0).collect();
 let mut seed=0x123456789abcdef0u64;
 for _ in 0..10000 {seed=seed.wrapping_add(0x9e3779b97f4a7c15);let mut x=seed;x=(x^(x>>30)).wrapping_mul(0xbf58476d1ce4e5b9);x=(x^(x>>27)).wrapping_mul(0x94d049bb133111eb);x^=x>>31;controls.push((x>>11) as f64*(1.0/(1u64<<53) as f64));}
 println!("controls,samples,pairs,peak64,peak32,worst_rms64,worst_rms32,count32_over,worst_control,worst_db,worst_input,worst_ref,worst_after");
 let(mut peak64,mut peak32,mut rms64,mut rms32,mut over)=(0.0f64,0.0f64,0.0f64,0.0f64,0u64);
 let mut worst=[0.0;5];
 for &normalized in &controls {let db=normalized*72.0-60.0;let a=10.0f64.powf(db/20.0);
  #[cfg(windows)] let b=(db*(std::f64::consts::LN_10/20.0)).exp();
  #[cfg(not(windows))] let b=(db*(std::f64::consts::LOG2_10/20.0)).exp2();
  let(mut sum64,mut sum32)=(0.0,0.0);
  for &input in &samples {let x=input*a;let y=input*b;let d=(y-x).abs();let q=((y as f32 as f64)-(x as f32 as f64)).abs();peak64=peak64.max(d);sum64+=d*d;sum32+=q*q;if q>peak32 {peak32=q;worst=[normalized,db,input,x,y];}over+=u64::from(q>1e-4);}
  rms64=rms64.max((sum64/samples.len() as f64).sqrt());rms32=rms32.max((sum32/samples.len() as f64).sqrt());
 }
 println!("{},{},{},{:.17e},{:.17e},{:.17e},{:.17e},{},{:.17e},{:.17e},{:.17e},{:.17e},{:.17e}",controls.len(),samples.len(),controls.len()*samples.len(),peak64,peak32,rms64,rms32,over,worst[0],worst[1],worst[2],worst[3],worst[4]);
}
