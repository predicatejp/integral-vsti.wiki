#!/usr/bin/env python3
from pathlib import Path
import os,json,subprocess,tempfile,hashlib
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results'/'compressor-followup';OUT.mkdir(parents=True,exist_ok=True);os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
BIN=ROOT/'compressor-followup'/'dynamics-bench';FS=48000;METHODS=['peaklog','peaklinear','rmsiir','rmswindow','gainlinear','decoupled'];CAL={r['method']:r['threshold_db']for r in json.load(open(OUT/'calibration.json'))['methods']};results={'cases':[],'binary_sha256':hashlib.sha256(BIN.read_bytes()).hexdigest(),'calibration_sha256':hashlib.sha256((OUT/'calibration.json').read_bytes()).hexdigest()}
def db(x):return 20*np.log10(np.maximum(np.abs(x),1e-30))
def render(method,x,matched=True,p=None):
 with tempfile.TemporaryDirectory(dir=OUT)as d:
  d=Path(d);x.astype('<f8').tofile(d/'input');case=f'comp.{method}.max.'+('matched.'if matched else'')+'analysis';cmd=[str(BIN),'render',case,str(FS),str(d/'input'),str(d/'output'),str(d/'gain')]
  if p is not None:cmd+=list(map(str,p))
  meta=json.loads(subprocess.check_output(cmd,text=True));y=np.fromfile(d/'output',dtype='<f8').reshape(-1,2);g=np.fromfile(d/'gain',dtype='<f8').reshape(-1,2);assert np.isfinite(y).all();return y,g,meta
def harmonic_ratio(x,freq):
 s=np.fft.rfft(x);idx=np.arange(2*freq,len(s),freq);return float(np.sqrt(np.sum(abs(s[idx])**2))/abs(s[freq]))
def savefig(name):plt.tight_layout();plt.savefig(OUT/f'{name}.png',dpi=160);plt.close()
# Reconfirm calibration using the final factory path, independent from bisection settings.
for method in METHODS:
 t=np.arange(FS*3)/FS;v=10**(-6/20)*np.sin(2*np.pi*1000*t);x=np.column_stack((v,v));y,g,meta=render(method,x);attenuation=float(db(np.sqrt(np.mean(y[-FS:]**2))/np.sqrt(np.mean(x[-FS:]**2))));results['cases'].append({'kind':'calibration-check','method':method,'measured_reduction_db':-attenuation,'target_error_db':attenuation+6,**meta});assert abs(attenuation+6)<1e-7
# Sine harmonics at equal reference-tone reduction; output levels at other pitches remain measured values.
for frequency in [40,80,1000,19000]:
 t=np.arange(FS*3)/FS;v=10**(-6/20)*np.sin(2*np.pi*frequency*t);x=np.column_stack((v,v));data={'input':x[-FS:]}
 for method in METHODS:
  y,g,meta=render(method,x);s=np.fft.rfft(y[-FS:,0]);power=2*abs(s)**2;power[[0,-1]]*=.5;carrier=power[frequency];power[frequency]=0;residual=float(np.sqrt(power.sum()/carrier));row={'kind':'tone','frequency':frequency,'method':method,'thd_ratio':harmonic_ratio(y[-FS:,0],frequency),'noncarrier_ratio':residual,'output_rms':float(np.sqrt(np.mean(y[-FS:]**2))),'gain_ripple_db':float(np.ptp(db(g[-FS:,0]))),**meta};results['cases'].append(row);data[method+'_output']=y[-FS:];data[method+'_gain']=g[-FS:]
 np.savez_compressed(OUT/f'matched-tone-{frequency}.npz',**data)
fig,axs=plt.subplots(1,2,figsize=(12,4))
for method in METHODS:
 r=[v for v in results['cases']if v['kind']=='tone'and v['method']==method and v['frequency']<19000];values=db([v['thd_ratio']for v in r]);line=axs[0].semilogx([v['frequency']for v in r],np.maximum(values,-130),'o-',label=method)[0];mask=values<-130
 if mask.any():axs[0].scatter(np.array([v['frequency']for v in r])[mask],np.full(mask.sum(),-130),marker='v',color=line.get_color())
 axs[1].semilogx([v['frequency']for v in r],[v['gain_ripple_db']for v in r],'o-',label=method)
