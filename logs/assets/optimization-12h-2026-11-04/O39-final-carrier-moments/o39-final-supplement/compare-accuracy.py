"""Compare prebuilt O39 fixtures, preserving sample alignment and full-scale amplitude."""
from pathlib import Path
import argparse,hashlib,json,os,subprocess,tempfile,time
import numpy as np
p=argparse.ArgumentParser();p.add_argument('prepared',type=Path);p.add_argument('output',type=Path);a=p.parse_args();meta=json.loads(a.prepared.read_text());a.output.mkdir(parents=True,exist_ok=True)
for side in ['before','after']:
 binary=Path(meta['accuracy'][side]['binary']);assert hashlib.sha256(binary.read_bytes()).hexdigest()==meta['accuracy'][side]['binary_sha256']
report={'base':meta['base'],'final_reference_commit':meta['final_reference_commit'],'accuracy_binaries':{k:{kk:vv for kk,vv in meta['accuracy'][k].items()if kk!='binary'}for k in ['before','after']},'affinity':sorted(os.sched_getaffinity(0)),'criterion':'max absolute stereo sample error < 0.001, no time alignment, amplitude fitting, or clipping','fixtures':{},'cases':[]};worst={};start=time.monotonic()
for fixture,plan in meta['fixtures'].items():
 fixture_start=time.monotonic();rows=[]
 for rate in plan['planned_rates']:
  with tempfile.TemporaryDirectory(prefix='o39-audio-')as tmp:
   dirs={side:Path(tmp)/side for side in ['before','after']}
   for side,d in dirs.items():
    d.mkdir();env=os.environ.copy();env['SAMPLE_VSTI_ACCURACY_FIXTURE']=fixture
    subprocess.run([meta['accuracy'][side]['binary'],str(d),str(rate),str(plan['planned_seconds']),'256'],check=True,env=env)
   files=sorted(dirs['before'].glob('*.f64'));assert {x.name for x in files}=={x.name for x in dirs['after'].glob('*.f64')}
   for path in files:
    x=np.fromfile(path,dtype='<f8').reshape(-1,2);y=np.fromfile(dirs['after']/path.name,dtype='<f8').reshape(-1,2);assert x.shape==y.shape and np.isfinite(x).all()and np.isfinite(y).all()
    error=y-x;absolute=np.abs(error);xf=x.astype(np.float32);yf=y.astype(np.float32);error32=yf.astype(np.float64)-xf.astype(np.float64);absolute32=np.abs(error32);peak=float(absolute.max());peak32=float(absolute32.max());refpeak=float(np.abs(x).max());flat=int(absolute.argmax());flat32=int(absolute32.argmax());frame,ch=divmod(flat,2);frame32,ch32=divmod(flat32,2)
    item={'fixture':fixture,'case':path.stem.rsplit('-',1)[0],'rate':rate,'seconds':plan['planned_seconds'],'peak_error':peak,'peak_error_f32':peak32,'rms_error':float(np.sqrt(np.mean(error*error))),'reference_peak':refpeak,'reference_rms':float(np.sqrt(np.mean(x*x))),'relative_peak_error':peak/refpeak if refpeak else None,'relative_peak_error_f32':peak32/refpeak if refpeak else None,'pass_target':peak<.001,'pass_target_f32':peak32<.001,'exceeding_samples_f64':int(np.count_nonzero(absolute>=.001)),'exceeding_samples_f32':int(np.count_nonzero(absolute32>=.001)),'compared_channel_samples':int(x.size),'identical':bool(np.array_equal(x,y)),'bit_identical':bool(np.array_equal(x.view(np.uint64),y.view(np.uint64))),'signed_zero_differences':int(np.count_nonzero((x==0)&(y==0)&(np.signbit(x)!=np.signbit(y)))),'maximum_f64':{'frame':frame,'channel':ch,'before':float(x[frame,ch]),'after':float(y[frame,ch])},'maximum_f32':{'frame':frame32,'channel':ch32,'before':float(xf[frame32,ch32]),'after':float(yf[frame32,ch32])}}
    rows.append(item);report['cases'].append(item)
    for precision,value,at,c in [('f64',peak,frame,ch),('f32',peak32,frame32,ch32)]:
     if precision not in worst or value>worst[precision]['peak']:
      lo=max(0,at-256);hi=min(len(x),at+257);worst[precision]={'peak':value,'fixture':fixture,'case':item['case'],'rate':rate,'frame':at,'channel':c,'start_frame':lo,'before':x[lo:hi].tolist(),'after':y[lo:hi].tolist()}
  print(json.dumps({'fixture':fixture,'rate':rate,'completed':len(report['cases']),'max_f64':max(r['peak_error']for r in rows),'max_f32':max(r['peak_error_f32']for r in rows)}),flush=True)
 assert len(rows)==plan['planned_comparisons'],(fixture,len(rows),plan)
 report['fixtures'][fixture]={'comparisons':len(rows),'elapsed_seconds':time.monotonic()-fixture_start,'max_f64':max(r['peak_error']for r in rows),'max_f32':max(r['peak_error_f32']for r in rows),'failed_cases_f64':sum(not r['pass_target']for r in rows),'failed_cases_f32':sum(not r['pass_target_f32']for r in rows),'exceeding_samples_f64':sum(r['exceeding_samples_f64']for r in rows),'exceeding_samples_f32':sum(r['exceeding_samples_f32']for r in rows)}
 report['elapsed_seconds']=time.monotonic()-start;report['complete']=len(report['fixtures'])==len(meta['fixtures']);(a.output/'audio.json').write_text(json.dumps(report,indent=2,allow_nan=False)+'\n');(a.output/'worst-windows.json').write_text(json.dumps(worst,indent=2,allow_nan=False)+'\n')
print(json.dumps(report['fixtures'],indent=2),flush=True)
