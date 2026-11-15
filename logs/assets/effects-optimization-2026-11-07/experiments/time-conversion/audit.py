from pathlib import Path
import json,os,subprocess
import numpy as np
R=Path(__file__).resolve().parent;ROOT=R.parent.parent
rows=[]
for c in json.loads((R/'plan.json').read_text())['cases']:
 waves=[]
 for side in ['before','after']:
  raw=R/'audit.f64';spec=c[side];subprocess.run([str(ROOT/spec['binary']),*[s.replace('{burn}','10') for s in spec['args']]],env=os.environ|{'RAW_OUTPUT':str(raw)},check=True,stdout=subprocess.DEVNULL);waves.append(np.fromfile(raw,dtype='<f8'));raw.unlink()
 diff=waves[1]-waves[0];error=float(np.sqrt(np.mean(diff*diff)));reference=float(np.sqrt(np.mean(waves[0]*waves[0])));db=float(20*np.log10(error/reference)) if error else None
 assert db is None or db<=-80,(c['name'],db)
 rows.append({'case':c['name'],'relative_rms_db':db,'max_absolute_error':float(np.max(np.abs(diff)))})
(R/'audio-audit.json').write_text(json.dumps(rows,indent=2));print('time conversion audio audit PASS',len(rows))
