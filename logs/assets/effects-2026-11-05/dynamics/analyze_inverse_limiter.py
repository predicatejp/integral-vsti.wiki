#!/usr/bin/env python3
from pathlib import Path
import os,json,subprocess,tempfile,hashlib
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results'/'inverse-limiter';OUT.mkdir(parents=True,exist_ok=True);os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from scipy.signal import firwin,resample_poly
BIN=ROOT/'inverse-limiter'/'dynamics-bench';FS=48000;METHODS=['box','triangle','invbox','invtriangle'];DELAYS=[1,5];DEFAULT=[-18,4,6,10,100,-1,0,0];metrics={'cases':[],'binary_sha256':hashlib.sha256(BIN.read_bytes()).hexdigest()}
def db(x):return 20*np.log10(np.maximum(np.abs(x),1e-30))
def render(method,delay,x,events=None):
 with tempfile.TemporaryDirectory(dir=OUT)as d:
  d=Path(d);x.astype('<f8').tofile(d/'input');cmd=[str(BIN),'render',f'limit.{method}.max.{delay}.fixture',str(FS),str(d/'input'),str(d/'output'),str(d/'gain')]+list(map(str,DEFAULT))
  if events is not None:(d/'events').write_text('\n'.join(','.join(map(str,[at]+v))for at,v in events));cmd.append(str(d/'events'))
  meta=json.loads(subprocess.check_output(cmd,text=True));y=np.fromfile(d/'output',dtype='<f8').reshape(-1,2);g=np.fromfile(d/'gain',dtype='<f8').reshape(-1,2);assert np.isfinite(y).all();return y,g,meta
def record(kind,method,delay,x,y,g,meta,extra=None):
 row={'kind':kind,'method':method,'lookahead_ms':delay,'input_peak':float(abs(x).max()),'output_peak':float(abs(y).max()),'output_rms':float(np.sqrt(np.mean(y*y))),'gain_min':float(g.min()),'gain_max':float(g.max()),**meta};row.update(extra or{});metrics['cases'].append(row)
def fig(name):plt.tight_layout();plt.savefig(OUT/f'{name}.png',dpi=160);plt.close()
# Frequencies and analysis windows fixed before comparison.
for freq in [40,80,1000,19000]:
 t=np.arange(FS*3)/FS;v=2*np.sin(2*np.pi*freq*t+.37);x=np.column_stack((v,v));data={'input':x[-FS:]}
 for delay in DELAYS:
  for method in METHODS:
   y,g,meta=render(method,delay,x);s=np.fft.rfft(y[-FS:,0]);indices=np.arange(2*freq,len(s),freq);thd=float(np.sqrt(np.sum(abs(s[indices])**2))/abs(s[freq]));power=2*abs(s)**2;power[[0,-1]]*=.5;fund=power[freq];power[freq]=0;residual=float(np.sqrt(power.sum()/fund));record('tone',method,delay,x,y,g,meta,{'frequency':freq,'thd_ratio':thd,'noncarrier_ratio':residual,'steady_gain_ripple_db':float(np.ptp(db(g[-FS:,0]))),'steady_rms':float(np.sqrt(np.mean(y[-FS:]**2)))});key=f'{method}-{delay}';data[key+'_output']=y[-FS:];data[key+'_gain']=g[-FS:]
 np.savez_compressed(OUT/f'tone-{freq}.npz',**data)
figure,axs=plt.subplots(1,2,figsize=(12,4),sharey=True)
for ax,delay in zip(axs,DELAYS):
 for method in METHODS:
  r=[v for v in metrics['cases']if v['kind']=='tone'and v['method']==method and v['lookahead_ms']==delay and v['frequency']<19000];values=db([v['thd_ratio']for v in r]);line=ax.semilogx([v['frequency']for v in r],np.maximum(values,-130),'o-',label=method)[0];mask=values<-130
  if mask.any():ax.scatter(np.array([v['frequency']for v in r])[mask],np.full(mask.sum(),-130),marker='v',color=line.get_color())
 ax.set(xlabel='Frequency (Hz)',title=f'Lookahead {delay} ms',ylim=(-135,-35));ax.legend();ax.grid(alpha=.2)
axs[0].set_ylabel('THD (dB rel. fundamental); downward marker <= -130dB');fig('tone-comparison')
# Quiet background reveals pre-peak attenuation.
t=np.arange(FS*2)/FS;base=.1*np.sin(2*np.pi*220*t);x=np.column_stack((base,base*.8));x[int(.3*FS)]+=[4,2];select=(t>=.6)&(t<.65);x[select]+=np.column_stack((2*np.sin(2*np.pi*80*t[select]),1.5*np.sin(2*np.pi*80*t[select])));select=(t>=1)&(t<1.5);x[select]+=np.column_stack((1.8*np.sin(2*np.pi*1000*t[select]),1.8*np.sin(2*np.pi*1000*t[select])));data={'time':t,'input':x};figure,axs=plt.subplots(1,2,figsize=(12,4))
h=firwin(128*64+1,1/64,window=('kaiser',12.0))
for delay in DELAYS:
 for method in METHODS:
  y,g,meta=render(method,delay,x);reconstructed=resample_poly(y,64,1,axis=0,window=h);peak=float(abs(reconstructed[:-128*64]).max());record('transient',method,delay,x,y,g,meta,{'true_peak64':peak,'true_peak_above_ceiling_db':float(db(peak)+1),'sample_above_ceiling_db':float(db(abs(y).max())+1)});key=f'{method}-{delay}';data[key+'_output']=y;data[key+'_gain']=g
  if delay==5:axs[0].plot((t-.3)*1000,db(g[:,0]),label=method);axs[1].plot((t-.6)*1000,db(g[:,0]),label=method)
