#!/usr/bin/env python3
from pathlib import Path
import os,json,subprocess,tempfile,hashlib
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results'/'precision-buffer';OUT.mkdir(parents=True,exist_ok=True);os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
BIN=ROOT/'precision-buffer'/'dynamics-bench';METHODS=['decoupled','rmsafter','box','invbox'];DEFAULT=[-18,4,6,10,100,-1,6,0];rows=[]
def render(precision,method,rate,x,events=None):
 with tempfile.TemporaryDirectory(dir=OUT)as d:
  d=Path(d);x.astype('<f8').tofile(d/'input');cmd=[str(BIN),'render',precision,method,str(rate),str(d/'input'),str(d/'output'),str(d/'gain'),','.join(map(str,DEFAULT))]
  if events is not None:(d/'events').write_text('\n'.join(','.join(map(str,[at]+p))for at,p in events));cmd.append(str(d/'events'))
  meta=json.loads(subprocess.check_output(cmd,text=True));y=np.fromfile(d/'output',dtype='<f8').reshape(-1,2);g=np.fromfile(d/'gain',dtype='<f8').reshape(-1,2);assert np.isfinite(y).all()and np.isfinite(g).all();return y,g,meta
for rate in [44100,48000,96000]:
 t=np.arange(rate*3)/rate
 for signal in ['tone40','tone80','tone1000','tone19000','transient','stereo','automation']:
  events=None
  if signal.startswith('tone'):
   f=int(signal[4:]);v=.5*np.sin(2*np.pi*f*t+.37);x=np.column_stack((v,v))
  elif signal=='transient':
   v=.1*np.sin(2*np.pi*220*t);x=np.column_stack((v,v*.8));x[int(.3*rate)]+=[4,2];sel=(t>=.6)&(t<.65);x[sel]+=np.column_stack((2*np.sin(2*np.pi*80*t[sel]),1.5*np.sin(2*np.pi*80*t[sel])))
  else:
   x=np.column_stack((.8*np.sin(2*np.pi*73.17*t)+.3*np.sin(2*np.pi*1000*t),.7*np.sin(2*np.pi*83.39*t)+.4*np.sin(2*np.pi*1001*t)))
   if signal=='automation':
    events=[]
    for at,updates in [(.25,{0:-30,5:-12}),(.5,{0:-12,5:-1}),(.75,{3:0,4:0,6:12}),(1.0,{3:10,4:100,6:0}),(1.25,{1:8,2:0,7:12}),(1.5,{1:2,2:12,4:1000,7:0}),(2.0,{0:-18,1:4,2:6,3:10,4:100,5:-1,6:6,7:0})]:
     p=DEFAULT.copy();p=[updates.get(k,v)for k,v in enumerate(p)];events.append((int(at*rate),p))
  quantized=x.astype(np.float32).astype(np.float64);data={'input':quantized};ceiling=np.full(len(x),10**(-1/20))
  for at,p in events or[]:ceiling[at:]=10**(p[5]/20)
  for method in METHODS:
   a,ga,ma=render('f64',method,rate,x,events);data[method+'_f64']=a;data[method+'_gain_f64']=ga
   for policy in (['f32','mixed']if method in ['box','invbox']else['f32']):
    b,gb,mb=render(policy,method,rate,x,events);error=b-a;worst=np.unravel_index(np.argmax(abs(error)),error.shape);row={'rate':rate,'signal':signal,'method':method,'policy':policy,'frames':len(x),'maximum_input_quantization_error':float(abs(x-quantized).max()),'maximum_absolute_error':float(abs(error).max()),'rms_error':float(np.sqrt(np.mean(error*error))),'maximum_gain_error':float(abs(gb-ga).max()),'worst_frame':int(worst[0]),'worst_channel':int(worst[1]),'peak_f64':float(abs(a).max()),'peak_candidate':float(abs(b).max()),'state_bytes_f64':ma['state_bytes'],'state_bytes_candidate':mb['state_bytes'],'latency_samples':ma['latency_samples'],'finite':True}
    if method in ['box','invbox']:row.update({'maximum_sample_over_current_ceiling_f64':float((np.max(abs(a),axis=1)/ceiling).max()),'maximum_sample_over_current_ceiling_candidate':float((np.max(abs(b),axis=1)/ceiling).max())})
    rows.append(row);data[method+'_'+policy]=b;data[method+'_gain_'+policy]=gb
  np.savez_compressed(OUT/f'{signal}-{rate}.npz',**data)
fig,axs=plt.subplots(1,2,figsize=(12,4))
for method in METHODS:
 for policy in (['f32','mixed']if method in ['box','invbox']else['f32']):
  r=[v for v in rows if v['method']==method and v['policy']==policy];axs[0].plot(range(len(r)),[20*np.log10(max(v['maximum_absolute_error'],1e-30))for v in r],'o-',label=method+'/'+policy);axs[1].plot(range(len(r)),[20*np.log10(max(v['rms_error'],1e-30))for v in r],'o-',label=method+'/'+policy)
for ax,metric in zip(axs,['Maximum absolute difference','RMS difference']):ax.set(xlabel='Condition: rate × 7 fixed inputs',ylabel='dBFS',title=metric);ax.legend();ax.grid(alpha=.2)
fig.tight_layout();fig.savefig(OUT/'numerical-error.png',dpi=160);plt.close(fig)
fig,ax=plt.subplots(figsize=(9,4));x=np.arange(len(METHODS));width=.25
for side,offset in [('f64',-1),('f32',0),('mixed',1)]:
 values=[]
 for m in METHODS:
  match=next((v for v in rows if v['method']==m and v['rate']==48000 and (side=='f64'or v['policy']==side)),None);values.append(0 if match is None else match['state_bytes_f64'if side=='f64'else'state_bytes_candidate'])
 ax.bar(x+offset*width,values,width,label=side)
ax.set_xticks(x,METHODS);ax.set(ylabel='Owned bytes: component + heap',title='Prototype state at48kHz; mixed uses f64 moving sum only');ax.legend();fig.tight_layout();fig.savefig(OUT/'state-bytes.png',dpi=160);plt.close(fig)
result={'rows':rows,'binary_sha256':hashlib.sha256(BIN.read_bytes()).hexdigest(),'methods':METHODS,'rates':[44100,48000,96000],'controls':DEFAULT,'input':'Both implementations receive identical f32-rounded input values; reference widens these values to f64','signal_order':['tone40','tone80','tone1000','tone19000','transient','stereo','automation']};(OUT/'audio-metrics.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({'cases':len(rows),'max_absolute_error':max(v['maximum_absolute_error']for v in rows)}))
