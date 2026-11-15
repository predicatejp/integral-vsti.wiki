#![allow(dead_code)]
use std::{hint::black_box,time::{Duration,Instant}};
#[derive(Clone,Copy)] struct Config { enabled:bool,time:f64,depth:f64,rate:f64,feedback:f64,mix:f64 }
trait Effect {fn center(n:f64)->f64 {100.0*40.0_f64.powf(n)}fn make(rate:f64,p:Config)->Self;fn set(&mut self,p:Config);fn reset(&mut self);fn sample(&mut self,x:[f64;2])->[f64;2];}
fn config(fx:&str,case:u32,n:usize,fs:f64)->Config {
 let phase=(n as f64/fs/2.0)%2.0;let tri=1.0-(phase-1.0).abs();
 let mut p=match fx {"chorus"=>Config {enabled:true,time:20.0,depth:2.0,rate:0.7,feedback:0.0,mix:0.5},"flanger"=>Config {enabled:true,time:2.5,depth:0.5,rate:0.25,feedback:0.5,mix:0.5},_=>Config {enabled:true,time:1000.0,depth:1200.0,rate:0.5,feedback:0.5,mix:0.5}};
 match case {
  1=>match fx {"chorus"=>p.depth=0.5+2.5*tri,"flanger"=>p.feedback=0.2+0.5*tri,_=>p.time=300.0*6.0_f64.powf(tri)},
  2=>p.rate=0.05+4.95*tri,
  3=> {let high=(n/64)%2==1;match fx {
   "chorus"=>{p.time=if high {40.0}else{5.0};p.depth=if high{5.0}else{0.0};},
   "flanger"=>{p.time=if high{10.0}else{1.0};p.depth=if high{0.95}else{0.0};},
   _=>{p.time=if high{4000.0}else{100.0};p.depth=if high{2400.0}else{0.0};}}
   p.rate=if high{5.0}else{0.05};p.feedback=if high{0.95}else{-0.95};p.mix=if high{0.93}else{0.07};},
  4=> {p.rate=5.0;p.feedback=0.95;p.mix=1.0;match fx{"chorus"=>{p.time=5.0;p.depth=5.0},"flanger"=>{p.time=1.0;p.depth=0.95},_=>{p.time=4000.0;p.depth=2400.0}}},
  5=>p.depth=0.0,
  12=>p.time=(3.0*6.0_f64.powf(tri)).ln()/40.0_f64.ln(),
  13=>{p.time=10.0_f64.ln()/40.0_f64.ln();p.mix=0.1+0.8*tri;},
  6=>p.enabled=false,
  7=>p.enabled=(n/4096)%2==0,
  _=>{}
 }
 p
}
fn dataset(fx:&str,case:u32,fs:f64,seconds:f64)->(Vec<[f64;2]>,Vec<Config>) {
 let len=(fs*seconds) as usize;
 let mut random=0x9e3779b97f4a7c15_u64;
 let mut input=Vec::with_capacity(len);let mut controls=Vec::with_capacity(len);
 for n in 0..len {
  random^=random<<13;random^=random>>7;random^=random<<17;
  let noise=((random>>11) as f64*(1.0/(1u64<<53) as f64))*2.0-1.0;
  let t=n as f64/fs;
  let x=match case {9=>if n==0{[1.0,-0.5]}else{[0.0;2]},10=>[0.0;2],_=>[
    0.35*(std::f64::consts::TAU*337.0*t).sin()+0.15*(std::f64::consts::TAU*6311.0*t).sin()+0.1*noise,
    0.3*(std::f64::consts::TAU*521.0*t).sin()+0.17*(std::f64::consts::TAU*10717.0*t).sin()-0.1*noise]};
  input.push(x);controls.push(config(fx,case,n,fs));
 }
 (input,controls)
}
#[inline(never)] fn generate<E:Effect>(e:&mut E,input:&[[f64;2]],p:&[Config],case:u32,out:&mut [[f64;2]]) {
 for n in 0..input.len() {
  if matches!(case,1|2|3|7|12|13){let mut c=p[n];if case>=12 {c.time=E::center(c.time);}e.set(c);}
  if case==8 && matches!(n,128|8191|65535){e.reset();}
  out[n]=e.sample(input[n]);
 }
 black_box(out);
}
fn bench<E:Effect>(fx:&str,case:u32,fs:f64,seconds:f64) {
 let (x,p)=dataset(fx,case,fs,seconds);let mut out=vec![[0.0;2];x.len()];
 let mut initial=p[0];if case>=12 {initial.time=E::center(initial.time);}
 let mut effect=E::make(fs,initial);let start=Instant::now();let mut rounds=0;
 while start.elapsed()<Duration::from_millis(50) {generate(black_box(&mut effect),&x,&p,case,&mut out);rounds+=1;}
 effect.set(initial);effect.reset();
 let start=Instant::now();generate(black_box(&mut effect),&x,&p,case,&mut out);let nanos=start.elapsed().as_nanos();
 println!("{{\"nanoseconds\":{},\"frames\":{},\"ns_per_frame\":{},\"burn_rounds\":{}}}",nanos,x.len(),nanos as f64/x.len() as f64,rounds);
}
fn compare<A:Effect,B:Effect>(fx:&str,case:u32,fs:f64,seconds:f64) {
 let (x,p)=dataset(fx,case,fs,seconds);let mut ca=p[0];let mut cb=p[0];if case>=12 {ca.time=A::center(ca.time);cb.time=B::center(cb.time);}
 let mut a=A::make(fs,ca);let mut b=B::make(fs,cb);
 let(mut signal,mut error,mut max,mut exact,mut finite)=(0.0,0.0,0.0_f64,true,true);
 for n in 0..x.len() {
  if matches!(case,1|2|3|7|12|13){let mut ca=p[n];let mut cb=p[n];if case>=12 {ca.time=A::center(ca.time);cb.time=B::center(cb.time);}a.set(ca);b.set(cb);}
  if case==8 && matches!(n,128|8191|65535){a.reset();b.reset();}
  let y=a.sample(x[n]);let z=b.sample(x[n]);
  for ch in 0..2 {let d=z[ch]-y[ch];signal+=y[ch]*y[ch];error+=d*d;max=max.max(d.abs());exact &= y[ch].to_bits()==z[ch].to_bits();finite &= y[ch].is_finite()&&z[ch].is_finite();}
 }
 let db=if error==0.0{-999.0}else{10.0*(error/signal).log10()};
 println!("{{\"frames\":{},\"reference_rms\":{},\"error_rms\":{},\"relative_error_db\":{},\"max_absolute_error\":{},\"exact\":{},\"finite\":{}}}",x.len(),(signal/(2*x.len()) as f64).sqrt(),(error/(2*x.len()) as f64).sqrt(),db,max,exact,finite);
}

