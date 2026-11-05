#!/usr/bin/env python3
from pathlib import Path
import json,subprocess,tempfile,hashlib
import numpy as np
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results'/'truepeak-audio';OUT.mkdir(parents=True,exist_ok=True)
BEFORE=ROOT/'snapshots'/'initial'/'dynamics-bench';AFTER=ROOT/'truepeak'/'dynamics-bench'
def render(binary,case,rate,x,p=None,events=None):
 with tempfile.TemporaryDirectory(dir=OUT)as d:
  d=Path(d);x.astype('<f8').tofile(d/'input');cmd=[str(binary),'render',case,str(rate),str(d/'input'),str(d/'output'),str(d/'gain')]
  if p is not None:cmd+=list(map(str,p))
  if events is not None:(d/'events').write_text('\n'.join(','.join(map(str,[at]+v))for at,v in events));cmd.append(str(d/'events'))
  meta=json.loads(subprocess.check_output(cmd,text=True));return np.fromfile(d/'output',dtype='<f8').reshape(-1,2),np.fromfile(d/'gain',dtype='<f8').reshape(-1,2),meta
rng=np.random.default_rng(2026110502);x=rng.uniform(-4,4,(16000,2));x[10000:]=0;p=[-18,4,6,10,100,-1,0,0];events=[(500,p[:5]+[-6,12,0]),(1000,p[:3]+[0,0,-1,0,0]),(2000,[-30,8,0,50,300,-12,6,0]),(9000,p)]
comp=[f'comp.{m}.{link}.fixture'for m in ['peaklog','peaklinear','rmsiir','rmswindow','gainlinear']for link in ['max','energy','independent']]
lim=[f'limit.{m}.{link}.{d}.fixture'for m in ['instant','box','triangle','compensated']for link in ['max','independent']for d in [0,1,5]]
rows=[]
for rate in [44100,48000,96000]:
 for case in comp+lim:
  a,ga,_=render(BEFORE,case,rate,x,p,events);b,gb,meta=render(AFTER,case,rate,x,p,events);row={'case':case,'rate':rate,'frames':len(x),'max_audio_error':float(abs(a-b).max()),'max_gain_error':float(abs(ga-gb).max()),'audio_bits_equal':bool(np.array_equal(a.view('u8'),b.view('u8'))),'gain_bits_equal':bool(np.array_equal(ga.view('u8'),gb.view('u8')))};assert row['audio_bits_equal']and row['gain_bits_equal'];rows.append(row)
latency=[]
for rate in [44100,48000,96000]:
 for delay in [0,1,5]:
  q=np.zeros((2000,2));q[0]=[.01,.02];y,g,meta=render(AFTER,f'tp.itu.max.{delay}.impulse',rate,q,p);expected=6+int(delay*rate*.001+.5);assert meta['latency_samples']==expected;wanted=np.zeros_like(q);wanted[expected]=q[0];assert np.array_equal(y,wanted);latency.append({'rate':rate,'lookahead_ms':delay,**meta,'unity_gain':bool(np.all(g==1)),'expected_audio_bits':bool(np.array_equal(y.view('u8'),wanted.view('u8')))})
j={'same_core_cases':rows,'latency_cases':latency,'seed':2026110502,'before_sha256':hashlib.sha256(BEFORE.read_bytes()).hexdigest(),'after_sha256':hashlib.sha256(AFTER.read_bytes()).hexdigest()};(OUT/'validation.json').write_text(json.dumps(j,indent=2)+'\n');print(json.dumps({'exact_core_cases':len(rows),'latency_cases':len(latency)}))
