#!/usr/bin/env python3
"""Deterministic listening examples; one common gain, 24-bit PCM, explicit alignment."""
from analyze import *
import wave,hashlib
RATE=48000;DURATION=6
AUDIO=ROOT/'audio';AUDIO.mkdir(exist_ok=True)
def source_material():
 n=RATE*DURATION;t=np.arange(n)/RATE;pluck=np.zeros(n)
 for onset,midi in zip([.5,1.5,2.5,3.5,4.5],[60,67,64,69,60]):
  u=t-onset;select=(u>=0)&(u<.8);q=u[select];f=440*2**((midi-69)/12);harmonics=sum(np.sin(2*np.pi*f*k*q+.13*k)/k for k in range(1,25));env=(1-np.exp(-q/.0015))*np.exp(-q/.16)*np.minimum(1,np.maximum(0,(.8-q)/.02));pluck[select]+=harmonics*env
 chord=np.zeros(n);u=np.maximum(0,t-.5);envelope=np.minimum(1,u/.03)*np.minimum(1,np.maximum(0,(5.05-t)/.25));envelope[t<.5]=0
 for midi in[48,55,60,64,71]:
  f=440*2**((midi-69)/12);chord+=sum(np.sin(2*np.pi*f*k*t+.21*k+.07*midi)/k for k in range(1,17))
 chord*=envelope
 rng=np.random.default_rng(511058);noise=rng.standard_normal(n);spectrum=np.fft.rfft(noise);freq=np.fft.rfftfreq(n,1/RATE);spectrum[(freq<20)|(freq>20000)]=0;noise=np.fft.irfft(spectrum,n);noise/=np.std(noise);percussion=np.zeros(n)
 for onset in[.75,2.75,4.75]:
  u=t-onset;select=(u>=0)&(u<.7);q=u[select];fade=np.minimum(1,np.maximum(0,(.7-q)/.02));percussion[select]+=(.65*np.sin(2*np.pi*70*q)*np.exp(-q/.12)+.35*noise[select]*np.exp(-q/.008))*fade
 sources={}
 for name,x in [('pluck',pluck),('chord',chord),('percussion',percussion)]:
  x*=.35/np.max(abs(x));sources[name]=np.column_stack([x,x])
 return sources

def write_pcm24(path,x):
 values=np.rint(x*(1<<23)).astype(np.int64);assert np.max(abs(values))<(1<<23);flat=values.ravel();data=np.empty((len(flat),3),dtype=np.uint8)
 for byte in range(3):data[:,byte]=(flat>>(8*byte))&255
 with wave.open(str(path),'wb')as f:f.setnchannels(2);f.setsampwidth(3);f.setframerate(RATE);f.writeframes(data.tobytes())
 return float(np.max(abs(values/(1<<23)-x)))

