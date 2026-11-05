#!/usr/bin/env python3
from pathlib import Path
import os,json,subprocess,tempfile,hashlib
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results'/'rms-frequency-grid';OUT.mkdir(parents=True,exist_ok=True);os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'results'/'mplconfig'))
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
FS=48000;N=65536;PREPARE=FS*2;BIN=ROOT/'compressor-followup'/'dynamics-bench';METHODS=['rmsiir','rmswindow'];NOTES=list(range(36,97,3))
plan={'rates':[FS],'fft_frames':N,'prepare_frames':PREPARE,'notes':NOTES,'bin_rule':'round(MIDI_Hz * N / fs), coherent FFT; assert k is not a multiple of512 so the mean-square window is not at an exact zero','amplitude_dbFS':-6,'methods':METHODS,'controls':'DX03 threshold calibrated at1kHz; R4,K6,A10,R100,RMS10ms/20ms,Max-link','metrics':['THD_harmonics_below_Nyquist','all_band_noncarrier_RMS','output_RMS','gain_ripple_db'],'selection':'fixed MIDI pitches at3-semitone spacing, not selected using measured quality'}
(OUT/'plan.json').write_text(json.dumps(plan,indent=2)+'\n');rows=[]
for note in NOTES:
 nominal=440*2**((note-69)/12);k=round(nominal*N/FS);assert k%512!=0;frequency=k*FS/N;n=np.arange(PREPARE+N);v=10**(-6/20)*np.sin(2*np.pi*k*n/N);x=np.column_stack((v,v));data={'input':x[-N:]}
 with tempfile.TemporaryDirectory(dir=OUT)as d:
  d=Path(d);x.astype('<f8').tofile(d/'input')
  for method in METHODS:
   meta=json.loads(subprocess.check_output([str(BIN),'render',f'comp.{method}.max.matched.grid',str(FS),str(d/'input'),str(d/'output'),str(d/'gain')],text=True));y=np.fromfile(d/'output',dtype='<f8').reshape(-1,2)[-N:];g=np.fromfile(d/'gain',dtype='<f8').reshape(-1,2)[-N:];s=np.fft.rfft(y[:,0]);harmonics=np.arange(2*k,len(s),k);thd=float(np.sqrt(np.sum(abs(s[harmonics])**2))/abs(s[k]));power=2*abs(s)**2;power[[0,-1]]*=.5;carrier=power[k];power[k]=0;residual=float(np.sqrt(power.sum()/carrier));rows.append({'note':note,'nominal_frequency':nominal,'frequency':frequency,'fft_bin':k,'power_cycles_in_rms_window':2*frequency*.02,'method':method,'thd_ratio':thd,'noncarrier_ratio':residual,'output_rms':float(np.sqrt(np.mean(y*y))),'gain_ripple_db':float(np.ptp(20*np.log10(g[:,0]))),**meta});data[method+'_output']=y;data[method+'_gain']=g
 np.savez_compressed(OUT/f'note-{note}.npz',**data)
def db(x):return 20*np.log10(np.maximum(x,1e-30))
fig,axs=plt.subplots(1,2,figsize=(12,4))
for method in METHODS:
 r=[v for v in rows if v['method']==method];axs[0].semilogx([v['frequency']for v in r],db([v['thd_ratio']for v in r]),'o-',label=method);axs[1].semilogx([v['frequency']for v in r],[v['gain_ripple_db']for v in r],'o-',label=method)
axs[0].set(xlabel='Coherent near-MIDI frequency (Hz)',ylabel='THD (dB rel. carrier)',title='RMS window has no exact zero at these21 frequencies');axs[1].set(xlabel='Frequency (Hz)',ylabel='Gain ripple (dB peak-to-peak)',title='Same calibration reference and controls')
for ax in axs:ax.legend();ax.grid(alpha=.2)
fig.tight_layout();fig.savefig(OUT/'frequency-grid.png',dpi=160);plt.close(fig)
f=np.geomspace(1,20000,5000);w=2*np.pi*f/FS;a=np.exp(-1/(.01*FS));hiir=(1-a)/np.sqrt(1+a*a-2*a*np.cos(w));hwindow=np.abs(np.sin(w*960/2)/(960*np.sin(w/2)));plt.figure(figsize=(10,4));plt.semilogx(f,db(hiir),label='IIR mean-square detector: tau10ms');plt.semilogx(f,np.maximum(db(hwindow),-100),label='Rectangular mean-square detector:20ms');plt.xlabel('Frequency of the power/envelope signal (Hz)');plt.ylabel('Detector magnitude (dB)');plt.ylim(-100,2);plt.title('Linear detector response only; not the compressor audio response');plt.legend();plt.grid(alpha=.2);plt.tight_layout();plt.savefig(OUT/'detector-response.png',dpi=160);plt.close()
pairs=[]
for note in NOTES:
 a=next(v for v in rows if v['note']==note and v['method']=='rmsiir');b=next(v for v in rows if v['note']==note and v['method']=='rmswindow');pairs.append({'note':note,'frequency':a['frequency'],'window_minus_iir_thd_db':float(db(b['thd_ratio'])-db(a['thd_ratio']))})
result={'plan':plan,'plan_sha256':hashlib.sha256((OUT/'plan.json').read_bytes()).hexdigest(),'binary_sha256':hashlib.sha256(BIN.read_bytes()).hexdigest(),'rows':rows,'pairs':pairs,'detector_response_note':'RMS power input of a sine includes DC and twice the audio frequency. A20ms rectangular mean has zeros at50Hz multiples, so1kHz and19kHz pure tones have exactly cancelling periodic power variation at48kHz.'};(OUT/'metrics.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({'cases':len(rows),'window_minus_iir_thd_min_db':min(v['window_minus_iir_thd_db']for v in pairs),'window_minus_iir_thd_max_db':max(v['window_minus_iir_thd_db']for v in pairs)}))
