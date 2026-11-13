from pathlib import Path
import subprocess,json,hashlib,numpy as np
r=Path('<experiment>');head=(r/'baseline/benchmarks/standard.rs').read_text().split('\nuse std::')[0]
meta={'kind':'C28 Effects differential lifecycle review','rates':[44100,48000,96000],'scope':'90 fields, individual and simultaneous normalized updates, slot swaps, all seven types, reset, tempo, failed and repeated prepare, sample and block lengths0/1/2/3/17/64/65/256','rustc':subprocess.check_output(['rustc','-vV'],text=True),'implementations':{}}
flags=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
for side,tree in [('before','baseline'),('after','snapshots/c28-lazy-adaa')]:
 p=r/f'review-c28-effects-{side}.rs';p.write_text(head.replace('../src/',str(r/tree/'src')+'/')+'\n'+(r/'review-c28-effects-driver.rs').read_text());b=r/f'review-c28-effects-{side}'; raw=r/f'review-c28-effects-{side}.f64'
 f=flags+(['--cfg','old']if side=='before'else[])
 subprocess.run(['rustc',*f,str(p),'-o',str(b)],check=True)
 with raw.open('wb')as out:subprocess.run([str(b)],stdout=out,check=True)
 h=hashlib.sha256()
 for path in sorted((r/tree/'src').rglob('*')):
  if path.is_file():h.update(path.relative_to(r/tree).as_posix().encode()+b'\0');h.update(path.read_bytes())
 meta['implementations'][side]={'commit':subprocess.check_output(['git','-c','gc.auto=0','-c','maintenance.auto=false','-C',str(r/tree),'rev-parse','HEAD'],text=True).strip(),'source_sha256':h.hexdigest(),'probe_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'binary_sha256':hashlib.sha256(b.read_bytes()).hexdigest(),'flags':f,'raw_sha256':hashlib.sha256(raw.read_bytes()).hexdigest()}
a=np.fromfile(r/'review-c28-effects-before.f64',dtype='<f8');b=np.fromfile(r/'review-c28-effects-after.f64',dtype='<f8');assert a.shape==b.shape
d=b-a;bit=a.view('u8')!=b.view('u8');meta['result']={'frames':len(a)//2,'peak_difference':float(np.max(abs(d))),'rms_difference':float(np.sqrt(np.mean(d*d))),'bit_differences':int(bit.sum()),'numeric_differences':int((d!=0).sum()),'peak_output':float(np.max(abs(a)))}
print(json.dumps(meta['result'],indent=2));(r/'results/c28-effects-review-audio.json').write_text(json.dumps(meta,indent=2)+'\n')
if bit.any():
 idx=np.flatnonzero(bit)[:30];(r/'results/c28-effects-review-differences.csv').write_text('channel_sample,before,after,before_hex,after_hex\n'+'\n'.join(f'{i},{a[i]:.17e},{b[i]:.17e},{a.view("u8")[i]:016x},{b.view("u8")[i]:016x}'for i in idx)+'\n')
(r/'review-c28-effects-before.f64').unlink();(r/'review-c28-effects-after.f64').unlink()
