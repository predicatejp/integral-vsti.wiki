#!/usr/bin/env python3
"""Temporary path counters: no production edits, no timing measurement."""
from pathlib import Path
import argparse,hashlib,json,shutil,subprocess,tempfile
LABELS=['eval','eval_tail','second','second_tail','same_cell','small_quadrature','wide','secant_tail','secant_midpoint','secant_division','span_lt_.001','span_lt_.0078125','span_lt_.015625','span_lt_.03125','span_lt_.05','span_lt_.125','span_lt_.25','span_lt_1','span_lt_16','span_large','zero_input']
def main():
 p=argparse.ArgumentParser();p.add_argument('--tree',type=Path,required=True);p.add_argument('--harness',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
 with tempfile.TemporaryDirectory(prefix='distortion-paths-') as t:
  d=Path(t);shutil.copytree(a.tree/'src',d/'src');(d/'benchmarks').mkdir()
  f=d/'src/distortion/soft.rs';s=f.read_text();digest=hashlib.sha256(s.encode()).hexdigest()
  instrument='''use std::sync::atomic::{AtomicU64, Ordering};
static PROFILE: [AtomicU64; 21] = [const {AtomicU64::new(0)}; 21];
fn count(index:usize) {PROFILE[index].fetch_add(1, Ordering::Relaxed);}
pub(super) fn profile()->[u64;21] {std::array::from_fn(|i|PROFILE[i].swap(0,Ordering::Relaxed))}
'''
  s=s.replace('use table::TABLE;','use table::TABLE;\n'+instrument)
  s=s.replace('pub(super) fn eval(x: f64) -> [f64; 4] {','pub(super) fn eval(x: f64) -> [f64; 4] {\n    count(0);')
  s=s.replace('let d = a - ', 'count(1);\n        let d = a - ',1)
  s=s.replace('let mut sign = 1.;','''count(2);
    if a==0. && c==0. {count(20);}
    let span_bucket = [0.001,0.0078125,0.015625,0.03125,0.05,0.125,0.25,1.,16.].into_iter().position(|limit|c-a<limit).unwrap_or(9);
    count(10+span_bucket);
    let mut sign = 1.;''')
  s=s.replace('return sign;','count(3);\n        return sign;')
  s=s.replace('if let Some(y) = local_second(a, b, c) {','if let Some(y) = local_second(a, b, c) {\n        count(4);')
  s=s.replace('if span < 0.001 {','if span < 0.001 {\n        count(5);')
  s=s.replace('    sign * 2. * (secant', '    count(6);\n    sign * 2. * (secant')
  s=s.replace('return (a + b) * 0.5', 'count(7);\n        return (a + b) * 0.5').replace('return -(a + b) * 0.5','count(7);\n        return -(a + b) * 0.5')
  s=s.replace('if d < 0.001 {','if d < 0.001 {\n        count(8);').replace('    (gb - ga) / d','    count(9);\n    (gb - ga) / d')
  f.write_text(s)
  f=d/'src/distortion.rs';f.write_text(f.read_text()+'\npub fn profile()->[u64;21] { soft::profile() }\n')
  src=a.harness.read_text().split('fn main() {')[0]+'''fn main() {
    for case in cases() {
        if !(case.name.starts_with("soft-")||case.name=="auto-drive"||case.name=="auto-mix") {continue;}
        let sc=scenario(&case,48000,256,48000*6);
        let mut playback=Playback::new(&sc,48000);
        let mut output=vec![[0.0;2];48000*6];
        let _=distortion::profile();
        playback.generate_samples(&sc,256,&mut output);
        println!("{} {:?}",case.name,distortion::profile());
    }
}
'''
  (d/'benchmarks/profile.rs').write_text(src)
  subprocess.run(['rustc','--edition=2024','-O','-A','warnings','benchmarks/profile.rs','-o','profile'],cwd=d,check=True)
  out=subprocess.check_output([str(d/'profile')],text=True)
  records={}
  for line in out.splitlines():
   name,values=line.split(' ',1);records[name]=dict(zip(LABELS,json.loads(values)))
  a.output.write_text(json.dumps({'soft_source_sha256':digest,'rate':48000,'seconds':6,'harness_sha256':hashlib.sha256(src.encode()).hexdigest(),'timing_measured':False,'cases':records},indent=2)+'\n')
if __name__=='__main__':main()