#[path="variants/chorus_base.rs"] mod chorus_base;
impl Effect for chorus_base::Chorus {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(chorus_base::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(chorus_base::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});}
fn reset(&mut self){chorus_base::Chorus::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/chorus_first.rs"] mod chorus_first;
impl Effect for chorus_first::Chorus {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(chorus_first::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(chorus_first::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});}
fn reset(&mut self){chorus_first::Chorus::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/chorus_first_inline_set.rs"] mod chorus_first_inline_set;
impl Effect for chorus_first_inline_set::Chorus {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(chorus_first_inline_set::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(chorus_first_inline_set::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});}
fn reset(&mut self){chorus_first_inline_set::Chorus::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/chorus_first_inline_rate.rs"] mod chorus_first_inline_rate;
impl Effect for chorus_first_inline_rate::Chorus {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(chorus_first_inline_rate::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(chorus_first_inline_rate::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});}
fn reset(&mut self){chorus_first_inline_rate::Chorus::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/chorus_first_inline_sample.rs"] mod chorus_first_inline_sample;
impl Effect for chorus_first_inline_sample::Chorus {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(chorus_first_inline_sample::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(chorus_first_inline_sample::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});}
fn reset(&mut self){chorus_first_inline_sample::Chorus::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/chorus_first_inline_all.rs"] mod chorus_first_inline_all;
impl Effect for chorus_first_inline_all::Chorus {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(chorus_first_inline_all::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(chorus_first_inline_all::ChorusParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,});}
fn reset(&mut self){chorus_first_inline_all::Chorus::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/flanger_base.rs"] mod flanger_base;
impl Effect for flanger_base::Flanger {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(flanger_base::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(flanger_base::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});}
fn reset(&mut self){flanger_base::Flanger::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/flanger_first.rs"] mod flanger_first;
impl Effect for flanger_first::Flanger {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(flanger_first::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(flanger_first::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});}
fn reset(&mut self){flanger_first::Flanger::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/flanger_first_inline_set.rs"] mod flanger_first_inline_set;
impl Effect for flanger_first_inline_set::Flanger {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(flanger_first_inline_set::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(flanger_first_inline_set::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});}
fn reset(&mut self){flanger_first_inline_set::Flanger::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/flanger_first_inline_rate.rs"] mod flanger_first_inline_rate;
impl Effect for flanger_first_inline_rate::Flanger {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(flanger_first_inline_rate::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(flanger_first_inline_rate::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});}
fn reset(&mut self){flanger_first_inline_rate::Flanger::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/flanger_first_inline_sample.rs"] mod flanger_first_inline_sample;
impl Effect for flanger_first_inline_sample::Flanger {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(flanger_first_inline_sample::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(flanger_first_inline_sample::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});}
fn reset(&mut self){flanger_first_inline_sample::Flanger::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/flanger_first_inline_all.rs"] mod flanger_first_inline_all;
impl Effect for flanger_first_inline_all::Flanger {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(flanger_first_inline_all::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(flanger_first_inline_all::FlangerParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,});}
fn reset(&mut self){flanger_first_inline_all::Flanger::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/phaser_base.rs"] mod phaser_base;
impl Effect for phaser_base::Phaser {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(phaser_base::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(phaser_base::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});}
fn reset(&mut self){phaser_base::Phaser::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/phaser_first.rs"] mod phaser_first;
impl Effect for phaser_first::Phaser {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(phaser_first::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(phaser_first::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});}
fn reset(&mut self){phaser_first::Phaser::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/phaser_first_inline_set.rs"] mod phaser_first_inline_set;
impl Effect for phaser_first_inline_set::Phaser {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(phaser_first_inline_set::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(phaser_first_inline_set::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});}
fn reset(&mut self){phaser_first_inline_set::Phaser::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/phaser_first_inline_rate.rs"] mod phaser_first_inline_rate;
impl Effect for phaser_first_inline_rate::Phaser {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(phaser_first_inline_rate::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(phaser_first_inline_rate::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});}
fn reset(&mut self){phaser_first_inline_rate::Phaser::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/phaser_first_inline_sample.rs"] mod phaser_first_inline_sample;
impl Effect for phaser_first_inline_sample::Phaser {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(phaser_first_inline_sample::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(phaser_first_inline_sample::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});}
fn reset(&mut self){phaser_first_inline_sample::Phaser::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
#[path="variants/phaser_first_inline_all.rs"] mod phaser_first_inline_all;
impl Effect for phaser_first_inline_all::Phaser {

fn make(rate:f64,p:Config)->Self {let mut e=Self::new(phaser_first_inline_all::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});assert!(e.prepare(rate));e}
fn set(&mut self,p:Config){self.set_parameters(phaser_first_inline_all::PhaserParameters{enabled:p.enabled,rate_hz:p.rate,mix:p.mix,center_hz:p.time,depth_cents:p.depth,feedback:p.feedback,});}
fn reset(&mut self){phaser_first_inline_all::Phaser::reset(self);}
fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
fn main(){let args=std::env::args().collect::<Vec<_>>();let mode=&args[1];let fx=&args[2];let variant=&args[3];let case:u32=args[4].parse().unwrap();let fs:f64=args[5].parse().unwrap();let seconds:f64=args[6].parse().unwrap();match (fx.as_str(),variant.as_str()){
("chorus","base")=>if mode=="bench"{bench::<chorus_base::Chorus>(fx,case,fs,seconds)}else{compare::<chorus_base::Chorus,chorus_base::Chorus>(fx,case,fs,seconds)},
("chorus","first")=>if mode=="bench"{bench::<chorus_first::Chorus>(fx,case,fs,seconds)}else{compare::<chorus_base::Chorus,chorus_first::Chorus>(fx,case,fs,seconds)},
("chorus","first_inline_set")=>if mode=="bench"{bench::<chorus_first_inline_set::Chorus>(fx,case,fs,seconds)}else{compare::<chorus_base::Chorus,chorus_first_inline_set::Chorus>(fx,case,fs,seconds)},
("chorus","first_inline_rate")=>if mode=="bench"{bench::<chorus_first_inline_rate::Chorus>(fx,case,fs,seconds)}else{compare::<chorus_base::Chorus,chorus_first_inline_rate::Chorus>(fx,case,fs,seconds)},
("chorus","first_inline_sample")=>if mode=="bench"{bench::<chorus_first_inline_sample::Chorus>(fx,case,fs,seconds)}else{compare::<chorus_base::Chorus,chorus_first_inline_sample::Chorus>(fx,case,fs,seconds)},
("chorus","first_inline_all")=>if mode=="bench"{bench::<chorus_first_inline_all::Chorus>(fx,case,fs,seconds)}else{compare::<chorus_base::Chorus,chorus_first_inline_all::Chorus>(fx,case,fs,seconds)},
("flanger","base")=>if mode=="bench"{bench::<flanger_base::Flanger>(fx,case,fs,seconds)}else{compare::<flanger_base::Flanger,flanger_base::Flanger>(fx,case,fs,seconds)},
("flanger","first")=>if mode=="bench"{bench::<flanger_first::Flanger>(fx,case,fs,seconds)}else{compare::<flanger_base::Flanger,flanger_first::Flanger>(fx,case,fs,seconds)},
("flanger","first_inline_set")=>if mode=="bench"{bench::<flanger_first_inline_set::Flanger>(fx,case,fs,seconds)}else{compare::<flanger_base::Flanger,flanger_first_inline_set::Flanger>(fx,case,fs,seconds)},
("flanger","first_inline_rate")=>if mode=="bench"{bench::<flanger_first_inline_rate::Flanger>(fx,case,fs,seconds)}else{compare::<flanger_base::Flanger,flanger_first_inline_rate::Flanger>(fx,case,fs,seconds)},
("flanger","first_inline_sample")=>if mode=="bench"{bench::<flanger_first_inline_sample::Flanger>(fx,case,fs,seconds)}else{compare::<flanger_base::Flanger,flanger_first_inline_sample::Flanger>(fx,case,fs,seconds)},
("flanger","first_inline_all")=>if mode=="bench"{bench::<flanger_first_inline_all::Flanger>(fx,case,fs,seconds)}else{compare::<flanger_base::Flanger,flanger_first_inline_all::Flanger>(fx,case,fs,seconds)},
("phaser","base")=>if mode=="bench"{bench::<phaser_base::Phaser>(fx,case,fs,seconds)}else{compare::<phaser_base::Phaser,phaser_base::Phaser>(fx,case,fs,seconds)},
("phaser","first")=>if mode=="bench"{bench::<phaser_first::Phaser>(fx,case,fs,seconds)}else{compare::<phaser_base::Phaser,phaser_first::Phaser>(fx,case,fs,seconds)},
("phaser","first_inline_set")=>if mode=="bench"{bench::<phaser_first_inline_set::Phaser>(fx,case,fs,seconds)}else{compare::<phaser_base::Phaser,phaser_first_inline_set::Phaser>(fx,case,fs,seconds)},
("phaser","first_inline_rate")=>if mode=="bench"{bench::<phaser_first_inline_rate::Phaser>(fx,case,fs,seconds)}else{compare::<phaser_base::Phaser,phaser_first_inline_rate::Phaser>(fx,case,fs,seconds)},
("phaser","first_inline_sample")=>if mode=="bench"{bench::<phaser_first_inline_sample::Phaser>(fx,case,fs,seconds)}else{compare::<phaser_base::Phaser,phaser_first_inline_sample::Phaser>(fx,case,fs,seconds)},
("phaser","first_inline_all")=>if mode=="bench"{bench::<phaser_first_inline_all::Phaser>(fx,case,fs,seconds)}else{compare::<phaser_base::Phaser,phaser_first_inline_all::Phaser>(fx,case,fs,seconds)},
 _=>panic!("unknown configuration")}}
