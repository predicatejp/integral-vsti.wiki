"""Independent full-history recurrence for the time-varying allpass counterexamples."""
import hashlib,json,math,subprocess,tempfile
from pathlib import Path
import numpy as np
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'results/time-varying-feedback'
rate=48000;frames=rate*20;t=np.arange(frames)/rate
x=.25*np.sin(2*np.pi*18000*t);x[rate//2:]=0
cases=[('fast-lfo',.95,'allpass1-zero'),('fast-lfo',.995,'allpass1-zero'),
       ('flanger-lfo',.995,'allpass1-zero'),('fast-lfo',.995,'allpass1'),
       ('fast-lfo',.995,'allpass1-normalized'),('fast-lfo',.995,'allpass1-normalized-zero')]
records=[]
with tempfile.TemporaryDirectory()as directory:
    tmp=Path(directory);np.column_stack([x,x]).astype('<f8').tofile(tmp/'input.raw')
    for trajectory,g,method in cases:
        d=120.37+96*np.sin(2*np.pi*.25*t) if trajectory=='flanger-lfo' else 480.37+192*np.sin(2*np.pi*5*t)
        np.column_stack([d,np.full(frames,g),np.ones(frames)]).astype('<f8').tofile(tmp/'trajectory.raw')
        subprocess.run([str(ROOT/'snapshots/DM06/effects'),'probe',method,str(tmp/'input.raw'),str(tmp/'trajectory.raw'),str(tmp/'output.raw')],check=True,capture_output=True)
        actual=np.fromfile(tmp/'output.raw',dtype='<f8').reshape(-1,2)[:,0]
        # Full chronological storage instead of a masked ring; no shared Rust
        # code, no coefficient table, no vectorized approximation.
        history=np.zeros(frames);expected=np.zeros(frames);previous_input=0.;state=0.
        zero=method.endswith('-zero');normalized='normalized'in method
        for i in range(frames):
            delay=float(d[i]);integer=math.floor(delay-(0. if zero else .5));delta=delay-integer
            a=(1-delta)/(1+delta);v=float(history[i-integer]) if i>=integer else 0.
            if normalized:
                b=math.sqrt(1-a*a);y=a*v+b*state;state=b*v-a*state
            else:
                y=a*(v-state)+previous_input;previous_input=v;state=y
            expected[i]=y;history[i]=float(x[i])+g*y
        error=actual-expected;scale=float(abs(actual).max())
        relative=float(abs(error).max()/scale)
        assert relative<1e-11
        records.append(dict(trajectory=trajectory,feedback=g,method=method,
            maximum_absolute_difference=float(abs(error).max()),maximum_difference_over_reference_peak=relative,
            actual_peak=scale,reference_peak=float(abs(expected).max()),numerically_equal=bool(np.array_equal(actual,expected))))
(OUT/'independent-reference.json').write_text(json.dumps(dict(
    reference='Independent Python f64 recurrence with full chronological delay history. Direct: y=a*(v-previous_y)+previous_v. Normalized: y=a*v+b*s; s_next=b*v-a*s. Both write x+g*y.',
    rate=rate,frames=frames,input='18kHz peak0.25 burst for0.5s, then zero',records=records),indent=2)+'\n')
print(json.dumps(records))
