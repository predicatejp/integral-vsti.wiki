#![allow(dead_code)]
#[path="original_base.rs"] mod original_base;
#[path="original_single.rs"] mod original_single;
#[path="first_base.rs"] mod first_base;
#[path="first_single.rs"] mod first_single;

#[derive(Clone,Copy)]struct P{time:f64,depth:f64,feedback:f64,rate:f64}
trait E:Sized{fn new(fs:f64,p:P)->Option<Self>;fn set(&mut self,p:P);fn frames(&self)->usize;fn seed(&mut self,s:f64);fn delay(&self)->f64;fn sample(&mut self,x:[f64;2])->[f64;2];}
impl E for original_base::Flanger {
fn new(fs:f64,p:P)->Option<Self>{let mut e=Self::new(original_base::FlangerParameters{enabled:true,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,rate_hz:p.rate,mix:0.5});if e.prepare(fs){Some(e)}else{None}}
fn set(&mut self,p:P){self.set_parameters(original_base::FlangerParameters{enabled:true,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,rate_hz:p.rate,mix:0.5});}
fn frames(&self)->usize{self.frames()} fn seed(&mut self,s:f64){self.seed_sine(s)}
fn delay(&self)->f64{self.probe_delay()}fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
impl E for original_single::Flanger {
fn new(fs:f64,p:P)->Option<Self>{let mut e=Self::new(original_single::FlangerParameters{enabled:true,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,rate_hz:p.rate,mix:0.5});if e.prepare(fs){Some(e)}else{None}}
fn set(&mut self,p:P){self.set_parameters(original_single::FlangerParameters{enabled:true,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,rate_hz:p.rate,mix:0.5});}
fn frames(&self)->usize{self.frames()} fn seed(&mut self,s:f64){self.seed_sine(s)}
fn delay(&self)->f64{self.probe_delay()}fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
impl E for first_base::Flanger {
fn new(fs:f64,p:P)->Option<Self>{let mut e=Self::new(first_base::FlangerParameters{enabled:true,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,rate_hz:p.rate,mix:0.5});if e.prepare(fs){Some(e)}else{None}}
fn set(&mut self,p:P){self.set_parameters(first_base::FlangerParameters{enabled:true,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,rate_hz:p.rate,mix:0.5});}
fn frames(&self)->usize{self.frames()} fn seed(&mut self,s:f64){self.seed_sine(s)}
fn delay(&self)->f64{self.probe_delay()}fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}
impl E for first_single::Flanger {
fn new(fs:f64,p:P)->Option<Self>{let mut e=Self::new(first_single::FlangerParameters{enabled:true,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,rate_hz:p.rate,mix:0.5});if e.prepare(fs){Some(e)}else{None}}
fn set(&mut self,p:P){self.set_parameters(first_single::FlangerParameters{enabled:true,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,rate_hz:p.rate,mix:0.5});}
fn frames(&self)->usize{self.frames()} fn seed(&mut self,s:f64){self.seed_sine(s)}
fn delay(&self)->f64{self.probe_delay()}fn sample(&mut self,x:[f64;2])->[f64;2]{self.process_sample(x)}
}

fn run<A:E,B:E>(label:&str){
 let mut rates=vec![44100.0_f64,48000.0,96000.0,192000.0];
 for power in 9..=20 {let boundary=((1usize<<power)-2) as f64/0.01095;
  rates.extend([f64::from_bits(boundary.to_bits()-1),boundary,f64::from_bits(boundary.to_bits()+1)]);}
 rates.sort_by(f64::total_cmp);rates.dedup();
 let(mut checked,mut rejected,mut frames,mut min_whole,mut min_delay)=(0usize,0usize,0usize,usize::MAX,f64::INFINITY);
 for fs in rates {
  for scenario in 0..4 {
   let mut p=P{time:if scenario==3{10.0}else{1.0},depth:0.95,feedback:if scenario==1{-0.95}else{0.95},rate:5.0};
   let left=A::new(fs,p);let right=B::new(fs,p);
   if left.is_none() {assert!(right.is_none());rejected+=1;continue;}
   let(mut a,mut b)=(left.unwrap(),right.unwrap());assert_eq!(a.frames(),b.frames());
   // ±1.02 deliberately leaves 2% amplitude margin beyond the normal LFO circle.
   let sine=if scenario==3{1.02}else{-1.02};a.seed(sine);b.seed(sine);
   for n in 0..a.frames()+64 {
    if scenario==2 {p.rate=if n%2==0{0.05}else{5.0};p.feedback=-p.feedback;a.set(p);b.set(p);}
    let delay=a.delay();min_delay=min_delay.min(delay);min_whole=min_whole.min(delay as usize);
    assert!(delay>=1.0 && delay.is_finite());
    let x=(((n as u64).wrapping_mul(0x9e3779b97f4a7c15)>>11) as f64)*(1.0/(1u64<<53) as f64)-0.5;
    let y=a.sample([x,-x*0.75]);let z=b.sample([x,-x*0.75]);
    assert!(y.into_iter().all(f64::is_finite));assert_eq!(y.map(f64::to_bits),z.map(f64::to_bits));frames+=1;
   }
   checked+=1;
  }
 }
 println!("{} {} {} {} {} {}",label,checked,rejected,frames,min_whole,min_delay);
}
fn main(){run::<original_base::Flanger,original_single::Flanger>("original");run::<first_base::Flanger,first_single::Flanger>("first");}
