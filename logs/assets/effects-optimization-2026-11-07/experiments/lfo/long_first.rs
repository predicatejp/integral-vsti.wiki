#![allow(dead_code)]
use std::f64::consts::{PI,TAU};
trait Lfo {fn new(fs:f64,rate:f64)->Self;fn set_rate(&mut self,rate:f64);fn step(&mut self,n:usize);fn probe(&self)->[[f64;3];2];}
#[path="long_variants/chorus_base.rs"] mod chorus_base;
impl Lfo for chorus_base::Chorus {
fn new(fs:f64,rate:f64)->Self {let mut f=Self::new(chorus_base::ChorusParameters{enabled:true,rate_hz:rate,mix:0.5,time_ms:20.0,depth_ms:2.0,});assert!(f.prepare(fs));f}
fn set_rate(&mut self,rate:f64) {self.set_parameters(chorus_base::ChorusParameters{enabled:true,rate_hz:rate,mix:0.5,time_ms:20.0,depth_ms:2.0,});}
fn step(&mut self,n:usize) {self.advance_lfo_samples(n)}
fn probe(&self)->[[f64;3];2] {self.probe()}
}
#[path="long_variants/chorus_first.rs"] mod chorus_first;
impl Lfo for chorus_first::Chorus {
fn new(fs:f64,rate:f64)->Self {let mut f=Self::new(chorus_first::ChorusParameters{enabled:true,rate_hz:rate,mix:0.5,time_ms:20.0,depth_ms:2.0,});assert!(f.prepare(fs));f}
fn set_rate(&mut self,rate:f64) {self.set_parameters(chorus_first::ChorusParameters{enabled:true,rate_hz:rate,mix:0.5,time_ms:20.0,depth_ms:2.0,});}
fn step(&mut self,n:usize) {self.advance_lfo_samples(n)}
fn probe(&self)->[[f64;3];2] {self.probe()}
}
#[path="long_variants/flanger_base.rs"] mod flanger_base;
impl Lfo for flanger_base::Flanger {
fn new(fs:f64,rate:f64)->Self {let mut f=Self::new(flanger_base::FlangerParameters{enabled:true,rate_hz:rate,mix:0.5,time_ms:2.5,depth_ms:0.5,feedback:0.5,});assert!(f.prepare(fs));f}
fn set_rate(&mut self,rate:f64) {self.set_parameters(flanger_base::FlangerParameters{enabled:true,rate_hz:rate,mix:0.5,time_ms:2.5,depth_ms:0.5,feedback:0.5,});}
fn step(&mut self,n:usize) {self.advance_lfo_samples(n)}
fn probe(&self)->[[f64;3];2] {self.probe()}
}
#[path="long_variants/flanger_first.rs"] mod flanger_first;
impl Lfo for flanger_first::Flanger {
fn new(fs:f64,rate:f64)->Self {let mut f=Self::new(flanger_first::FlangerParameters{enabled:true,rate_hz:rate,mix:0.5,time_ms:2.5,depth_ms:0.5,feedback:0.5,});assert!(f.prepare(fs));f}
fn set_rate(&mut self,rate:f64) {self.set_parameters(flanger_first::FlangerParameters{enabled:true,rate_hz:rate,mix:0.5,time_ms:2.5,depth_ms:0.5,feedback:0.5,});}
fn step(&mut self,n:usize) {self.advance_lfo_samples(n)}
fn probe(&self)->[[f64;3];2] {self.probe()}
}
#[path="long_variants/phaser_base.rs"] mod phaser_base;
impl Lfo for phaser_base::Phaser {
fn new(fs:f64,rate:f64)->Self {let mut f=Self::new(phaser_base::PhaserParameters{enabled:true,rate_hz:rate,mix:0.5,center_hz:1000.0,depth_cents:1200.0,feedback:0.5,});assert!(f.prepare(fs));f}
fn set_rate(&mut self,rate:f64) {self.set_parameters(phaser_base::PhaserParameters{enabled:true,rate_hz:rate,mix:0.5,center_hz:1000.0,depth_cents:1200.0,feedback:0.5,});}
fn step(&mut self,n:usize) {self.advance_lfo_samples(n)}
fn probe(&self)->[[f64;3];2] {self.probe()}
}
#[path="long_variants/phaser_first.rs"] mod phaser_first;
impl Lfo for phaser_first::Phaser {
fn new(fs:f64,rate:f64)->Self {let mut f=Self::new(phaser_first::PhaserParameters{enabled:true,rate_hz:rate,mix:0.5,center_hz:1000.0,depth_cents:1200.0,feedback:0.5,});assert!(f.prepare(fs));f}
fn set_rate(&mut self,rate:f64) {self.set_parameters(phaser_first::PhaserParameters{enabled:true,rate_hz:rate,mix:0.5,center_hz:1000.0,depth_cents:1200.0,feedback:0.5,});}
fn step(&mut self,n:usize) {self.advance_lfo_samples(n)}
fn probe(&self)->[[f64;3];2] {self.probe()}
}
fn kahan(sum:&mut f64, carry:&mut f64,add:f64){let y=add-*carry;let t=*sum+y;*carry=(t-*sum)-y;*sum=t;}
fn run<A:Lfo,B:Lfo>(fx:&str,fs:usize,rate:f64,variable:bool,seconds:usize) {
 let mut a=A::new(fs as f64,rate);let mut b=B::new(fs as f64,rate);
 let channels=if fx=="chorus"{2}else{1};
 let mut phase=[0.0,if fx=="chorus"{PI}else{0.0}];let mut carry=[0.0;2];
 let(mut n,mut next_checkpoint,mut next_rate)=(0,fs,0);
 let mut current_rate=rate;
 let(mut max_difference,mut radius_a,mut radius_b,mut phase_a,mut phase_b)=(0.0_f64,0.0_f64,0.0_f64,0.0_f64,0.0_f64);
 while n<fs*seconds {
  if variable && n==next_rate {
    let tri=1.0-((n as f64/fs as f64/2.0)%2.0-1.0).abs();current_rate=0.05+(rate-0.05)*tri;
    a.set_rate(current_rate);b.set_rate(current_rate);next_rate=n+64;
  }
  let count=(next_checkpoint-n).min(if variable{next_rate-n}else{64});
  a.step(count);b.step(count);
  for ch in 0..channels {let ratio=if ch==1{0.83}else{1.0};kahan(&mut phase[ch],&mut carry[ch],TAU*current_rate*ratio/fs as f64*count as f64);}
  n+=count;
  if n==next_checkpoint {
   let pa=a.probe();let pb=b.probe();
   for ch in 0..channels {
    let [sa,ca,_]=pa[ch];let[sb,cb,_]=pb[ch];
    max_difference=max_difference.max((sa-sb).abs()).max((ca-cb).abs());
    radius_a=radius_a.max((sa.hypot(ca)-1.0).abs());radius_b=radius_b.max((sb.hypot(cb)-1.0).abs());
    let sp=phase[ch].sin();let cp=phase[ch].cos();
    phase_a=phase_a.max((sa*cp-ca*sp).atan2(ca*cp+sa*sp).abs());phase_b=phase_b.max((sb*cp-cb*sp).atan2(cb*cp+sb*sp).abs());
   }
   next_checkpoint+=fs;
  }
 }
 println!("{{\"generated_seconds\":{},\"samples\":{},\"max_state_difference\":{},\"baseline_max_radius_error\":{},\"candidate_max_radius_error\":{},\"baseline_max_phase_error_radians\":{},\"candidate_max_phase_error_radians\":{}}}",seconds,n,max_difference,radius_a,radius_b,phase_a,phase_b);
}
fn main(){let a=std::env::args().collect::<Vec<_>>();let fs=a[3].parse().unwrap();let rate=a[4].parse().unwrap();let variable=a[5]=="1";let seconds=a[6].parse().unwrap();match(a[1].as_str(),a[2].as_str()){
("chorus","first")=>run::<chorus_base::Chorus,chorus_first::Chorus>("chorus",fs,rate,variable,seconds),
("flanger","first")=>run::<flanger_base::Flanger,flanger_first::Flanger>("flanger",fs,rate,variable,seconds),
("phaser","first")=>run::<phaser_base::Phaser,phaser_first::Phaser>("phaser",fs,rate,variable,seconds),
_=>panic!("unknown case")}}
