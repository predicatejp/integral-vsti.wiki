from pathlib import Path
import json,subprocess,os
import numpy as np
D=Path(__file__).resolve().parent;R=D.parent.parent
plan=json.loads((D/'plan.json').read_text());rows=[]
for case in plan['cases']:
 audio=[]
 for side in ['before','after']:
  spec=case[side];p=D/'audio.f64';cmd=[str(R/spec['binary']),*[str(x).replace('{burn}','10') for x in spec['args']]]
  subprocess.run(cmd,cwd=R,env=os.environ|{'RAW_OUTPUT':str(p)},stdout=subprocess.DEVNULL,check=True)
  a=np.fromfile(p,dtype='<f8');p.unlink();assert len(a)==6*48000*2 and np.isfinite(a).all();audio.append(a)
 ref,after=audio;d=after-ref;absolute=float(np.max(abs(d)));den=float(np.linalg.norm(ref));rel=float(np.linalg.norm(d)/den) if den else 0.0
 assert absolute==0 if den==0 else rel<=1e-4
 bit=bool(np.array_equal(ref.view(np.uint64),after.view(np.uint64)))
 if '/off/' in case['name'] or case['name'].endswith('/off'):assert bit
 rows.append({'name':case['name'],'relative_rms':rel,'max_absolute':absolute,'bit_identical':bit})
(D/'audio-audit.json').write_text(json.dumps(rows,indent=2)+'\n')
print('full audio PASS',len(rows),flush=True)
