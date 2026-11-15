#![allow(dead_code)]
#[path="baseline/src/filter.rs"] mod before;
#[path="effects-filter-rational/src/filter.rs"] mod after;
#[path="baseline/src/compressor.rs"] mod compressor;
#[path="baseline/src/float_mode.rs"] mod float_mode;
use std::f64::consts::TAU;
fn run(rate:f64,kind:usize,pattern:usize,amp:f64)->Vec<([f64;2],[f64;2])>{
 let mut a=before::Filter::new();let mut b=after::Filter::new();
 let ta=[before::FilterType::LowPass1,before::FilterType::LowPass2,before::FilterType::HighPass1,before::FilterType::HighPass2,before::FilterType::BandPass1,before::FilterType::BandPass2][kind];
 let tb=[after::FilterType::LowPass1,after::FilterType::LowPass2,after::FilterType::HighPass1,after::FilterType::HighPass2,after::FilterType::BandPass1,after::FilterType::BandPass2][kind];
 (0..rate as usize).map(|n| {let (cutoff,q)=match pattern {0=>(1000.,0.707),1=>(20000.,10.),2=>{let on=(n/29)%2==0;(if on{20.}else{20000.},if on{0.5}else{10.})},_=>(20.+19980.*((n as f64/rate)*4.).fract(),4.)};let x=[amp*(TAU*997.*n as f64/rate).sin(),amp*(TAU*1579.*n as f64/rate).sin()];(a.process_sample(x,ta,&before::FilterParameters{cutoff_hz:cutoff,resonance_q:q},rate),b.process_sample(x,tb,&after::FilterParameters{cutoff_hz:cutoff,resonance_q:q},rate))}).collect()
}
fn comp(p:f64)->compressor::Compressor {compressor::Compressor::new(compressor::CompressorParameters{threshold_db:p,ratio:4.,attack_ms:0.,release_ms:0.,knee_db:1e-200,makeup_db:0.,mix:1.})}
fn metrics(x:&[([f64;2],[f64;2])])->(f64,f64,f64,f64,usize){let(mut s,mut s32,mut peak,mut peak32,mut bad)=(0.,0.,0.0_f64,0.0_f64,0);for(a,b)in x {for(i,j)in a.iter().zip(b){let d=(i-j).abs();let e=(*i as f32 as f64-*j as f32 as f64).abs();s+=d*d;s32+=e*e;peak=peak.max(d);peak32=peak32.max(e);bad+=usize::from(!i.is_finite()||!j.is_finite());}}((s/(2*x.len())as f64).sqrt(),(s32/(2*x.len())as f64).sqrt(),peak,peak32,bad)}
fn main(){let(mut ea,mut er,mut at)=(0.0_f64,0.0_f64,0.0_f64);for i in 1..=100000{let x=std::f64::consts::PI*20000./44100.*i as f64/100000.;let z=x*x;let n=z.mul_add(1.,-105.).mul_add(z,945.);let d=z.mul_add(15.,-420.).mul_add(z,945.);let expected=x.tan();let delta=(x*n/d-expected).abs();ea=ea.max(delta);if delta/expected>er{er=delta/expected;at=x;}}eprintln!("coefficient,{ea:e},{er:e},{at:e}");let _mode=float_mode::FloatMode::flush_subnormals();println!("kind,rate,pattern,amplitude,threshold,rms64,rms32,peak64,peak32,nonfinite");let mut found=false;for rate in [44100.,48000.,96000.] {for kind in 0..6 {for pattern in 0..4 {for amp in [0.25,1.,100000.] {let x=run(rate,kind,pattern,amp);let(m,m32,p,p32,bad)=metrics(&x);println!("filter,{rate},{kind}-{pattern},{amp},0,{m:.17e},{m32:.17e},{p:.17e},{p32:.17e},{bad}");if found||amp!=0.25{continue}let mut boundary=None;for(a,b)in &x {if a==b{continue}let pa=a[0].abs().max(a[1].abs());let pb=b[0].abs().max(b[1].abs());if !(0.03..1.).contains(&pa)||pa==pb{continue}let norm=(20.*pa.log10()+60.)/60.;for step in -8i64..=8 {let norm=f64::from_bits((norm.to_bits() as i64+step)as u64);let th=norm*60.-60.;let ya=comp(th).process_sample(*a);let yb=comp(th).process_sample(*b);if ya.iter().zip(yb).any(|(i,j)|(*i-j).abs()>0.01){boundary=Some(th);break}}if boundary.is_some(){break}}
if let Some(th)=boundary{let mut ca=comp(th);let mut cb=comp(th);assert!(ca.prepare(rate)&&cb.prepare(rate));let y:Vec<_>=x.iter().map(|(a,b)|(ca.process_sample(*a),cb.process_sample(*b))).collect();let(m,m32,p,p32,bad)=metrics(&y);println!("filter-compressor,{rate},{kind}-{pattern},{amp},{th:.17e},{m:.17e},{m32:.17e},{p:.17e},{p32:.17e},{bad}");found=true;}
}}}}
}
