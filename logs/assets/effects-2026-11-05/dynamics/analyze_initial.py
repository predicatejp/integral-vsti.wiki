#!/usr/bin/env python3
"""Reproducible initial acoustic comparisons of independent Rust dynamics prototypes."""
import os
os.environ.setdefault('MPLCONFIGDIR',str(__import__('pathlib').Path(__file__).resolve().parent/'results'/'mplconfig'))
import json,hashlib,subprocess,tempfile
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from scipy.signal import resample_poly, firwin
from functools import lru_cache
ROOT=Path(__file__).resolve().parent; OUT=ROOT/'results'/'initial-audio';OUT.mkdir(parents=True,exist_ok=True)
BIN=ROOT/'prototype'/'dynamics-bench'; FS=48000
CM=['peaklog','peaklinear','rmsiir','rmswindow','gainlinear'];CL=['Peak -> dB AR','Linear peak AR','IIR RMS + dB AR','Window RMS + dB AR','Peak -> linear-gain AR']
LM=[('instant',0),('box',1),('triangle',1),('compensated',1),('box',5),('triangle',5),('compensated',5)]
DEFAULT=[-18,4,6,10,100,-1,0,0]
metrics={'rate':FS,'precision':'f64','source_sha256':{p.name:hashlib.sha256(p.read_bytes()).hexdigest()for p in [ROOT/'prototype'/'main.rs',ROOT/'prototype'/'dynamics.rs']},'binary_sha256':hashlib.sha256(BIN.read_bytes()).hexdigest(),'cases':{}}
def render(case,x,settings=None,events=None,rate=FS):
    with tempfile.TemporaryDirectory(prefix='dynamics-',dir=OUT)as d:
        d=Path(d);np.asarray(x,dtype='<f8').tofile(d/'input.f64')
        cmd=[str(BIN),'render',case,str(rate),str(d/'input.f64'),str(d/'output.f64'),str(d/'gain.f64')]
        if settings is not None or events is not None:cmd+=list(map(str,settings or DEFAULT))
        if events is not None:
            (d/'events.csv').write_text('\n'.join(','.join(map(str,[at]+v))for at,v in events)+'\n');cmd.append(str(d/'events.csv'))
        meta=json.loads(subprocess.check_output(cmd,text=True));y=np.fromfile(d/'output.f64',dtype='<f8').reshape(-1,2);g=np.fromfile(d/'gain.f64',dtype='<f8').reshape(-1,2)
        assert np.isfinite(y).all()and np.isfinite(g).all()
        return y,g,meta
def db(value):return 20*np.log10(np.maximum(np.abs(value),1e-15))
def savefig(name):plt.tight_layout();plt.savefig(OUT/f'{name}.png',dpi=160);plt.close()
@lru_cache(None)
def reconstruction_filter(factor):return firwin(128*factor+1,1/factor,window=('kaiser',12.0))
def truepeak(x,factor=16,periodic=False):
    if periodic:
        guard=128;z=np.concatenate((x[-guard:],x,x[:guard]));y=resample_poly(z,factor,1,axis=0,window=reconstruction_filter(factor))[guard*factor:-guard*factor]
    else:y=resample_poly(x,factor,1,axis=0,window=reconstruction_filter(factor))
    return float(np.max(np.abs(y)))
def thd(x,freq,rate=FS):
    spec=np.fft.rfft(x);fund=int(round(freq*len(x)/rate));idx=np.arange(2*fund,len(spec),fund);return float(np.sqrt(np.sum(np.abs(spec[idx])**2))/max(abs(spec[fund]),1e-300))
def record(case,x,y,g,meta,extra=None):
    value={'input_peak':float(abs(x).max()),'output_peak':float(abs(y).max()),'rms':float(np.sqrt(np.mean(y*y))),'gain_min':float(g.min()),'gain_max':float(g.max()),**meta}
    if extra:value.update(extra)
    metrics['cases'][case]=value
