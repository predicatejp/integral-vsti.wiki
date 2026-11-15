from pathlib import Path
import json,sys
p=Path(__file__).resolve().parent
variants=json.loads((p/(sys.argv[1] if len(sys.argv)>1 else 'variants-phaser-final.json')).read_text())
s='#![allow(dead_code)]\n'+(p/'harness_body.rs').read_text()+'\n'
for fx,items in variants.items():
 for v in items:
  mod=f'{fx}_{v}';typ=fx.title();par=f'{mod}::{typ}Parameters';cls=f'{mod}::{typ}'
  s+=f'#[path="variants/{mod}.rs"] mod {mod};\n'
  fields='enabled:p.enabled,rate_hz:p.rate,mix:p.mix,'
  fields+=('center_hz:p.time,depth_cents:p.depth,' if fx=='phaser' else 'time_ms:p.time,depth_ms:p.depth,')
  if fx!='chorus':fields+='feedback:p.feedback,'
  override='fn center(n:f64)->f64 {100.0*(40.0_f64.log2()*n).exp2()}' if (v=='parameter_exp2' or v.startswith('final_')) else ''
  s+=f'''impl Effect for {cls} {{
{override}
fn make(rate:f64,p:Config)->Self {{let mut e=Self::new({par}{{{fields}}});assert!(e.prepare(rate));e}}
fn set(&mut self,p:Config){{self.set_parameters({par}{{{fields}}});}}
fn reset(&mut self){{{cls}::reset(self);}}
fn sample(&mut self,x:[f64;2])->[f64;2]{{self.process_sample(x)}}
}}\n'''
s+='''fn main(){let args=std::env::args().collect::<Vec<_>>();let mode=&args[1];let fx=&args[2];let variant=&args[3];let case:u32=args[4].parse().unwrap();let fs:f64=args[5].parse().unwrap();let seconds:f64=args[6].parse().unwrap();match (fx.as_str(),variant.as_str()){\n'''
for fx,items in variants.items():
 for v in items:
  cls=f'{fx}_{v}::{fx.title()}';base=f'{fx}_base::{fx.title()}'
  s+=f'("{fx}","{v}")=>if mode=="bench"{{bench::<{cls}>(fx,case,fs,seconds)}}else{{compare::<{base},{cls}>(fx,case,fs,seconds)}},\n'
s+=' _=>panic!("unknown configuration")}}\n'
(p/(sys.argv[2] if len(sys.argv)>2 else 'harness-phaser-final.rs')).write_text(s)