axs[0].set(xlabel='Frequency (Hz)',ylabel='THD (dB rel. carrier)',title='Threshold calibrated for 6 dB reduction at 1 kHz',ylim=(-135,-30));axs[1].set(xlabel='Frequency (Hz)',ylabel='Gain ripple (dB p-p)',title='Reduction at other frequencies can differ');axs[0].legend(fontsize=8)
for ax in axs:ax.grid(alpha=.2)
savefig('matched-tone')
# Branching versus decoupled: same controls and separately calibrated steady reduction.
t=np.arange(FS*3)/FS;v=np.where(t<.5,10**(-30/20),np.where(t<1.5,10**(-6/20),10**(-30/20)));x=np.column_stack((v,v));data={'time':t,'input':x};fig,axs=plt.subplots(1,2,figsize=(12,4))
for method in ['peaklog','decoupled']:
 for matched in [False,True]:
  y,g,meta=render(method,x,matched);gr=-db(g[:,0]);label=method+(' / calibrated'if matched else' / same controls');axs[0].plot((t-.5)*1000,gr,label=label);axs[1].plot((t-1.5)*1000,gr,label=label);plateau=float(gr[int(1.4*FS):int(1.5*FS)].mean());attack=np.flatnonzero(gr[int(.5*FS):int(1.5*FS)]>=plateau*(1-1/np.e));release=np.flatnonzero(gr[int(1.5*FS):]<=plateau/np.e);results['cases'].append({'kind':'step','method':method,'matched':matched,'plateau_gr_db':plateau,'attack_gr_63_ms':float(attack[0]/FS*1000),'release_gr_63_ms':float(release[0]/FS*1000),**meta});data[label+'_output']=y;data[label+'_gain']=g
axs[0].set(xlim=(-5,80),xlabel='Time from input rise (ms)',ylabel='Gain reduction (dB)',title='Attack');axs[1].set(xlim=(-5,400),xlabel='Time from input fall (ms)',title='Release');axs[0].legend(fontsize=8)
for ax in axs:ax.grid(alpha=.2)
savefig('decoupled-step');np.savez_compressed(OUT/'decoupled-step.npz',**data)
# AM transfer: output sideband/carrier ratios, with a separate calibration at 1 kHz.
for modulation in [1,2,4,8,16,32]:
 t=np.arange(FS*3)/FS;v=10**(-6/20)*(1+.25*np.cos(2*np.pi*modulation*t))*np.sin(2*np.pi*1000*t);x=np.column_stack((v,v));data={'input':x[-FS:]};si=np.fft.rfft(x[-FS:,0]);input_depth=float((abs(si[1000-modulation])+abs(si[1000+modulation]))/abs(si[1000]))
 for method in METHODS:
  y,g,meta=render(method,x);s=np.fft.rfft(y[-FS:,0]);depth=float((abs(s[1000-modulation])+abs(s[1000+modulation]))/abs(s[1000]));results['cases'].append({'kind':'am','method':method,'modulation_hz':modulation,'input_depth':input_depth,'output_depth':depth,'effective_modulation_ratio':input_depth/depth,**meta});data[method+'_output']=y[-FS:];data[method+'_gain']=g[-FS:]
 np.savez_compressed(OUT/f'matched-am-{modulation}.npz',**data)
plt.figure(figsize=(9,4))
for method in METHODS:
 r=[v for v in results['cases']if v['kind']=='am'and v['method']==method];plt.semilogx([v['modulation_hz']for v in r],[v['effective_modulation_ratio']for v in r],'o-',label=method)
plt.axhline(4,color='k',ls=':',label='Static ratio 4');plt.xlabel('Amplitude-modulation frequency (Hz)');plt.ylabel('Input modulation depth / output modulation depth');plt.title('Effective modulation suppression, 1 kHz carrier, depth 25%');plt.legend(fontsize=8);plt.grid(alpha=.2);savefig('matched-am')
# Soft-knee axis at common C1/C6 settings, targeting a range across the threshold.
level=np.arange(-30,-5.99,.05);data={'input_db':level};plt.figure(figsize=(9,4))
for knee in [0,6,12]:
 delta=level+18;reduction=.75*np.maximum(delta,0)if knee==0 else np.where(delta<=-knee/2,0,np.where(delta>=knee/2,.75*delta,.75*(delta+knee/2)**2/(2*knee)));plt.plot(level,level-reduction,label=f'Knee {knee} dB');data[f'knee-{knee}']=level-reduction
plt.plot(level,level,'k:');plt.xlabel('Detected level (dB)');plt.ylabel('Static output level (dB)');plt.title('Knee changes the static transition, before time smoothing');plt.legend();plt.grid(alpha=.2);savefig('knee-curves');np.savez_compressed(OUT/'knee-curves.npz',**data)
results['analysis']={'tone':'3 s input, last1s coherent FFT, no window, 48 kHz; THD harmonics below Nyquist, noncarrier residual is separate','am':'Input/output modulation depths are summed lower+upper first sideband amplitudes divided by carrier amplitude; their ratio is an empirical small-modulation suppression metric, not identical to the static dB ratio.','calibration':'Only threshold adjusted, other controls fixed; equality holds for the calibration reference tone only.'};(OUT/'audio-metrics.json').write_text(json.dumps(results,indent=2)+'\n');print(json.dumps({'cases':len(results['cases'])}))