def main():
 sources=source_material();n=RATE*DURATION;t=np.arange(n)/RATE;outputs={};metadata={};profiles=[('ap1-4-fb0','lattice',4,0.),('ap1-8-fb0','lattice',8,0.),('ap2-2-fb0','schur',2,0.),('ap2-4-fb0','schur',4,0.),('ap2-8-fb0','schur',8,0.),('ap1-8-fbp07','lattice',8,.7),('ap1-8-fbm07','lattice',8,-.7),('ap2-4-fbp07','schur',4,.7),('ap2-4-fbm07','schur',4,-.7)]
 for name in ['pluck','chord']:
  outputs[f'phaser-{name}-dry']=sources[name];metadata[f'phaser-{name}-dry']={'family':'phaser','input':name,'method':'dry','external_delay_samples':0}
  for label,method,stages,feedback in profiles:
   c=np.broadcast_to(np.array([1000.,2.,stages,1.,feedback,.5]),(n,2,6)).copy()
   for ch in[0,1]:c[:,ch,0]=np.sqrt(80*4000)*np.exp(.5*np.log(4000/80)*np.sin(2*np.pi*.5*t+ch*np.pi/2))
   key=f'phaser-{name}-{label}';outputs[key]=render('phaser',method,RATE,sources[name],c);metadata[key]={'family':'phaser','input':name,'method':method,'stages':stages,'q':1,'feedback':feedback,'mix':.5,'center_hz':[80,4000],'spread_octaves':2,'lfo_hz':.5,'stereo_lfo_phase_degrees':90,'coefficient_update':'every sample','feedback_delay_samples':1,'external_delay_samples':0}
 x=sources['percussion'];settings=np.array([(1,120,6,2**-.5),(0,1200,-8,1.2),(2,7000,4,2**-.5)]);outputs['eq-percussion-dry']=x;metadata['eq-percussion-dry']={'family':'eq','method':'dry','alignment_advance_samples':0}
 outputs['eq-percussion-iir']=render('eq','svf',RATE,x,np.broadcast_to(settings,(n,3,4)));metadata['eq-percussion-iir']={'family':'eq','method':'TPT SVF Tone3','alignment_advance_samples':0}
 coefficients=np.load(ROOT/'data/eq-minimum-phase.npz');linear=coefficients['tone_Linear_phase'];minimum=coefficients['tone_Minimum_phase'];delay=(len(linear)-1)//2
 for label,h,advance in [('minimum',minimum,0),('linear-aligned',linear,delay),('linear-causal',linear,0)]:
  key='eq-percussion-'+label;full=np.column_stack([signal.fftconvolve(x[:,ch],h)for ch in[0,1]]);outputs[key]=full[advance:advance+n];metadata[key]={'family':'eq','method':label,'taps':len(h),'alignment_advance_samples':advance,'causal_linear_group_delay_samples':delay if label.startswith('linear')else None}
 raw_peak=max(float(np.max(abs(x)))for x in outputs.values());gain=10**(-1/20)/raw_peak;rows=[]
 for key,x in outputs.items():
  y=x*gain;path=AUDIO/(key+'.wav');error=write_pcm24(path,y);rows.append(dict(name=key,file=path.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(path.read_bytes()).hexdigest(),bytes=path.stat().st_size,frames=len(y),duration_seconds=len(y)/RATE,unscaled_peak=float(np.max(abs(x))),delivered_peak=float(np.max(abs(y))),delivered_rms=float(np.sqrt(np.mean(y*y))),pcm_quantization_max_absolute_error=error,**metadata[key]))
 reference=outputs['eq-percussion-iir'];eq_rms=np.sqrt(np.mean(reference*reference));f=np.fft.rfftfreq(262144,1/RATE);mask=(f>=20)&(f<=20000);hl=np.fft.rfft(linear,262144);hm=np.fft.rfft(minimum,262144);target=np.prod([eq_response(f,RATE,p)for p in settings],axis=0)
 result={'rate':RATE,'encoding':'stereo PCM signed24bit little-endian WAV','global_gain':gain,'global_gain_db':20*np.log10(gain),'target_global_peak_dbfs':-1,'per_variant_peak_or_rms_normalization':False,'source_peak_before_effects':.35,'source_description':{'pluck':'24 additive harmonics1/k; MIDI60,67,64,69,60 at0.5..4.5s;1.5ms attack,160ms exponential decay,finite800ms note','chord':'MIDI48,55,60,64,71;16 additive harmonics1/k;0.5s onset,30ms attack,250ms release ending5.05s','percussion':'three70Hz decays plus20–20kHz Gaussian noise attack,seed511058;onsets0.75,2.75,4.75s'},'eq_parameters':settings.tolist(),'eq_linear_delay_samples':delay,'eq_linear_delay_ms':delay/RATE*1000,'eq_magnitude_difference_max_20_20k_db':{'linear_vs_iir':float(np.max(abs(20*np.log10(abs(hl[mask])/abs(target[mask]))))),'minimum_vs_linear':float(np.max(abs(20*np.log10(abs(hm[mask])/abs(hl[mask])))))},'files':rows}
 save_json('listening-examples.json',result)
 fig,axes=plt.subplots(2,1,figsize=(12,7));select=(t>=.69)&(t<=.85)
 for key,color,label in [('eq-percussion-dry','gray','Dry'),('eq-percussion-iir',COLORS[0],'IIR'),('eq-percussion-minimum',COLORS[1],'Minimum-phase FIR'),('eq-percussion-linear-aligned',COLORS[2],'Linear-phase FIR, advanced2048samples')]:axes[0].plot((t[select]-.75)*1000,outputs[key][select,0]*gain,label=label,color=color,alpha=.9)
 axes[0].set(xlabel='Time relative to first percussion onset (ms)',ylabel='Delivered amplitude',title='Same magnitude target; shared gain; linear FIR delay aligned offline');axes[0].legend(fontsize=8)
 names=['dry']+[p[0]for p in profiles];rms=[next(r['delivered_rms']for r in rows if r['name']=='phaser-chord-'+name)for name in names];axes[1].bar(np.arange(len(names)),20*np.log10(rms),color=COLORS[0]);axes[1].set(xticks=np.arange(len(names)),xticklabels=names,ylabel='Delivered stereo RMS (dBFS)',title='Phaser sustained chord: actual level differences retained');axes[1].tick_params(axis='x',rotation=18)
 fig.suptitle(f'Listening examples:48kHz stereo/24-bit PCM; one gain across all{len(rows)}files\nNo individual loudness or peak normalization; max delivered peak−1dBFS');fig.tight_layout();fig.savefig(ROOT/'figures/listening-examples.png');plt.close(fig)
 print(json.dumps({'files':len(rows),'bytes':sum(r['bytes']for r in rows),'global_gain':gain,'max_pcm_error':max(r['pcm_quantization_max_absolute_error']for r in rows),'magnitude_difference':result['eq_magnitude_difference_max_20_20k_db']},indent=2))
if __name__=='__main__':main()
