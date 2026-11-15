#!/usr/bin/env python3
import os
from pathlib import Path
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results'/'truepeak-audio';OUT.mkdir(parents=True,exist_ok=True);os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import json,subprocess,tempfile,hashlib
from functools import lru_cache
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from scipy.signal import resample_poly,firwin
BIN=ROOT/'truepeak'/'dynamics-bench';DEFAULT=[-18,4,6,10,100,-1,0,0]
@lru_cache(None)
def coeff(factor):return firwin(128*factor+1,1/factor,window=('kaiser',12.0))
def reconstructed_peak(x,factor,periodic=False):
    if periodic:x=np.concatenate((x[-128:],x,x[:128]))
    y=resample_poly(x,factor,1,axis=0,window=coeff(factor))
    if periodic:y=y[128*factor:-128*factor]
    return float(abs(y).max())
def db(x):return 20*np.log10(np.maximum(np.abs(x),1e-15))
def render(case,x,rate,settings=DEFAULT):
    with tempfile.TemporaryDirectory(dir=OUT)as d:
        d=Path(d);np.asarray(x,dtype='<f8').tofile(d/'input');cmd=[str(BIN),'render',case,str(rate),str(d/'output_in'),str(d/'output'),str(d/'gain')]+list(map(str,settings));cmd[4]=str(d/'input')
        meta=json.loads(subprocess.check_output(cmd,text=True));y=np.fromfile(d/'output',dtype='<f8').reshape(-1,2);g=np.fromfile(d/'gain',dtype='<f8').reshape(-1,2);assert np.isfinite(y).all();return y,g,meta
def meter(x):
    with tempfile.TemporaryDirectory(dir=OUT)as d:
        d=Path(d);x.astype('<f8').tofile(d/'input');subprocess.check_call([str(BIN),'meter',str(d/'input'),str(d/'output')]);return np.fromfile(d/'output',dtype='<f8').reshape(-1,2)
def fig(name):plt.tight_layout();plt.savefig(OUT/f'{name}.png',dpi=160);plt.close()
metrics={'binary_sha256':hashlib.sha256(BIN.read_bytes()).hexdigest(),'source_sha256':{p.name:hashlib.sha256(p.read_bytes()).hexdigest()for p in (ROOT/'truepeak').glob('*.rs')},'meter_tests':[],'limiter_tests':[],'reference':{'fir':'128*factor+1 taps, cutoff1/factor, Kaiser beta12','boundary':'periodic extension for steady tones, zero extension for signals with silence guard'}}
# Steady sinusoids use the frequency/amplitude/phase from EBU Table 1 rows 15--19.
# Signals are 0.25 s without fades; discard the first 64 detector frames.
# Rounded table values (-6/+3 dBTP) define the numeric tolerance comparison.
# This is a steady-wave diagnostic, not the complete EBU compliance waveform.
ebu=[(15,4,.5,0,-6),(16,4,.5,45,-6),(17,6,.5,60,-6),(18,8,.5,67.5,-6),(19,4,1.41,45,3)]
for rate in [44100,48000,96000]:
    for ident,divisor,amplitude,phase,expected in ebu:
        n=np.arange(int(rate*.25));tone=amplitude*np.sin(2*np.pi*n/divisor+phase*np.pi/180);x=np.column_stack((tone,tone));detected=meter(x);np.savez_compressed(OUT/f'meter-{ident}-{rate}.npz',input=x,detector=detected);estimated=float(detected[64:].max());ref=reconstructed_peak(x[128:-128],64,periodic=True)if len(x[128:-128])%divisor==0 else reconstructed_peak(x[:int(len(x)/divisor)*divisor],64,periodic=True)
        metrics['meter_tests'].append({'id':ident,'rate':rate,'frequency':rate/divisor,'phase_deg':phase,'amplitude':amplitude,'expected_dbTP':expected,'sample_peak':float(abs(x).max()),'detector_peak':estimated,'detector_dbTP':float(db(estimated)),'reference64_peak':ref,'reference64_amplitude_error':ref-amplitude,'passes_ebu_tolerance':bool(expected-.4<=db(estimated)<=expected+.2)})
