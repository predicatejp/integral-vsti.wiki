from pathlib import Path
import os,subprocess,json,hashlib,time,numpy as np
r=Path('<experiment>');head=(r/'baseline/benchmarks/standard.rs').read_text().split('\nuse std::')[0];driver=(r/'review-c28-effects-driver.rs').read_text();flags=json.loads((r/'results/effects-e73-compressor-chain.metadata.json').read_text())['targets']['windows']['flags'];env=dict(os.environ,LD_LIBRARY_PATH='<llvm-root>/usr/lib/x86_64-linux-gnu');wine=r/'profiling-tools/wine11/opt/wine-stable/bin/wine';server=wine.with_name('wineserver');wenv=dict(env,WINEPREFIX=str(r/'wine-effects-boundary-prefix'),WINESERVER=str(server),WINEDEBUG='-all',WINEDLLOVERRIDES='winemenubuilder.exe=d',WINEARCH='win64')
meta={'kind':'C31 Windows Effects differential lifecycle review','rates':[44100,48000,96000],'scope':'same90field lifecycle driver as C28 Linux, 748509frames','rustc':subprocess.check_output(['rustc','-vV'],text=True),'platform':'Windows x86_64 MSVC static CRT via Wine11','implementations':{}}
try:
 for side,tree in [('before','baseline'),('after','snapshots/c31-cutoff-cache')]:
  p=r/f'review-c31-effects-{side}.rs';p.write_text(head.replace('../src/',str(r/tree/'src')+'/')+'\n'+driver);binary=r/f'review-c31-effects-{side}.exe';raw=r/f'review-c31-effects-{side}.f64';log=r/f'results/c31-effects-review-{side}.log';f=flags+(['--cfg','old']if side=='before'else[]);subprocess.run(['rustc',*f,str(p),'-o',str(binary)],env=env,check=True);start=time.time_ns()
  with raw.open('wb')as out,log.open('w')as err:subprocess.run([str(wine),str(binary)],stdout=out,stderr=err,env=wenv,check=True)
  h=hashlib.sha256()
  for path in sorted((r/tree/'src').rglob('*')):
   if path.is_file():h.update(path.relative_to(r/tree).as_posix().encode()+b'\0');h.update(path.read_bytes())
  meta['implementations'][side]={'commit':subprocess.check_output(['git','-c','gc.auto=0','-c','maintenance.auto=false','-C',str(r/tree),'rev-parse','HEAD'],text=True).strip(),'source_sha256':h.hexdigest(),'probe_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'binary_sha256':hashlib.sha256(binary.read_bytes()).hexdigest(),'raw_sha256':hashlib.sha256(raw.read_bytes()).hexdigest(),'flags':f,'started_unix_ns':start,'finished_unix_ns':time.time_ns(),'summary':log.read_text()}
finally:subprocess.run([str(server),'-k'],env=wenv,check=False)
a=np.fromfile(r/'review-c31-effects-before.f64',dtype='<f8');b=np.fromfile(r/'review-c31-effects-after.f64',dtype='<f8');assert a.shape==b.shape;difference=b-a;bit=a.view('u8')!=b.view('u8');frames=len(a)//2;meta['result']={'frames':frames,'peak_difference':float(np.max(abs(difference))),'rms_difference':float(np.sqrt(np.mean(difference*difference))),'bit_differences':int(bit.sum()),'numeric_differences':int((difference!=0).sum()),'peak_output':float(np.max(abs(a)))};meta['by_rate']=[]
for rate,idx in zip(meta['rates'],np.array_split(np.arange(len(a)),3)):
 x=difference[idx];meta['by_rate'].append({'rate_hz':rate,'frames':len(idx)//2,'peak_difference':float(np.max(abs(x))),'rms_difference':float(np.sqrt(np.mean(x*x))),'bit_differences':int(bit[idx].sum())})
print(json.dumps(meta['result'],indent=2));(r/'results/c31-effects-review-windows.json').write_text(json.dumps(meta,indent=2)+'\n')
if bit.any():
 idx=np.flatnonzero(bit)[:30];(r/'results/c31-effects-review-differences.csv').write_text('channel_sample,before,after,before_hex,after_hex\n'+'\n'.join(f'{i},{a[i]:.17e},{b[i]:.17e},{a.view("u8")[i]:016x},{b.view("u8")[i]:016x}'for i in idx)+'\n')
(r/'review-c31-effects-before.f64').unlink();(r/'review-c31-effects-after.f64').unlink()
