#!/usr/bin/env python3
from pathlib import Path
import os,json,subprocess,tempfile,hashlib
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results'/'stereo-link';OUT.mkdir(parents=True,exist_ok=True);os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
BIN=ROOT/'stereo-link'/'dynamics-bench';BEFORE=ROOT/'compressor-followup'/'dynamics-bench';FS=48000;LINKS=['max','after','energy','independent'];METHODS=['rmsiir','rmswindow'];results={'cases':[],'equivalence':[],'binary_sha256':hashlib.sha256(BIN.read_bytes()).hexdigest(),'before_sha256':hashlib.sha256(BEFORE.read_bytes()).hexdigest()}
def db(x):return 20*np.log10(np.maximum(np.abs(x),1e-30))
def render(binary,method,link,x,rate=FS):
 with tempfile.TemporaryDirectory(dir=OUT)as d:
  d=Path(d);x.astype('<f8').tofile(d/'input');cmd=[str(binary),'render',f'comp.{method}.{link}.fixture',str(rate),str(d/'input'),str(d/'output'),str(d/'gain')];meta=json.loads(subprocess.check_output(cmd,text=True));y=np.fromfile(d/'output',dtype='<f8').reshape(-1,2);g=np.fromfile(d/'gain',dtype='<f8').reshape(-1,2);assert np.isfinite(y).all();return y,g,meta
def record(kind,method,link,x,y,g,meta,extra=None):
 selection=slice(FS,None);r={'kind':kind,'method':method,'link':link,'input_rms':float(np.sqrt(np.mean(x[selection]**2))),'output_rms':float(np.sqrt(np.mean(y[selection]**2))),'gain_mean_db':float(db(g[selection]).mean()),'gain_ripple_db':float(np.ptp(db(g[selection,0]))),'gain_imbalance_db':float(abs(db(g[selection,0])-db(g[selection,1])).max()),**meta};r.update(extra or{});results['cases'].append(r)
# Preserve every pre-existing link's waveform and gain, including the new decoupled method.
rng=np.random.default_rng(2026110504);q=rng.uniform(-2,2,(10000,2));q[8000:]=0
for rate in [44100,48000,96000]:
 for method in ['peaklog','peaklinear','rmsiir','rmswindow','gainlinear','decoupled']:
  for link in ['max','energy','independent']:
   a,ga,_=render(BEFORE,method,link,q,rate);b,gb,_=render(BIN,method,link,q,rate);exact=bool(np.array_equal(a.view('u8'),b.view('u8'))and np.array_equal(ga.view('u8'),gb.view('u8')));assert exact;results['equivalence'].append({'rate':rate,'method':method,'link':link,'frames':len(q),'bits_equal':exact})
# Phase relationship at fixed per-channel RMS.
t=np.arange(FS*3)/FS;amplitude=10**(-6/20)
for phase in [0,45,90,135,180]:
 x=amplitude*np.column_stack((np.sin(2*np.pi*1000*t),np.sin(2*np.pi*1000*t+phase*np.pi/180)));data={'input':x[-FS:]}
 for method in METHODS:
  for link in LINKS:
   y,g,meta=render(BIN,method,link,x);record('phase',method,link,x,y,g,meta,{'phase_deg':phase});data[f'{method}-{link}-output']=y[-FS:];data[f'{method}-{link}-gain']=g[-FS:]
 np.savez_compressed(OUT/f'phase-{phase}.npz',**data)
fig,axs=plt.subplots(1,2,figsize=(12,4),sharey=True)
for ax,method in zip(axs,METHODS):
 for link in LINKS:
  rows=[v for v in results['cases']if v['kind']=='phase'and v['method']==method and v['link']==link];base=rows[0]['output_rms'];ax.plot([v['phase_deg']for v in rows],[float(db(v['output_rms']/base))for v in rows],'o-',label=link)
 ax.set(xlabel='R phase relative to L (degrees)',title=method);ax.legend();ax.grid(alpha=.2)
axs[0].set_ylabel('Output RMS relative to the in-phase case (dB)');fig.tight_layout();fig.savefig(OUT/'phase-link.png',dpi=160);plt.close(fig)
# Constant individual tone levels, continuously changing stereo correlation.
t=np.arange(FS*6)/FS;x=amplitude*np.column_stack((np.sin(2*np.pi*1000*t),np.sin(2*np.pi*1000.5*t)));data={'time':t,'input':x};fig,axs=plt.subplots(2,1,figsize=(10,6),sharex=True)
for ax,method in zip(axs,METHODS):
 for link in LINKS:
  y,g,meta=render(BIN,method,link,x);record('drift',method,link,x,y,g,meta);data[f'{method}-{link}-output']=y;data[f'{method}-{link}-gain']=g;ax.plot(t[::96],db(g[::96,0]),label=link)
 ax.set(xlim=(1,6),ylabel=f'{method}\nL gain (dB)');ax.grid(alpha=.2);ax.legend(ncol=4,fontsize=8)
axs[-1].set_xlabel('Time (s)');fig.suptitle('L=1000 Hz, R=1000.5 Hz: fixed individual amplitude, changing correlation');fig.tight_layout();fig.savefig(OUT/'phase-drift.png',dpi=160);plt.close(fig);np.savez_compressed(OUT/'phase-drift.npz',**data)
# Unilateral transient: shared-gain behavior versus image movement.
t=np.arange(FS*3)/FS;base=.2*np.sin(2*np.pi*220*t);burst=.9*np.sin(2*np.pi*1000*t)*((t>=1.5)&(t<1.55));x=np.column_stack((base+burst,base));data={'time':t,'input':x};fig,axs=plt.subplots(1,2,figsize=(12,4))
for ax,method in zip(axs,METHODS):
 for link in LINKS:
  y,g,meta=render(BIN,method,link,x);record('unilateral',method,link,x,y,g,meta);data[f'{method}-{link}-output']=y;data[f'{method}-{link}-gain']=g;ax.plot(t,db(g[:,1]),label=link)
 ax.set(xlim=(1.4,2),xlabel='Time (s)',title=method);ax.legend(fontsize=8);ax.grid(alpha=.2)
axs[0].set_ylabel('R gain during L-only burst (dB)');fig.tight_layout();fig.savefig(OUT/'unilateral.png',dpi=160);plt.close(fig);np.savez_compressed(OUT/'unilateral.npz',**data)
(OUT/'audio-metrics.json').write_text(json.dumps(results,indent=2)+'\n');print(json.dumps({'equivalence':len(results['equivalence']),'audio_cases':len(results['cases'])}))
