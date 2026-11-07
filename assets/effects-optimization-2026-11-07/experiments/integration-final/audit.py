#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import hashlib,json,os,subprocess,sys,tempfile
import numpy as np
D=Path(__file__).resolve().parent;R=D.parent.parent
sys.path.insert(0,str(R/'harness'))
from audio_audit import metric
plan=json.loads((D/'audio-plan.json').read_text());results=[]
with tempfile.TemporaryDirectory(dir=D,prefix='audio-') as tmp:
 raw=Path(tmp)/'wave.f64'
 for i,c in enumerate(plan['cases']):
  waves=[];hashes={}
  for side in ['before','after']:
   p=c[side]
   subprocess.run([str(R/p['binary']),*[str(x).replace('{burn}','10') for x in p['args']]],env=os.environ|{'RAW_OUTPUT':str(raw)},check=True,stdout=subprocess.DEVNULL)
   hashes[side]=hashlib.sha256(raw.read_bytes()).hexdigest();waves.append(np.fromfile(raw,dtype='<f8'));raw.unlink()
  m=metric(*waves)
  if '/off/' in c['name']:assert m['bit_identical'],c['name']
  results.append({'case':c['name'],'wave_sha256':hashes,**m})
  if (i+1)%50==0:print('audio',i+1,flush=True)
(D/'audio-audit.json').write_text(json.dumps(results,indent=2)+'\n')
print('PASS',len(results),flush=True)
