"""DM16: one synthetic phrase through existing fixed kernels, common gain."""
import os
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'analysis/.mplconfig'))
import hashlib,json,subprocess,tempfile,wave
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

OUT=ROOT/'results/listening';OUT.mkdir(exist_ok=True)
rate=48000;seconds=10;frames=rate*seconds;t=np.arange(frames)/rate
mono=np.zeros(frames)
for onset,f in zip([.15,.75,1.35,1.95,2.55],[110,164.813778,220,164.813778,130.812783]):
    local=np.maximum(t-onset,0);env=np.minimum(local/.005,1)*np.exp(-10*local)*(t>=onset)*np.clip((3-t)/.05,0,1)
    value=sum(np.sin(2*np.pi*f*h*local)/h for h in range(1,13))
    mono+=.12*env*value
local=t-3;attack=np.clip(local/.05,0,1);release=np.clip((6-t)/.2,0,1)
pad=sum(sum(np.sin(2*np.pi*f*h*t)/(h*h) for h in range(1,9))for f in [130.812783,164.813778,195.997718])
mono+=.07*attack*release*pad
for onset in [6.25,6.75,7.25,7.75]:
    i=round(rate*onset);mono[i]=.35;mono[i+1]=-.175
assert np.count_nonzero(mono[8*rate:])==0
x=np.column_stack([mono,mono]);outputs={'00-dry':x};parameters={'00-dry':{'kind':'source'}}
mod_binary=ROOT/'analysis/modulation-probe';time_binary=ROOT/'analysis/transition-probe'
with tempfile.TemporaryDirectory()as directory:
    tmp=Path(directory);x.astype('<f8').tofile(tmp/'input.raw')
    for mode in ['ramp','fade']:
        # One event lies within the sustained chord, allowing its pitch path
        # to be compared while all files retain identical input timing.
        d=np.where(t<4.5,rate*.375,rate*.525)
        np.column_stack([d,np.full(frames,.35),np.full(frames,.5)]).astype('<f8').tofile(tmp/'trajectory.raw')
        subprocess.run([str(time_binary),'lagrange3',mode,str(tmp/'input.raw'),str(tmp/'trajectory.raw'),str(tmp/'output.raw'),'2400'],check=True,capture_output=True)
        name=f'01-delay-{mode}50'if mode=='ramp'else'02-delay-fade50'
        outputs[name]=np.fromfile(tmp/'output.raw',dtype='<f8').reshape(-1,2)
        parameters[name]=dict(kind='delay',method='lagrange3',time_ms=[375,525],change_seconds=4.5,
                              transition=mode,transition_ms=50,feedback=.35,mix=.5,dry_delay_samples=0)
    cases=[('03-chorus2',.020,.002,.7,0,.5,1,2,0),
           ('04-chorus4',.020,.002,.7,0,.5,1,4,0),
           ('05-flanger-positive-feedback',.0025,.002,.25,.7,.5,1,1,0),
           ('06-flanger-negative-feedback',.0025,.002,.25,-.7,.5,1,1,0),
           ('07-flanger-negative-wet',.0025,.002,.25,.7,.5,-1,1,0),
           ('08-flanger-through-zero',.005,(240-17)/rate,.25,0,.5,-1,1,240)]
    for name,center,depth,lfo,g,mix,sign,taps,dry in cases:
        np.tile([rate*center,rate*depth,lfo,g,mix,sign,taps,dry],(frames,1)).astype('<f8').tofile(tmp/'trajectory.raw')
        subprocess.run([str(mod_binary),'lagrange3','sine',str(tmp/'input.raw'),str(tmp/'trajectory.raw'),str(tmp/'output.raw'),str(tmp/'trace.raw'),str(rate)],check=True,capture_output=True)
        outputs[name]=np.fromfile(tmp/'output.raw',dtype='<f8').reshape(-1,2)
        parameters[name]=dict(kind='chorus'if taps>1 else'flanger',method='lagrange3',center_ms=center*1000,
            depth_ms=depth*1000,rate_hz=lfo,rate_ratios=[1,.83,1.19,.67][:taps],
            initial_phase=[i/taps for i in range(taps)],lfo='sine',feedback=g,mix=mix,wet_sign=sign,
            taps=taps,tap_gain=1 if taps==1 else 2/taps,dry_delay_samples=dry)

