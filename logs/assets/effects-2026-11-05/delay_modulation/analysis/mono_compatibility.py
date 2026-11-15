"""DM15: mono fold power, frozen-tap cancellation and common stereo Flanger."""
import os
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'analysis/.mplconfig'))
import hashlib,json,subprocess,tempfile,wave
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

OUT=ROOT/'results/mono-compatibility';OUT.mkdir(exist_ok=True)
rate=48000;frames=rate*10;n=np.arange(frames);t=n/rate;start=2*rate
rng=np.random.Generator(np.random.PCG64(2026110503));white=rng.uniform(-.25,.25,frames)
x=np.column_stack([white,white])
binary=ROOT/'analysis/modulation-probe'
variants=[('sine',1),('sine',2),('sine',4),('random',2),('random',4)]
length=8192;hop=4096;window=np.hanning(length);frequency=np.fft.rfftfreq(length,1/rate)
centers=1000*2.0**(np.arange(-15,13)/3)
def powers(signal):
    transforms=np.array([np.fft.rfft(signal[k:k+length]*window[:,None],axis=0)
                         for k in range(start,frames-length+1,hop)])
    l,r=transforms[:,:,0],transforms[:,:,1]
    return np.mean(abs(l)**2,axis=0),np.mean(abs(r)**2,axis=0),np.mean(l*np.conj(r),axis=0)
def db(v):return 10*np.log10(np.maximum(v,1e-30))
def bands(power):
    return np.array([power[(frequency>=f/2**(1/6))&(frequency<f*2**(1/6))].sum()for f in centers])
def process(tmp,signal,parameters,kind='sine'):
    signal.astype('<f8').tofile(tmp/'input.raw')
    np.tile(parameters,(frames,1)).astype('<f8').tofile(tmp/'trajectory.raw')
    subprocess.run([str(binary),'lagrange3',kind,str(tmp/'input.raw'),str(tmp/'trajectory.raw'),
                    str(tmp/'output.raw'),str(tmp/'trace.raw'),str(rate)],check=True,capture_output=True)
    return (np.fromfile(tmp/'output.raw',dtype='<f8').reshape(-1,2),
            np.fromfile(tmp/'trace.raw',dtype='<f8').reshape(-1,4))
records=[];psds={'frequency_hz':frequency,'band_centers_hz':centers};delay_traces={}
input_power=powers(x)[0]
previous=json.loads((ROOT/'results/chorus-stereo/metrics.json').read_text())['records']
with tempfile.TemporaryDirectory()as directory:
    tmp=Path(directory)
    for kind,voices in variants:
        wet,trace=process(tmp,x,[rate*.02,rate*.002,.7,0,1,1,voices,0],kind)
        delay_traces[f'{voices}_{kind}']=trace
        for mix in [.5,1.]:
            y=(1-mix)*x+mix*wet;span=y[start:];mono=span.mean(axis=1)
            pl,pr,slr=powers(y);pstereo=(pl+pr)/2;pmono=(pl+pr+2*slr.real)/4
            name=f'{voices}_{kind}_{mix:g}';ratio=bands(pmono)/bands(pstereo)
            broadband=float(db(np.mean(mono**2)/np.mean(span**2)))
            old=next(r for r in previous if r['input']=='mono_white'and r['method']=='lagrange3'and r['voices']==voices and r['lfo']==kind and r['mix']==mix)
            assert abs(broadband-old['mono_fold_energy_db'])<1e-12
            psds[name+'_fold_db']=db(ratio);psds[name+'_stereo_input_db']=db(bands(pstereo)/bands(input_power))
            psds[name+'_mono_input_db']=db(bands(pmono)/bands(input_power))
            records.append(dict(name=name,lfo=kind,voices=voices,mix=mix,broadband_fold_db=broadband,
                deepest_third_octave_fold_db=float(db(ratio).min()),
                deepest_band_center_hz=float(centers[np.argmin(ratio)]),
                previous_DM07_metric_difference=broadband-old['mono_fold_energy_db']))
    # The existing Flanger uses one shared LFO for L/R: its linear operation
    # commutes with mono folding, even though Dry/Wet can cancel internally.
    chord=np.zeros((frames,2))
    for k,f in enumerate([110,164.813778,220,277.182631]):
        for h in range(1,13):
            chord[:,0]+=.045/h*np.sin(2*np.pi*f*h*t)
            chord[:,1]+=.045/h*np.sin(2*np.pi*f*h*t+.17*k+.11*h)
    chord*= (np.minimum((t%1.5)/.02,1)*np.exp(-1.2*(t%1.5)))[:,None]
    flanger=[]
    for name,zero,sign,g in [('regular-positive',False,1,.7),('regular-negative-wet',False,-1,.7),
                             ('regular-negative-feedback',False,1,-.7),('through-zero',True,-1,0)]:
        center=rate*(.005 if zero else .0025);depth=center-17 if zero else rate*.002;dry=int(center)if zero else 0
        params=[center,depth,.25,g,.5,sign,1,dry]
        stereo,_=process(tmp,chord,params)
        folded,_=process(tmp,np.repeat(chord.mean(axis=1)[:,None],2,axis=1),params)
        error=stereo.mean(axis=1)-folded[:,0]
        flanger.append(dict(name=name,feedback=g,wet_sign=sign,dry_delay_samples=dry,
                            fold_before_vs_after_max_abs=float(abs(error).max()),
                            folded_input_channel_difference=float(abs(folded[:,0]-folded[:,1]).max())))