axs[0].set(xlim=(-1,12),xlabel='Time from impulse arrival (ms)',ylabel='Gain (dB)',title='Pre-peak gain, lookahead 5 ms');axs[1].set(xlim=(-5,200),xlabel='Time from 80 Hz burst arrival (ms)',title='Post-burst recovery, lookahead 5 ms')
for ax in axs:ax.legend();ax.grid(alpha=.2)
fig('transient-comparison');np.savez_compressed(OUT/'transient.npz',**data)
# Same time constant, gain-domain recovery is not the same curve.
t=np.arange(FS*2)/FS;v=np.where((t>=.3)&(t<.4),4.,.1);x=np.column_stack((v,v));data={'time':t,'input':x};plt.figure(figsize=(10,4))
for delay in DELAYS:
 for method in METHODS:
  y,g,meta=render(method,delay,x);start=int(.4*FS)+meta['latency_samples'];initial=float(g[start-1,0]);target=initial+(1-initial)*(1-1/np.e);indices=np.flatnonzero(g[start:,0]>=target);time=float(indices[0]/FS*1000);record('release-step',method,delay,x,y,g,meta,{'initial_gain':initial,'gain_63_recovery_ms':time});key=f'{method}-{delay}';data[key+'_output']=y;data[key+'_gain']=g
  if delay==1:plt.plot((t-.4-meta['latency_samples']/FS)*1000,g[:,0],label=method)
plt.xlim(-5,500);plt.xlabel('Time from delayed level fall (ms)');plt.ylabel('Linear gain');plt.title('Release control = 100 ms; domains have different recovery trajectories');plt.legend();plt.grid(alpha=.2);fig('release-comparison');np.savez_compressed(OUT/'release.npz',**data)
# Current-time ceiling and input-time preamp changes.
t=np.arange(FS*2)/FS;x=np.column_stack((1.3*np.sin(2*np.pi*80*t)+.5*np.sin(2*np.pi*1000*t),1.1*np.sin(2*np.pi*81*t)+.4*np.sin(2*np.pi*1001*t)));events=[]
for at,change in [(.25,{5:-12}),(.5,{5:-1}),(.75,{6:12}),(1.0,{6:0}),(1.25,{4:0}),(1.5,{4:300})]:
 p=DEFAULT.copy()
 for k,value in change.items():p[k]=value
 events.append((int(at*FS),p))
ceiling=np.full(len(x),10**(-1/20))
for at,p in events:ceiling[at:]=10**(p[5]/20)
data={'time':t,'input':x,'current_ceiling':ceiling};figure,axs=plt.subplots(2,1,figsize=(10,6),sharex=True)
for delay in DELAYS:
 for method in METHODS:
  y,g,meta=render(method,delay,x,events);ratio=np.max(abs(y),axis=1)/ceiling;assert ratio.max()<=1+1e-10;record('automation',method,delay,x,y,g,meta,{'maximum_sample_over_current_ceiling':float(ratio.max()),'largest_neighbor_gain_jump':float(abs(np.diff(g,axis=0)).max())});key=f'{method}-{delay}';data[key+'_output']=y;data[key+'_gain']=g
  if delay==1:axs[0].plot(t[::48],db(g[::48,0]),label=method);axs[1].plot(t[::48],ratio[::48],label=method)
axs[0].set(ylabel='Gain (dB)',title='Parameter steps, lookahead 1 ms');axs[1].set(xlabel='Time (s)',ylabel='Sample peak / current ceiling');axs[1].axhline(1,color='k',ls=':')
for ax in axs:ax.legend(ncol=4,fontsize=8);ax.grid(alpha=.2)
fig('automation-comparison');np.savez_compressed(OUT/'automation.npz',**data)
metrics['events']=events;metrics['analysis']={'rate':FS,'tone':'3s; last1s coherent FFT, no window; THD only below-Nyquist harmonics and noncarrier residual recorded separately','true_peak':'64x reconstruction, firwin(8193,1/64,Kaiser beta12), exclude final128 original samples to avoid artificial termination','ceiling':'C at current output sample, input gain applied before audio delay; no output clipping'};(OUT/'audio-metrics.json').write_text(json.dumps(metrics,indent=2)+'\n');print(json.dumps({'cases':len(metrics['cases'])}))