gain=.8;rows=[];curves={};block=480
for name,y in outputs.items():
    assert y.shape==(frames,2) and np.isfinite(y).all()
    audio=y*gain;assert abs(audio).max()<1
    integers=np.rint(audio*8388608).astype(np.int32)
    packed=np.stack([integers&255,(integers>>8)&255,(integers>>16)&255],axis=-1).astype(np.uint8)
    path=OUT/f'{name}.wav'
    with wave.open(str(path),'wb')as writer:
        writer.setnchannels(2);writer.setsampwidth(3);writer.setframerate(rate);writer.writeframes(packed.tobytes())
    # Decode the published PCM bytes to verify range, ordering and quantization.
    with wave.open(str(path),'rb')as reader:
        assert(reader.getnchannels(),reader.getsampwidth(),reader.getframerate(),reader.getnframes())==(2,3,rate,frames)
        raw=np.frombuffer(reader.readframes(frames),np.uint8).reshape(-1,2,3).astype(np.int32)
    decoded=raw[:,:,0]|(raw[:,:,1]<<8)|(raw[:,:,2]<<16)
    decoded=np.where(decoded&(1<<23),decoded-(1<<24),decoded)/8388608
    difference=float(abs(decoded-audio).max());assert difference<=2**-24
    rows.append(dict(name=name,parameters=parameters[name],common_gain=gain,
        source_peak=float(abs(y).max()),published_peak=float(abs(decoded).max()),
        published_rms=float(np.sqrt(np.mean(decoded**2))),
        pcm24_max_abs_quantization=difference,sha256=hashlib.sha256(path.read_bytes()).hexdigest(),bytes=path.stat().st_size))
    curves[name]=np.sqrt(np.mean(y.reshape(-1,block,2)**2,axis=(1,2)))
np.savez_compressed(OUT/'rms-curves.npz',time_seconds=(np.arange(frames//block)+.5)*block/rate,**curves)
(OUT/'manifest.json').write_text(json.dumps(dict(sample_rate=rate,channels=2,seconds=seconds,
    format='PCM signed 24-bit little endian; round to nearest, no dither',common_gain=gain,
    source='Mono synthetic phrase: 5 decaying harmonic plucks; 3-note sustained chord; four bipolar 2-sample clicks; final 2s zero input',
    sections=[dict(start=0,end=3,name='plucks'),dict(start=3,end=6,name='sustained chord'),dict(start=6,end=8,name='clicks'),dict(start=8,end=10,name='zero input / tail')],
    alignment='Original time retained; only through-zero includes 240-sample Dry latency. No per-file loudness or peak normalization.',
    purpose='Compare pitch trajectory, stereo/tap averaging and comb/feedback character; not a perceptual ranking.',
    binary_sha256={p.name:hashlib.sha256(p.read_bytes()).hexdigest()for p in [mod_binary,time_binary]},files=rows),indent=2)+'\n')
fig,axes=plt.subplots(3,1,figsize=(12,8),sharex=True)
times=(np.arange(frames//block)+.5)*block/rate
groups=[['00-dry','01-delay-ramp50','02-delay-fade50'],['00-dry','03-chorus2','04-chorus4'],
        ['05-flanger-positive-feedback','06-flanger-negative-feedback','07-flanger-negative-wet','08-flanger-through-zero']]
for ax,names in zip(axes,groups):
    for name in names:ax.plot(times,20*np.log10(np.maximum(curves[name]*gain,1e-6)),label=name[3:])
    ax.set_ylim(-65,0);ax.grid(alpha=.2);ax.legend(fontsize=8,ncol=2);ax.set_ylabel('10 ms RMS (dBFS)')
    for boundary in [3,6,8]:ax.axvline(boundary,color='gray',lw=.7,ls=':')
axes[-1].set_xlabel('Time (seconds)')
fig.suptitle('Listening examples: identical 10-second input and common gain 0.8\n0–3 s plucks · 3–6 s chord · 6–8 s clicks · 8–10 s tail')
fig.tight_layout();fig.savefig(OUT/'listening-levels.png',dpi=160);plt.close(fig)
print(json.dumps({'files':len(rows),'bytes':sum(r['bytes']for r in rows),'maximum_published_peak':max(r['published_peak']for r in rows)}))
