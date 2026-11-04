from pathlib import Path
import argparse,hashlib,json,shutil,subprocess,tempfile
LIMITS=[.25,.3,.3125,.4,.5,.75]
LABELS=['calls','zero']+[f'{kind}_{limit}' for limit in LIMITS for kind in ['all','mixed','points_inside']]+['saturated_6.5','saturated_8','saturated_16']
p=argparse.ArgumentParser();p.add_argument('--tree',type=Path,required=True);p.add_argument('--harness',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
with tempfile.TemporaryDirectory(prefix='soft-amplitude-') as t:
 d=Path(t);shutil.copytree(a.tree/'src',d/'src');(d/'benchmarks').mkdir()
 f=d/'src/distortion/soft.rs';s=f.read_text();digest=hashlib.sha256(s.encode()).hexdigest()
 instrument='''use std::sync::atomic::{AtomicU64, Ordering};
static PROFILE: [AtomicU64; 23] = [const {AtomicU64::new(0)}; 23];
fn count(i:usize,n:u64) {PROFILE[i].fetch_add(n, Ordering::Relaxed);}
pub(super) fn profile()->[u64;23] {std::array::from_fn(|i|PROFILE[i].swap(0,Ordering::Relaxed))}
'''
 s=s.replace('use table::TABLE;','use table::TABLE;\n'+instrument)
 s=s.replace('let mut sign = 1.;','''count(0,1);
    if a==0. && c==0. {count(1,1);}
    for (i,limit) in [0.25,0.3,0.3125,0.4,0.5,0.75].into_iter().enumerate() {
        let inside=([a,b,c].into_iter().filter(|v|v.abs()<=limit).count()) as u64;
        if inside==3 {count(2+i*3,1);} else if inside>0 {count(3+i*3,1);}
        count(4+i*3,inside);
    }
    for (i,limit) in [6.5,8.,16.].into_iter().enumerate() {if a>=limit || c<=-limit {count(20+i,1);}}
    let mut sign = 1.;''');f.write_text(s)
 f=d/'src/distortion.rs';f.write_text(f.read_text()+'\npub fn profile()->[u64;23] {soft::profile()}\n')
 f=d/'src/random.rs';s=f.read_text();s=s.replace('let source = SeedSource::new();\n        Self::from_seed(std::array::from_fn(|i| source.hash_one(i)))','static SEED:std::sync::atomic::AtomicU64=std::sync::atomic::AtomicU64::new(1); let n=SEED.fetch_add(1,std::sync::atomic::Ordering::Relaxed); Self::from_seed([n,n.wrapping_mul(0x9e3779b97f4a7c15),n ^ 0xdeadbeef,n.wrapping_add(42)])');f.write_text(s)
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
''';(d/'benchmarks/profile.rs').write_text(src)
 subprocess.run(['rustc','--edition=2024','-O','-A','warnings','benchmarks/profile.rs','-o','profile'],cwd=d,check=True)
 out=subprocess.check_output([str(d/'profile')],text=True);records={}
 for line in out.splitlines():
  name,values=line.split(' ',1);records[name]=dict(zip(LABELS,json.loads(values)))
 a.output.write_text(json.dumps({'soft_source_sha256':digest,'rate':48000,'seconds':6,'harness_sha256':hashlib.sha256(src.encode()).hexdigest(),'seed_instrumentation':'initialization counter seed in temporary copy','timing_measured':False,'cases':records},indent=2)+'\n')