# Static common DC curve, with zero attack/release; detector settling retained.
levels=np.arange(-48,12.01,.5);segment=int(.3*FS);x=np.repeat(10**(levels/20),segment);x=np.column_stack((x,x));data={'levels_db':levels};plt.figure(figsize=(8,5))
for method,label in zip(CM,CL):
    y,g,meta=render(f'comp.{method}.max.dc',x,[-18,4,6,0,0,-1,0,0]);last=y.reshape(len(levels),segment,2)[:,-1,0];data[method]=db(last);plt.plot(levels,db(last),label=label,alpha=.75)
    over=levels+18;gr=np.where(over<=-3,0,np.where(over>=3,.75*over,.75*(over+3)**2/12));record('static-'+method,x,y,g,meta,{'max_curve_error_db':float(np.max(abs(db(last)-(levels-gr))))})
plt.plot(levels,levels,'k:',label='Unity');plt.xlabel('DC input (dBFS)');plt.ylabel('DC output (dBFS)');plt.title('Common static curve: T=-18 dB, R=4, knee=6 dB');plt.legend();plt.grid(alpha=.2);savefig('compressor-static');np.savez_compressed(OUT/'compressor-static.npz',**data)
# DC steps expose the domain-specific attack/release.
t=np.arange(FS*3)/FS;amp=np.where(t<.5,10**(-30/20),np.where(t<1.5,10**(-6/20),10**(-30/20)));x=np.column_stack((amp,amp));data={'time':t,'input':x};fig,axs=plt.subplots(1,2,figsize=(12,4))
for method,label in zip(CM,CL):
    y,g,meta=render(f'comp.{method}.max.step',x);gr=-db(g[:,0]);data[method+'_gain']=g;data[method+'_output']=y;axs[0].plot((t-.5)*1000,gr,label=label);axs[1].plot((t-1.5)*1000,gr,label=label)
    plateau=float(np.mean(gr[int(1.4*FS):int(1.5*FS)]));a=gr[int(.5*FS):int(1.5*FS)];r=gr[int(1.5*FS):];attack=np.flatnonzero(a>=plateau*(1-1/np.e));release=np.flatnonzero(r<=plateau/np.e)
    record('step-'+method,x,y,g,meta,{'steady_gr_db':plateau,'attack_gr_63_ms':float(attack[0]/FS*1000)if len(attack)else None,'release_gr_63_ms':float(release[0]/FS*1000)if len(release)else None})
axs[0].set(xlim=(-5,100),xlabel='Time since upward step (ms)',ylabel='Gain reduction (dB)',title='Attack: same 10 ms control');axs[1].set(xlim=(-5,500),xlabel='Time since downward step (ms)',title='Release: same 100 ms control');axs[0].legend(fontsize=8)
for ax in axs:ax.grid(alpha=.2)
savefig('compressor-step');np.savez_compressed(OUT/'compressor-step.npz',**data)
# Low-frequency distortion and high-frequency tone limiting after two seconds of settling.
rows=[]
for freq in [40,80,1000,19000]:
    t=np.arange(FS*3)/FS;sine=np.sin(2*np.pi*freq*t)*10**(-6/20);x=np.column_stack((sine,sine));data={'input':x[-FS:]}
    for method in CM:
        y,g,meta=render(f'comp.{method}.max.tone',x);section=y[-FS:,0];extra={'frequency':freq,'thd_ratio':thd(section,freq),'steady_gain_ripple_db':float(np.ptp(db(g[-FS:,0]))),'steady_output_rms':float(np.sqrt(np.mean(section**2)))};record(f'tone-{freq}-{method}',x,y,g,meta,extra);rows.append((freq,method,extra['thd_ratio'],extra['steady_gain_ripple_db']));data[method]=y[-FS:]
    np.savez_compressed(OUT/f'compressor-tone-{freq}.npz',**data)
fig,axs=plt.subplots(1,2,figsize=(12,4))
for method,label in zip(CM,CL):
    r=[v for v in rows if v[1]==method and v[0]<10000];axs[0].semilogx([v[0]for v in r],db([v[2]for v in r]),'o-',label=label);axs[1].semilogx([v[0]for v in r],[v[3]for v in r],'o-',label=label)
