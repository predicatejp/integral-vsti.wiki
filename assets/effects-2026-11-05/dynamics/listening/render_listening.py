#!/usr/bin/env python3
from pathlib import Path
import hashlib,json,os,struct,subprocess,tempfile
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'results'/'listening';OUT.mkdir(parents=True,exist_ok=True)
os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
FS=48000;TARGET=6.;ACTIVE_DB=-45.;ITERATIONS=22
METHODS=[('peaklog','comp.peaklog.max.listen','stereo-link'),('peaklinear','comp.peaklinear.max.listen','stereo-link'),('rmsiir','comp.rmsiir.after.listen','stereo-link'),('rmswindow','comp.rmswindow.after.listen','stereo-link'),('decoupled','comp.decoupled.max.listen','stereo-link'),('box','limit.box.max.5.listen','inverse-limiter'),('invbox','limit.invbox.max.5.listen','inverse-limiter')]
def db(x):return 20*np.log10(np.maximum(np.abs(x),1e-30))
def part(name):
 t=np.arange(FS*5)/FS
 if name=='pluck':
  x=np.zeros((len(t),2));freqs=[220.,277.182631,329.627557,293.664768,246.941651,329.627557,220.,277.182631]
  for k,f in enumerate(freqs):
   u=t-k*.6;mask=u>=0;v=np.maximum(u,0);env=(1-np.exp(-v*1800))*np.exp(-v*7)*mask
   for h in range(1,9):
    x[:,0]+=env*np.sin(2*np.pi*f*h*v)/h**1.25
    x[:,1]+=env*np.sin(2*np.pi*f*h*v+.03*h)/h**1.25
  return .55*x
 if name=='chord':
  env=np.minimum(t/.03,1)*np.minimum((5-t)/.15,1)*(.65+.35*np.cos(2*np.pi*.6*t));x=np.zeros((len(t),2))
  for f in [220.,277.182631,329.627557]:
   for h in range(1,5):
    x[:,0]+=np.sin(2*np.pi*f*h*t)/(3*h**1.5)
    x[:,1]+=np.sin(2*np.pi*(f+.25)*h*t)/(3*h**1.5)
  return .72*env[:,None]*x
 if name=='bass':
  x=np.zeros((len(t),2))
  for k,f in enumerate([55.,55.,73.416192,65.406391,55.,82.406889,73.416192,55.]):
   u=t-k*.6;v=np.maximum(u,0);env=(1-np.exp(-v*900))*np.exp(-v*3)*(u>=0)
   value=sum(np.sin(2*np.pi*f*h*v)/h**1.6 for h in range(1,6));x+=np.column_stack((value,.93*value))*env[:,None]*.58
  return x
 raise ValueError(name)
