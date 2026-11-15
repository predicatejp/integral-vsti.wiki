from pathlib import Path
import os,subprocess,json,hashlib,shutil,time,argparse
p=argparse.ArgumentParser(description='Build both VST3 libraries in a new target directory and verify immutable source')
for name in ['source','target','output','logs','cross-tools','llvm-root','xwin-cache','x11-root']:p.add_argument('--'+name,type=Path,required=True)
p.add_argument('--commit',required=True);p.add_argument('--name',default='baseline');p.add_argument('--cpu',type=int,default=4);a=p.parse_args()
os.sched_setaffinity(0,{a.cpu})
source=a.source.resolve();target=a.target.resolve();out=a.output.resolve();logs=a.logs.resolve();logs.mkdir(parents=True,exist_ok=True);out.mkdir(parents=True,exist_ok=True)
assert not target.exists(),'Independent target must be new'
def capture(*args):return subprocess.check_output(args,cwd=source,text=True).strip()
def snapshot():
 files={};h=hashlib.sha256()
 for name in sorted(capture('git','ls-files').splitlines()):
  p=source/name
  if not p.is_file():continue
  b=p.read_bytes();files[name]=hashlib.sha256(b).hexdigest();h.update(name.encode()+b'\0'+b)
 return {'commit':capture('git','rev-parse','HEAD'),'status':capture('git','status','--porcelain'),'source_sha256':h.hexdigest(),'files':files}
before=snapshot();assert before['commit']==a.commit and not before['status']
env=os.environ.copy();env['CARGO_TARGET_DIR']=str(target);env['CARGO_BUILD_JOBS']='1';env['PATH']=str(a.cross_tools/'bin')+':'+str(a.llvm_root/'usr/lib/llvm-19/bin')+':'+env['PATH'];env['LD_LIBRARY_PATH']=str(a.llvm_root/'usr/lib/x86_64-linux-gnu');env['XWIN_CACHE_DIR']=str(a.xwin_cache)
metadata={'before':before,'rustc':capture('rustc','-Vv'),'affinity':sorted(os.sched_getaffinity(0)),'builds':{}}
for name,cmd,artifact,suffix in [('windows',['cargo','xwin','build','--release','--locked','--lib','--target','x86_64-pc-windows-msvc','-j','1','-vv'],target/'x86_64-pc-windows-msvc/release/sample_vsti.dll','dll'),('linux',['cargo','build','--release','--locked','--lib','--target','x86_64-unknown-linux-gnu','-j','1','-vv'],target/'x86_64-unknown-linux-gnu/release/libsample_vsti.so','so')]:
 current=env.copy()
 if name=='linux':
  current.update(CPATH=str(a.x11_root/'usr/include'),LIBRARY_PATH=str(a.x11_root/'usr/lib/x86_64-linux-gnu'),PKG_CONFIG_PATH=str(a.x11_root/'usr/lib/x86_64-linux-gnu/pkgconfig'),PKG_CONFIG_SYSROOT_DIR=str(a.x11_root))
 log=logs/(name+'.log');start=time.time()
 with log.open('w')as f:result=subprocess.run(cmd,cwd=source,env=current,stdout=f,stderr=subprocess.STDOUT)
 assert result.returncode==0,(name,result.returncode)
 text=log.read_text();assert 'Compiling sample-vsti v0.1.0' in text,name
 after=snapshot();assert after==before,'Source changed during build'
 saved=out/(a.name+'.'+suffix);shutil.copy2(artifact,saved)
 info=list((target/('x86_64-pc-windows-msvc/release/build' if name=='windows'else'x86_64-unknown-linux-gnu/release/build')).glob('sample-vsti-*/out/build-info.json'));assert len(info)==1,info
 build_info=json.loads(info[0].read_text());assert build_info['commit']==before['commit'] and not build_info['dirty'],build_info
 metadata['builds'][name]={'command':cmd,'elapsed_seconds':time.time()-start,'returncode':result.returncode,'compiled_sample_vsti':True,'artifact':saved.name,'bytes':saved.stat().st_size,'sha256':hashlib.sha256(saved.read_bytes()).hexdigest(),'log_sha256':hashlib.sha256(log.read_bytes()).hexdigest(),'build_info':build_info,'source_unchanged':True}
 (logs/'metadata.json').write_text(json.dumps(metadata,indent=2)+'\n');print(name,json.dumps(metadata['builds'][name]),flush=True)
metadata['after']=snapshot();(logs/'metadata.json').write_text(json.dumps(metadata,indent=2)+'\n')
