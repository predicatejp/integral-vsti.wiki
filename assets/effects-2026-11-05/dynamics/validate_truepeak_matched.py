#!/usr/bin/env python3
from pathlib import Path
import json,subprocess,tempfile,hashlib
import numpy as np
ROOT=Path(__file__).resolve().parent;OUT=ROOT/'results/truepeak-matched';OUT.mkdir(parents=True,exist_ok=True);BEFORE=ROOT/'truepeak/dynamics-bench';AFTER=ROOT/'truepeak-matched/dynamics-bench'
def render(binary,case,rate,x,parameters=None,events=None):
 with tempfile.TemporaryDirectory(dir=OUT)as d:
  d=Path(d);x.astype('<f8').tofile(d/'input');cmd=[str(binary),'render',case,str(rate),str(d/'input'),str(d/'output'),str(d/'gain')]
  if parameters is not None:cmd+=list(map(str,parameters))
  if events is not None:(d/'events').write_text('\n'.join(','.join(map(str,[at]+p))for at,p in events));cmd.append(str(d/'events'))
  meta=json.loads(subprocess.check_output(cmd,text=True));return np.fromfile(d/'output',dtype='<f8'),np.fromfile(d/'gain',dtype='<f8'),meta
rng=np.random.default_rng(2026110507);rows=[];controls=[];params=[-18,4,6,10,100,-1,6,0];events=[(500,[-18,4,6,10,100,-6,12,0]),(1000,[-18,4,6,0,0,-1,0,0]),(2000,[-30,8,0,50,300,-12,6,0]),(9000,params)]
for rate in [44100,48000,96000]:
 for d in [0,1,5]:
  case=f'tp.itu.max.{d}.fixture';actual=json.loads(subprocess.check_output([str(AFTER),'inspect',case,str(rate)],text=True));assert abs(actual['input_gain_linear']-10**(.3))<1e-14;controls.append({'rate':rate,'lookahead_ms':d,**actual})
  for signal in ['random','tone','silence']:
   t=np.arange(16000)/rate;x=rng.uniform(-4,4,(16000,2))if signal=='random'else np.column_stack((2*np.sin(2*np.pi*1000*t),1.5*np.sin(2*np.pi*19000*t)))if signal=='tone'else np.zeros((16000,2));x[10000:]=0
   a,ga,_=render(BEFORE,case,rate,x,params,events);b,gb,_=render(AFTER,case,rate,x,params,events);c,gc,_=render(AFTER,case,rate,x);e,ge,_=render(AFTER,case,rate,x,params);checks=[np.array_equal(a.view('u8'),b.view('u8')),np.array_equal(ga.view('u8'),gb.view('u8')),np.array_equal(c.view('u8'),e.view('u8')),np.array_equal(gc.view('u8'),ge.view('u8'))];assert all(checks);rows.append({'rate':rate,'lookahead_ms':d,'signal':signal,'old_new_explicit_audio_bits_equal':bool(checks[0]),'old_new_explicit_gain_bits_equal':bool(checks[1]),'default_equals_explicit_default_audio_bits':bool(checks[2]),'default_equals_explicit_default_gain_bits':bool(checks[3])})
result={'cases':rows,'effective_controls':controls,'seed':2026110507,'old_binary_sha256':hashlib.sha256(BEFORE.read_bytes()).hexdigest(),'new_binary_sha256':hashlib.sha256(AFTER.read_bytes()).hexdigest()};(OUT/'validation.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({'cases':len(rows),'bit_exact':True}))