sections=[];parts=[np.zeros((FS//4,2))];pos=len(parts[0])
for name in ['pluck','chord','bass']:
 p=part(name);sections.append({'name':name,'start_frame':pos,'end_frame':pos+len(p)});parts +=[p,np.zeros((FS//2,2))];pos+=len(p)+FS//2
x=np.vstack(parts);input_scale=.8/np.max(np.abs(x));x*=input_scale
active=np.zeros(len(x),dtype=bool)
for start in range(0,len(x),FS//200):
 stop=min(len(x),start+FS//200);active[start:stop]=db(np.sqrt(np.mean(x[start:stop]**2)))>=ACTIVE_DB
with tempfile.TemporaryDirectory(dir=OUT)as directory:
 d=Path(directory);x.astype('<f8').tofile(d/'input')
 def render(case,folder,value):
  islim=folder=='inverse-limiter';params=[-18 if islim else value,4,6,10,100,-1,value if islim else 0,0]
  cmd=[str(ROOT/folder/'dynamics-bench'),'render',case,str(FS),str(d/'input'),str(d/'output'),str(d/'gain'),*map(str,params)]
  meta=json.loads(subprocess.check_output(cmd,text=True));y=np.fromfile(d/'output',dtype='<f8').reshape(-1,2);g=np.fromfile(d/'gain',dtype='<f8').reshape(-1,2)
  assert np.isfinite(y).all()and np.isfinite(g).all();return y,g,meta
 def aligned_gain(g,latency):
  aligned=np.ones_like(g)
  if latency:aligned[:-latency]=g[latency:]
  else:aligned=g
  return aligned
 outputs={'dry':x.copy()};gains={'dry':np.ones_like(x)};rows=[]
 for name,case,folder in METHODS:
  islim=folder=='inverse-limiter';lo,hi=(0.,42.)if islim else(-60.,0.);steps=[]
  for _ in range(ITERATIONS):
   value=(lo+hi)/2;y,g,meta=render(case,folder,value);gr=float(np.mean(-db(aligned_gain(g,meta['latency_samples'])[active])));steps.append({'value_db':value,'mean_gr_db':gr})
   if (gr<TARGET)==islim:lo=value
   else:hi=value
  value=(lo+hi)/2;y,g,meta=render(case,folder,value);ga=aligned_gain(g,meta['latency_samples']);gr=float(np.mean(-db(ga[active])))
  assert abs(gr-TARGET)<3e-5
  # Remove only the known input boost, then apply the common six-dB makeup.
  correction_db=TARGET-(value if islim else 0);corrected=y*10**(correction_db/20)
  # Align the known integer lookahead for A/B listening; retain the raw output in NPZ.
  latency=meta['latency_samples'];aligned=np.zeros_like(corrected)
  if latency:aligned[:-latency]=corrected[latency:]
  else:aligned=corrected
  outputs[name]=aligned;gains[name]=ga
  assert np.array_equal(g[:,0],g[:,1])
  np.savez_compressed(OUT/f'{name}.npz',raw_output=y,gain=g[:,0])
  rows.append({'name':name,'case_id':case,'source':folder+'/main.rs','binary_sha256':hashlib.sha256((ROOT/folder/'dynamics-bench').read_bytes()).hexdigest(),'calibration':steps,'threshold_db':-18 if islim else value,'input_gain_db':value if islim else 0,'output_correction_db':correction_db,'mean_gr_db':gr,**meta})
np.savez_compressed(OUT/'input.npz',input=x,active=active)
trim=.8/max(float(np.max(np.abs(y)))for y in outputs.values())
def wav(path,y):
 data=np.asarray(y,dtype='<f4').tobytes();fmt=struct.pack('<HHIIHH',3,2,FS,FS*8,8,32);fact=struct.pack('<I',len(y));body=b'WAVE'+b'fmt '+struct.pack('<I',len(fmt))+fmt+b'fact'+struct.pack('<I',4)+fact+b'data'+struct.pack('<I',len(data))+data;path.write_bytes(b'RIFF'+struct.pack('<I',len(body))+body)
metrics=[]
for index,(name,y)in enumerate(outputs.items()):
 filename=f'{index:02d}-{name}.wav';wav(OUT/filename,y*trim);segments=[]
 for s in sections:
  sl=slice(s['start_frame'],s['end_frame']);segments.append({'name':s['name'],'rms_dbfs':float(db(np.sqrt(np.mean((y[sl]*trim)**2)))),'peak_dbfs':float(db(np.max(np.abs(y[sl]*trim)))),'mean_gr_db':float(np.mean(-db(gains[name][sl][active[sl]])))})
 metrics.append({'name':name,'file':filename,'bytes':(OUT/filename).stat().st_size,'sha256':hashlib.sha256((OUT/filename).read_bytes()).hexdigest(),'sections':segments})
fig,axs=plt.subplots(3,1,figsize=(12,8),sharey=True)
for ax,s in zip(axs,sections):
 for name,g in gains.items():
  if name=='dry':continue
  start=s['start_frame'];stop=s['end_frame'];width=FS//200;values=-db(g[start:stop,0]).reshape(-1,width).mean(axis=1);t=np.arange(len(values))/200
  ax.plot(t,values,label=name,lw=.9)
 ax.set(title=s['name'],xlabel='Time within section (s)',ylabel='Gain reduction (dB)');ax.grid(alpha=.2)
axs[0].legend(ncol=4,fontsize=8);fig.tight_layout();fig.savefig(OUT/'gain-reduction.png',dpi=150);plt.close(fig)
fig,axs=plt.subplots(1,2,figsize=(12,4))
for s in sections:
 vals=[next(v for v in m['sections']if v['name']==s['name'])for m in metrics]
 axs[0].plot([m['name']for m in metrics],[v['rms_dbfs']for v in vals],'o-',label=s['name']);axs[1].plot([m['name']for m in metrics],[v['peak_dbfs']for v in vals],'o-',label=s['name'])
for ax,label in zip(axs,['RMS level (dBFS)','Sample peak (dBFS)']):ax.set(ylabel=label);ax.tick_params(axis='x',rotation=30);ax.grid(alpha=.2);ax.legend()
fig.suptitle('Same mean gain reduction does not imply equal RMS loudness');fig.tight_layout();fig.savefig(OUT/'levels.png',dpi=150);plt.close(fig)
result={'sample_rate':FS,'frames':len(x),'seconds':len(x)/FS,'input_scale':input_scale,'active_rule':{'block_frames':FS//200,'minimum_rms_dbfs':ACTIVE_DB,'active_frames':int(active.sum())},'target_mean_gr_db':TARGET,'calibration_iterations':ITERATIONS,'compressor':{'ratio':4,'knee_db':6,'attack_ms':10,'release_ms':100,'makeup_db':0},'limiter':{'lookahead_ms':5,'ceiling_db':-1,'release_ms':100},'sections':sections,'common_output_trim':trim,'common_output_trim_db':float(db(trim)),'alignment':'Each limiter output shifted earlier by its integer latency for listening; raw output retained in NPZ. Ending padding exceeds latency.','methods':rows,'audio':metrics}
(OUT/'listening.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({'files':len(metrics),'seconds':len(x)/FS,'trim_db':float(db(trim)),'calibration_max_error_db':max(abs(r['mean_gr_db']-TARGET)for r in rows)}))