# Freeze actual tap positions at several instants; this is an instantaneous
# FIR approximation, not a transfer function for the full time-varying system.
frozen_f=np.linspace(20,5000,8192);omega=2*np.pi*frozen_f/rate;frozen={'frequency_hz':frozen_f};frozen_records=[]
def transfer(d):
    integer=np.floor(d);u=d-integer
    weights=[-u*(u-1)*(u-2)/6,(u+1)*(u-1)*(u-2)/2,-(u+1)*u*(u-2)/2,(u+1)*u*(u-1)/6]
    return sum(w*np.exp(-1j*omega*(integer+j))for w,j in zip(weights,[-1,0,1,2]))
for voices in [2,4]:
    for mix in [.5,1.]:
        for time in [2.,4.,6.,8.]:
            ds=delay_traces[f'{voices}_sine'][int(time*rate),:voices]
            taps=[transfer(d)for d in ds]
            hl=1-mix+mix*sum(taps[::2])*(2/voices)
            hr=1-mix+mix*sum(taps[1::2])*(2/voices)
            stereo=(abs(hl)**2+abs(hr)**2)/2;mono=abs((hl+hr)/2)**2
            ratio=np.divide(mono,stereo,out=np.ones_like(mono),where=stereo>1e-24)
            key=f'{voices}_{mix:g}_{time:g}';frozen[key]=db(ratio)
            frozen_records.append(dict(voices=voices,mix=mix,time=time,delay_samples=ds.tolist(),
                minimum_fold_db_on_grid=float(db(ratio).min()),frequency_hz=float(frozen_f[np.argmin(ratio)])))
transfer_checks=[]
with tempfile.TemporaryDirectory()as directory:
    tmp=Path(directory);impulse=np.zeros((4096,2));impulse[0]=1;impulse.astype('<f8').tofile(tmp/'input.raw')
    for d in sorted(set(d for row in frozen_records for d in row['delay_samples'])):
        np.tile([d,0,1],(4096,1)).astype('<f8').tofile(tmp/'trajectory.raw')
        subprocess.run([str(ROOT/'snapshots/DM01/effects'),'probe','lagrange3',str(tmp/'input.raw'),
                        str(tmp/'trajectory.raw'),str(tmp/'output.raw')],check=True,capture_output=True)
        impulse_response=np.fromfile(tmp/'output.raw',dtype='<f8').reshape(-1,2)[:,0]
        nonzero=np.flatnonzero(impulse_response)
        actual=sum(impulse_response[k]*np.exp(-1j*omega*k)for k in nonzero)
        difference=float(abs(actual-transfer(d)).max());assert difference<1e-12
        transfer_checks.append(dict(delay_samples=d,max_complex_difference=difference))
np.savez_compressed(OUT/'band-powers.npz',**psds)
np.savez_compressed(OUT/'frozen-fold.npz',**frozen)
(OUT/'metrics.json').write_text(json.dumps(dict(sample_rate=rate,seconds=10,exclude_initial_seconds=2,
    method='Lagrange3 Farrow from fixed DM01',input_seed=2026110503,lfo_seed='0x74321abc + tap_index*137',
    psd=dict(window='Hann symmetric',samples=length,hop=hop,averaging='mean unnormalized squared FFT; ratios cancel scale'),
    frequency_bands='1/3 octave, centers 1000*2^(k/3), k=-15..12',
    fold_definition='(L+R)/2; PSD ratio versus (P_L+P_R)/2',
    frozen_definition='Keep actual sine-LFO tap delays fixed; valid FIR response for that frozen configuration, not an LTI model of the moving effect',
    binary_sha256=hashlib.sha256(binary.read_bytes()).hexdigest(),chorus=records,
    frozen=frozen_records,frozen_transfer_checks=transfer_checks,flanger=flanger),indent=2)+'\n')
fig,axes=plt.subplots(1,2,figsize=(12,4.6),sharex=True,sharey=True)
for ax,mix in zip(axes,[.5,1.]):
    for kind,voices in variants:
        ax.semilogx(centers,psds[f'{voices}_{kind}_{mix:g}_fold_db'],label=f'{voices} taps / {kind}')
    ax.set_title(f'Mix {100*mix:g}%');ax.grid(alpha=.25);ax.set_xlabel('Band center (Hz)');ax.set_ylim(-5,.3)
axes[0].set_ylabel('Mono / average stereo power (dB)');axes[0].legend(fontsize=8,ncol=2)
fig.suptitle('Chorus mono fold: time-averaged 1/3-octave power\nSame mono noise, LFO seeds and 20 ± 2 ms trajectories as DM07; cubic, 48 kHz')
fig.tight_layout();fig.savefig(OUT/'mono-band-power.png',dpi=160);plt.close(fig)
fig,axes=plt.subplots(2,2,figsize=(12,7),sharex=True,sharey=True)
for row,voices in enumerate([2,4]):
    for col,mix in enumerate([.5,1.]):
        ax=axes[row,col]
        for time in [2.,4.]:ax.plot(frozen_f,frozen[f'{voices}_{mix:g}_{time:g}'],label=f'Frozen at {time:g} s',alpha=.85)
        ax.set_title(f'{voices} sine taps / Mix {mix*100:g}%');ax.grid(alpha=.2);ax.set_xlim(20,2000);ax.set_ylim(-50,1);ax.legend(fontsize=8)
for ax in axes[:,0]:ax.set_ylabel('Frozen mono / stereo power (dB)')
for ax in axes[1]:ax.set_xlabel('Frequency (Hz)')
fig.suptitle('Momentary cancellation moves with the tap positions\nFrozen-tap FIR responses; deep notches are not the time-averaged result above')
fig.tight_layout();fig.savefig(OUT/'frozen-mono-notches.png',dpi=160);plt.close(fig)
print(json.dumps({'chorus':len(records),'frozen':len(frozen_records),'flanger':flanger}))
