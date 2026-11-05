"""DM17: observed tail behavior of existing interpolation methods in feedback."""
import os
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
os.environ.setdefault('MPLCONFIGDIR',str(ROOT/'analysis/.mplconfig'))
import hashlib,json,subprocess,tempfile
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

OUT=ROOT/'results/time-varying-feedback';OUT.mkdir(exist_ok=True)
rate=48000;seconds=20;frames=rate*seconds;n=np.arange(frames);t=n/rate;end=rate//2
binary=ROOT/'snapshots/DM06/effects'
methods=['linear','lagrange3','sinc32','allpass1','allpass1-normalized','allpass1-zero','allpass1-normalized-zero']
trajectories={
    'fixed':np.full(frames,120.37),
    'flanger-lfo':120.37+96*np.sin(2*np.pi*.25*t),
    'time-step':np.where((np.floor(t/.1).astype(int)%2)==0,120.37,200.37),
    'fast-lfo':480.37+192*np.sin(2*np.pi*5*t)}
conditions=[(trajectory,g)for trajectory in trajectories for g in [.7,.95]]
conditions +=[(trajectory,.995)for trajectory in ['flanger-lfo','fast-lfo']]
rng=np.random.Generator(np.random.PCG64(2026110517))
signals={'noise':rng.uniform(-.25,.25,frames),'tone18k':.25*np.sin(2*np.pi*18000*t)}
for value in signals.values():value[end:]=0
block=4800;times=(np.arange(frames//block)+.5)*block/rate
records=[];fixed_checks=[];curves={'time_seconds':times}
def power_db(x):
    peak=float(abs(x).max())
    return -6000. if peak==0 else 20*np.log10(peak)+10*np.log10(np.mean((x/peak)**2))
with tempfile.TemporaryDirectory()as directory:
    tmp=Path(directory)
    for signal,mono in signals.items():
        np.column_stack([mono,mono]).astype('<f8').tofile(tmp/'input.raw')
        input_power=power_db(mono[:end]);input_energy_db=input_power+10*np.log10(end)
        for trajectory,g in conditions:
            np.column_stack([trajectories[trajectory],np.full(frames,g),np.ones(frames)]).astype('<f8').tofile(tmp/'trajectory.raw')
            direct={}
            for method in methods:
                subprocess.run([str(binary),'probe',method,str(tmp/'input.raw'),str(tmp/'trajectory.raw'),str(tmp/'output.raw')],check=True,capture_output=True)
                y=np.fromfile(tmp/'output.raw',dtype='<f8').reshape(-1,2)[:,0]
                finite=bool(np.isfinite(y).all())
                if not finite:
                    records.append(dict(signal=signal,trajectory=trajectory,feedback=g,method=method,finite=False));continue
                if trajectory=='fixed':
                    if method in ['allpass1','allpass1-zero']:direct[method]=y.copy()
                    if 'normalized'in method:
                        before=direct[method.replace('-normalized','')]
                        difference=float(abs(before-y).max());assert difference<1e-12
                        fixed_checks.append(dict(signal=signal,feedback=g,method=method,max_abs=difference))
                window_power=np.array([power_db(chunk)for chunk in y.reshape(-1,block)])
                peak=np.max(abs(y.reshape(-1,block)),axis=1)
                key=f'{signal}_{trajectory}_{g:g}_{method}'
                curves[key+'_power_db']=window_power;curves[key+'_peak']=peak
                tail=y[end:];tail_db=power_db(tail)+10*np.log10(len(tail))-input_energy_db
                selected=(times>=.5)&(window_power>input_power-120)
                # A descriptive trend over the observed above-floor tail, not a
                # system-wide stability proof or a T60 extrapolation.
                fit=np.polyfit(times[selected],window_power[selected],1)if selected.sum()>2 else None
                records.append(dict(signal=signal,trajectory=trajectory,feedback=g,method=method,finite=True,
                    output_peak=float(abs(y).max()),tail_peak=float(abs(tail).max()),
                    observed_tail_energy_over_input_db=float(tail_db),
                    last_second_power_over_input_db=float(power_db(y[-rate:])-input_power),
                    above_minus120db_tail_blocks=int(selected.sum()),
                    observed_tail_power_slope_db_per_second=float(fit[0])if fit is not None else None))
np.savez_compressed(OUT/'tail-curves.npz',**curves)
(OUT/'metrics.json').write_text(json.dumps(dict(rate=rate,seconds=seconds,input_duration_seconds=.5,
    input_seed=2026110517,inputs='mono uniform noise ±0.25 or 18 kHz sine peak 0.25; zero input from 0.5 s',
    methods=methods,conditions=[dict(trajectory=q,feedback=g)for q,g in conditions],
    trajectories={'fixed':'D=120.37 samples','flanger-lfo':'D=120.37+96*sin(2π*0.25*t)',
                  'time-step':'D=120.37 / 200.37, alternating every 100 ms',
                  'fast-lfo':'D=480.37+192*sin(2π*5*t)'},
    classifications='Flanger .25 Hz and feedback .7/.95 are operating comparisons; 100ms steps, 5Hz/depth4ms and feedback .995 are diagnostic conditions.',
    float_environment='Frozen DM06 offline probe: inherited process MXCSR; no explicit FTZ/DAZ change. No CPU timing is performed here.',
    observation='100 ms windows; finite-duration observation, not a proof of stability over arbitrary trajectories or feedback values',
    binary_sha256=hashlib.sha256(binary.read_bytes()).hexdigest(),fixed_normalized_checks=fixed_checks,
    records=records),indent=2,allow_nan=False)+'\n')
import sys
subprocess.run([sys.executable,str(ROOT/'analysis/plot_feedback_tails.py')],check=True)
print(json.dumps({'cases':len(records),'nonfinite':sum(not r['finite']for r in records),'maximum_tail_peak':max(r.get('tail_peak',0)for r in records)}))