plt.figure(figsize=(9,4));r=[v for v in metrics['meter_tests']if v['rate']==48000];pos=np.arange(len(r));plt.bar(pos-.2,[db(v['sample_peak'])-v['expected_dbTP']for v in r],.4,label='Sample peak');plt.bar(pos+.2,[v['detector_dbTP']-v['expected_dbTP']for v in r],.4,label='4x ITU-coefficient detector');plt.axhline(.2,color='r',ls=':');plt.axhline(-.4,color='r',ls=':');plt.xticks(pos,[f'Tone {v["id"]}'for v in r]);plt.ylabel('Difference from rounded -6/+3 dBTP reference (dB)');plt.title('Steady sine comparison at 48 kHz: published tolerance +0.2 / -0.4 dB\n0.25 s untapered; first 64 detector frames omitted');plt.legend();plt.grid(axis='y',alpha=.2);fig('meter-validation')
# Detectors compared using exactly the same Box limiter and release.
rate=48000;n=np.arange(rate);t=n/rate;signals={
'quarter-rate':np.column_stack((1.41*np.sin(2*np.pi*n/4+np.pi/4),1.41*np.sin(2*np.pi*n/4+np.pi/4))),
'high-tone':np.column_stack((2*np.sin(2*np.pi*19000*t+.19),2*np.sin(2*np.pi*19000*t+.19))),
'low-high':np.column_stack((1.1*np.sin(2*np.pi*80*t)+.8*np.sin(2*np.pi*12000*t+.35),1.1*np.sin(2*np.pi*80*t)+.8*np.sin(2*np.pi*12000*t+.35))),
'hf-burst':np.column_stack((2*np.sin(2*np.pi*12000*t+np.pi/4)*((t>.3)&(t<.301)),2*np.sin(2*np.pi*12000*t+np.pi/4)*((t>.3)&(t<.301)))),
'multitone':np.column_stack((sum(.35*np.sin(2*np.pi*f*t+k*.3)for k,f in enumerate([55,110,220,440,1760,7040,12000,19000])),sum(.35*np.sin(2*np.pi*f*t+k*.4)for k,f in enumerate([55,110,220,440,1760,7040,12000,19000])))),
}
for name,x in signals.items():
    data={'input':x}
    for delay in [1,5]:
        for detector in ['sample','itu4']:
            for margin in [0,.3,.7]:
                case=f'limit.box.max.{delay}.{name}'if detector=='sample'else f'tp.itu.max.{delay}.{name}';settings=DEFAULT.copy();settings[5]-=margin;y,g,meta=render(case,x,rate,settings);steady=name!='hf-burst';section=y[rate//2:]if steady else y;periodic=steady # each half-second has integer cycles for the frequencies above except55; stationary edge guard handles it separately below.
                # For multitone/bass, retain interior history and crop reconstruction to the central half second.
                if name in ['low-high','multitone']:
                    vals=[]
                    for factor in [16,64]:
                        z=resample_poly(y,factor,1,axis=0,window=coeff(factor));vals.append(float(abs(z[rate*factor//2:-128*factor]).max()))
                    tp16,tp64=vals
                else:tp16=reconstructed_peak(section,16,periodic);tp64=reconstructed_peak(section,64,periodic)
                full64=resample_poly(y,64,1,axis=0,window=coeff(64));onset_peak=float(abs(full64[:-128*64]).max());
                row={'onset_true_peak64':onset_peak,'onset_above_nominal_db':float(db(onset_peak)+1),'signal':name,'detector':detector,'lookahead_ms':delay,'margin_db':margin,'rate':rate,**meta,'sample_peak':float(abs(section).max()),'true_peak16':tp16,'true_peak64':tp64,'reference_convergence_db':float(db(tp64)-db(tp16)),'sample_above_nominal_db':float(db(abs(section).max())+1),'true_above_nominal_db':float(db(tp64)+1),'output_rms':float(np.sqrt(np.mean(section*section)))};metrics['limiter_tests'].append(row)
                data[f'{detector}-{delay}-margin{margin}-output']=y;data[f'{detector}-{delay}-margin{margin}-gain']=g
    np.savez_compressed(OUT/f'limiter-{name}.npz',**data)
figs,axs=plt.subplots(1,2,figsize=(12,4),sharey=True)
for ax,delay in zip(axs,[1,5]):
    r=[v for v in metrics['limiter_tests']if v['lookahead_ms']==delay and v['margin_db']==0];pos=np.arange(len(signals));
    for i,detector in enumerate(['sample','itu4']):ax.bar(pos+(i-.5)*.35,[v['true_above_nominal_db']for v in r if v['detector']==detector],.35,label=detector)
    ax.axhline(0,color='k',ls=':');ax.set_xticks(pos,list(signals),rotation=25,ha='right');ax.set_title(f'Lookahead {delay} ms');ax.grid(axis='y',alpha=.2);ax.legend()
axs[0].set_ylabel('Reconstructed 64x peak above -1 dB ceiling (dB)');fig('limiter-truepeak')
figs,axs=plt.subplots(1,2,figsize=(12,4),sharey=True)
for ax,delay in zip(axs,[1,5]):
    for name in signals:
        r=[v for v in metrics['limiter_tests']if v['signal']==name and v['lookahead_ms']==delay and v['detector']=='itu4'];ax.plot([v['margin_db']for v in r],[v['true_above_nominal_db']for v in r],'o-',label=name)
    ax.axhline(0,color='k',ls=':');ax.set(xlabel='Additional internal headroom (dB)',title=f'4x sidechain, lookahead {delay} ms');ax.grid(alpha=.2);ax.legend(fontsize=8)
axs[0].set_ylabel('Reconstructed peak above nominal ceiling (dB)');fig('limiter-headroom')
(OUT/'metrics.json').write_text(json.dumps(metrics,indent=2)+'\n');print(json.dumps({'meter_tests':len(metrics['meter_tests']),'meter_all_pass':all(v['passes_ebu_tolerance']for v in metrics['meter_tests']),'limiter_cases':len(metrics['limiter_tests']),'max_reference_convergence_db':max(abs(v['reference_convergence_db'])for v in metrics['limiter_tests'])}))
