import os,json,subprocess,tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'analysis/.mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
OUT=ROOT/'results/crossfade-feedback';OUT.mkdir(exist_ok=True)
rate=48000;seconds=20;n=np.arange(rate*seconds);t=n/rate;event=3.;rows=[];curves={};windows={};block=6000
with tempfile.TemporaryDirectory()as td:
 tmp=Path(td)
 for signal in ['dc','tone128']:
  x=.01*np.ones(len(n))if signal=='dc'else .01*np.sin(2*np.pi*128*t);x[t>=1]=0;source=np.column_stack([x,x]);ip=tmp/'input.raw';source.astype('<f8').tofile(ip)
  for mode in ['single20','repeat50','hold-midpoint']:
   elapsed=np.maximum(t-event,0)
   if mode=='single20':alpha=np.clip((t-event)/.02,0,1)
   elif mode=='hold-midpoint':alpha=.5*np.clip((t-event)/.02,0,1)
   else:
    segment=(elapsed/.25).astype(int);u=np.clip((elapsed%.25)/.05,0,1);alpha=np.where(segment%2==0,u,1-u);alpha[t<event]=0
   for feedback in [.6,.9,.95]:
    trajectory=np.column_stack([np.full(len(n),6000.),np.full(len(n),12000.),alpha,np.full(len(n),feedback)]);tp=tmp/'trajectory.raw';trajectory.astype('<f8').tofile(tp)
    for weights in ['linear','power']:
     op=tmp/'output.raw';subprocess.run([str(ROOT/'analysis/crossfade-probe'),weights,str(ip),str(tp),str(op),'linear'],check=True)
     y=np.fromfile(op,dtype='<f8').reshape(-1,2)[:,0];assert np.all(np.isfinite(y));peaks=np.max(np.abs(y.reshape(-1,block)),axis=1);rms=np.sqrt(np.mean(y.reshape(-1,block)**2,axis=1));key=f'{signal}_{mode}_{feedback}_{weights}';curves[key]=peaks;windows[key]=y[int((event-.01)*rate):int((event+.08)*rate)]
     # Independent block recurrence: v[n]=x[n]+g*y[n], y[n]=w0*v[n-D0]+w1*v[n-D1].
     history=np.zeros(len(n)+12000);reference=np.zeros(len(n));w0=np.cos(alpha*np.pi/2)if weights=='power'else 1-alpha;w1=np.sin(alpha*np.pi/2)if weights=='power'else alpha
     for start in range(0,len(n),6000):
      end=min(start+6000,len(n));z=w0[start:end]*history[start+6000:end+6000]+w1[start:end]*history[start:end];reference[start:end]=z;history[start+12000:end+12000]=x[start:end]+feedback*z
     referror=float(np.max(np.abs(y-reference)));refscale=float(max(np.max(np.abs(reference)),1e-300));assert referror/refscale<1e-10,(key,referror/refscale)
     rows.append(dict(reference_max_abs=referror,reference_relative_max=referror/refscale,signal=signal,trajectory=mode,feedback=feedback,weights=weights,peak=float(np.max(np.abs(y))),peak_after_event=float(np.max(np.abs(y[int(event*rate):]))),last_second_peak=float(np.max(np.abs(y[-rate:]))),last_second_rms=float(np.sqrt(np.mean(y[-rate:]**2))),frozen_midpoint_gain=feedback*(2**.5 if weights=='power'else 1)))
(OUT/'metrics.json').write_text(json.dumps({'rate':rate,'seconds':seconds,'event_seconds':event,'input_seconds':1,'input_amplitude':.01,'delay_samples':[6000,12000],'output':'Wet only; the same weighted Wet is fed back','conditions':len(rows),'rows':rows},indent=2)+'\n')
np.savez_compressed(OUT/'peak-curves.npz',time=np.arange(seconds*8)/8,**curves);np.savez_compressed(OUT/'transition-windows.npz',**windows)
for mode in ['single20','repeat50','hold-midpoint']:
 for weights in ['linear','power']:
  a=next(r for r in rows if r['signal']=='tone128'and r['trajectory']==mode and r['feedback']==.95 and r['weights']==weights)
  print(mode,weights,a['peak_after_event'],a['last_second_peak'])

import sys
subprocess.run([sys.executable,str(ROOT/'analysis/plot_crossfade_feedback.py')],check=True)
