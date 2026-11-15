from pathlib import Path
import json
import subprocess

p=Path(__file__).resolve().parent
probe=p/"boundary-probes";probe.mkdir(exist_ok=True)
source='#![allow(dead_code)]\n'
for label in ["original","first"]:
    for variant in ["base","single"]:
        name=f"{label}_{variant}"
        code=(p/label/"variants"/f"flanger_{variant}.rs").read_text()
        code+='''
impl Flanger {
 pub fn probe_delay(&self)->f64 {self.state.delay[0]+self.state.delay[1]*self.state.lfo[0]}
 pub fn frames(&self)->usize {self.state.buffer.len()}
 pub fn seed_sine(&mut self,sine:f64) {self.state.lfo=[sine,-sine*self.state.half[0]];}
}
'''
        (probe/f"{name}.rs").write_text(code)
        source+=f'#[path="{name}.rs"] mod {name};\n'
source+='''
#[derive(Clone,Copy)]struct P{time:f64,depth:f64,feedback:f64,rate:f64}
trait E:Sized{fn new(fs:f64,p:P)->Option<Self>;fn set(&mut self,p:P);fn frames(&self)->usize;fn seed(&mut self,s:f64);fn delay(&self)->f64;fn sample(&mut self,x:[f64;2])->[f64;2];}
'''
for label in ["original","first"]:
    for variant in ["base","single"]:
        name=f"{label}_{variant}"
        fields='enabled:true,time_ms:p.time,depth_ms:p.depth,feedback:p.feedback,rate_hz:p.rate,mix:0.5'
        source+=f'''impl E for {name}::Flanger {{
fn new(fs:f64,p:P)->Option<Self>{{let mut e=Self::new({name}::FlangerParameters{{{fields}}});if e.prepare(fs){{Some(e)}}else{{None}}}}
fn set(&mut self,p:P){{self.set_parameters({name}::FlangerParameters{{{fields}}});}}
fn frames(&self)->usize{{self.frames()}} fn seed(&mut self,s:f64){{self.seed_sine(s)}}
fn delay(&self)->f64{{self.probe_delay()}}fn sample(&mut self,x:[f64;2])->[f64;2]{{self.process_sample(x)}}
}}
'''
source+='''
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
'''
(probe/"main.rs").write_text(source)
subprocess.run(["rustc","--edition=2024","-C","opt-level=3","-C","codegen-units=1",str(probe/"main.rs"),"-o",str(probe/"probe")],check=True)
data=[]
for line in subprocess.check_output([str(probe/"probe")],text=True).splitlines():
    label,checked,rejected,frames,whole,delay=line.split()
    data.append({"baseline":label,"accepted_cases":int(checked),"rejected_cases":int(rejected),
                 "frames":int(frames),"minimum_whole":int(whole),"minimum_delay":float(delay),
                 "all_output_bit_identical":True})
(p/"boundaries.json").write_text(json.dumps({"rates":"44.1/48/96/192k plus adjacent f64 values at all 512..1048576-frame ring allocation boundaries",
    "cases":"time1/depth.95/feedback±.95, per-sample .05↔5Hz, time10/depth.95; artificial starting LFO sine ±1.02",
    "generated_frames_per_case":"ring length + 64", "results":data},indent=2)+"\n")
print(json.dumps(data,indent=2),flush=True)
