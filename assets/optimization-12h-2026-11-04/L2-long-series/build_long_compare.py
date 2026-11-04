from pathlib import Path
import argparse,subprocess,hashlib,shutil,json
p=argparse.ArgumentParser();p.add_argument('--before',type=Path,required=True);p.add_argument('--after',type=Path,required=True);p.add_argument('--output',type=Path,required=True);p.add_argument('--main-source',type=Path,default=Path(__file__).resolve().parent/'long-differential.rs');a=p.parse_args();a.output=a.output.resolve();a.output.mkdir(parents=True,exist_ok=True)
modules=['abi','distortion','envelope','filter','float_mode','oscillator','parameters','random','synth','voice','volume'];heads=[];meta={}
for side in ['before','after']:
 tree=getattr(a,side);dest=a.output/side;shutil.copytree(tree/'src',dest,dirs_exist_ok=True)
 meta[side]={'commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=tree,text=True).strip(),'source_sha256':hashlib.sha256(b''.join(f.relative_to(tree).as_posix().encode()+b'\0'+f.read_bytes()for f in sorted((tree/'src').rglob('*'))if f.is_file())).hexdigest()}
 for f in dest.rglob('*.rs'):f.write_text(f.read_text().replace('crate::',f'crate::{side}::'))
 r=dest/'random.rs';s=r.read_text();old='let source = SeedSource::new();\n        Self::from_seed(std::array::from_fn(|i| source.hash_one(i)))';new='static SEED: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(1); let n=SEED.fetch_add(1,std::sync::atomic::Ordering::Relaxed); Self::from_seed([n, n.wrapping_mul(0x9e3779b97f4a7c15), n ^ 0xdeadbeef, n.wrapping_add(42)])';assert old in s;r.write_text(s.replace(old,new))
 heads.append('mod '+side+' {\n'+'\n'.join(f'#[path="{dest/m}.rs"] pub mod {m};'for m in modules)+'\n}')
meta['harness_sha256']=hashlib.sha256(a.main_source.read_bytes()).hexdigest()
source='#![allow(dead_code, unused_imports)]\n'+'\n'.join(heads)+'\n'+a.main_source.read_text();(a.output/'main.rs').write_text(source)
subprocess.run(['rustc','--edition=2024','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(a.output/'main.rs'),'-o',str(a.output/'compare')],check=True)
(a.output/'metadata.json').write_text(json.dumps(meta,indent=2)+'\n')