axs[0].set(xlabel='Sine frequency (Hz)',ylabel='THD (dB relative to fundamental)',title='Low-tone harmonic distortion');axs[1].set(xlabel='Sine frequency (Hz)',ylabel='Gain ripple (dB peak-to-peak)',title='Control-signal ripple');axs[0].legend(fontsize=8)
for ax in axs:ax.grid(alpha=.2)
savefig('compressor-tone-distortion')
# Stereo transient: shared gain preserves the instantaneous ratio; independent gain moves it.
t=np.arange(FS*2)/FS;base=.2*np.sin(2*np.pi*220*t);burst=.9*np.sin(2*np.pi*1000*t)*((t>=.7)&(t<.75));x=np.column_stack((base+burst,base));data={'time':t,'input':x};plt.figure(figsize=(9,4))
for link in ['max','energy','independent']:
    y,g,meta=render(f'comp.peaklog.{link}.stereo',x);data[link+'_output']=y;data[link+'_gain']=g;difference=db(g[:,0])-db(g[:,1]);plt.plot(t,difference,label=link);record('stereo-'+link,x,y,g,meta,{'max_gain_imbalance_db':float(abs(difference).max()),'right_min_gain_db':float(db(g[:,1]).min())})
plt.xlim(.65,1.2);plt.xlabel('Time (s)');plt.ylabel('L/R gain imbalance (dB)');plt.title('Unilateral transient: stereo-link behavior');plt.legend();plt.grid(alpha=.2);savefig('compressor-stereo');np.savez_compressed(OUT/'compressor-stereo.npz',**data)
# Limiter transient: single impulse, burst, sustained tone, silence.
t=np.arange(FS*2)/FS;x=np.zeros((len(t),2));x[int(.3*FS)]=[4,2];sel=(t>=.6)&(t<.65);x[sel,0]=2*np.sin(2*np.pi*80*t[sel]);x[sel,1]=1.5*np.sin(2*np.pi*80*t[sel]);sel=(t>=1)&(t<1.5);x[sel]=np.column_stack((1.8*np.sin(2*np.pi*1000*t[sel]),1.8*np.sin(2*np.pi*1000*t[sel])));data={'time':t,'input':x};fig,axs=plt.subplots(1,2,figsize=(12,4))
for method,delay in LM:
    key=f'{method}-{delay}ms';y,g,meta=render(f'limit.{method}.max.{delay}.transient',x);data[key+'_output']=y;data[key+'_gain']=g;peak16=truepeak(y);peak64=truepeak(y,64);record('limiter-transient-'+key,x,y,g,meta,{'true_peak_16x':peak16,'true_peak_64x':peak64,'true_peak_convergence_db':float(db(peak64)-db(peak16)),'sample_overshoot_db':float(db(abs(y).max())+1),'true_overshoot_db':float(db(peak64)+1)})
    axs[0].plot((t-.3)*1000,y[:,0],label=key);axs[1].plot((t-.6)*1000,db(g[:,0]),label=key)
axs[0].axhline(10**(-1/20),color='k',ls=':');axs[0].set(xlim=(-2,12),xlabel='Time since impulse (ms)',ylabel='Output amplitude',title='Impulse latency and limiting');axs[1].set(xlim=(-10,150),xlabel='Time since burst starts (ms)',ylabel='Gain (dB)',title='Burst control envelope');axs[1].legend(fontsize=7)
for ax in axs:ax.grid(alpha=.2)
savefig('limiter-transients');np.savez_compressed(OUT/'limiter-transients.npz',**data)
# Limiter tone spectra and sample/true peaks. Coherent tone and exactly 1 s observation.
rows=[]
for freq in [40,80,1000,19000]:
    t=np.arange(FS*3)/FS;x=np.column_stack((2*np.sin(2*np.pi*freq*t+.37),2*np.sin(2*np.pi*freq*t+.37)));data={'input':x[-FS:]}
    for method,delay in LM:
        key=f'{method}-{delay}ms';y,g,meta=render(f'limit.{method}.max.{delay}.tone',x);section=y[-FS:];tp=truepeak(section,periodic=True);extra={'frequency':freq,'thd_ratio':thd(section[:,0],freq),'steady_gain_ripple_db':float(np.ptp(db(g[-FS:,0]))),'steady_output_rms':float(np.sqrt(np.mean(section**2))),'steady_sample_peak':float(abs(section).max()),'steady_true_peak_16x':tp};record(f'limiter-tone-{freq}-{key}',x,y,g,meta,extra);rows.append((freq,key,extra['thd_ratio'],float(db(tp)+1)));data[key]=section
    np.savez_compressed(OUT/f'limiter-tone-{freq}.npz',**data)
fig,axs=plt.subplots(1,2,figsize=(12,4))
for method,delay in LM:
    key=f'{method}-{delay}ms';r=[v for v in rows if v[1]==key];axs[0].semilogx([v[0]for v in r[:3]],db([v[2]for v in r[:3]]),'o-',label=key);axs[1].semilogx([v[0]for v in r],[v[3]for v in r],'o-',label=key)
axs[0].set(xlabel='Sine frequency (Hz)',ylabel='THD (dB rel. fundamental)',title='Limiter harmonic distortion');axs[1].axhline(0,color='k',ls=':');axs[1].set(xlabel='Sine frequency (Hz)',ylabel='Estimated true peak above ceiling (dB)',title='Sample ceiling is not a true-peak ceiling');axs[0].legend(fontsize=7)
for ax in axs:ax.grid(alpha=.2)
savefig('limiter-tone-distortion')
# Parameter jumps are rendered without resetting state.
t=np.arange(FS*2)/FS;x=np.column_stack((.9*np.sin(2*np.pi*80*t),.7*np.sin(2*np.pi*81*t)));events=[]
for at,change in [(0.5,{0:-30}),(0.75,{0:-6}),(1.0,{3:0,4:0}),(1.25,{5:-12}),(1.5,{6:12})]:
    v=DEFAULT.copy();
    for idx,value in change.items():v[idx]=value
    events.append((int(at*FS),v))
data={'time':t,'input':x};fig,axs=plt.subplots(2,1,figsize=(10,6),sharex=True)
for method in CM:
    y,g,meta=render(f'comp.{method}.max.automation',x,events=events);record('automation-comp-'+method,x,y,g,meta,{'largest_neighbor_gain_jump':float(abs(np.diff(g,axis=0)).max())});data['comp-'+method]=y;axs[0].plot(t,db(g[:,0]),label=method)
for method,delay in LM:
    key=f'{method}-{delay}';y,g,meta=render(f'limit.{method}.max.{delay}.automation',x,events=events);record('automation-limit-'+key,x,y,g,meta,{'largest_neighbor_gain_jump':float(abs(np.diff(g,axis=0)).max())});data['limit-'+key]=y;axs[1].plot(t,db(g[:,0]),label=key)
axs[0].set(ylabel='Compressor gain (dB)',title='Parameter steps with retained histories');axs[1].set(ylabel='Limiter gain (dB)',xlabel='Time (s)')
for ax in axs:ax.legend(fontsize=7,ncol=3);ax.grid(alpha=.2)
savefig('parameter-steps');np.savez_compressed(OUT/'parameter-steps.npz',**data)
metrics['analysis']={'thd':'1 s coherent FFT after 2 s settling; no window; harmonics below Nyquist only; 19 kHz THD omitted from figure because folded nonlinear products are not harmonic bins','true_peak':'scipy.signal.resample_poly, firwin(128*factor+1,1/factor,Kaiser beta12), 16x; transient additionally64x; stationary tones use periodic padding; finite FIR reconstructed peak is an estimate','time_constants':'one-pole coefficient exp(-1/(tau*fs)); input settings are tau, not 10-90% time','parameter_events':events}
(OUT/'metrics.json').write_text(json.dumps(metrics,indent=2)+'\n');print(json.dumps({'cases':len(metrics['cases']),'output':str(OUT),'max_comp_static_error_db':max(v['max_curve_error_db']for v in metrics['cases'].values()if 'max_curve_error_db'in v)}))
