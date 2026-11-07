from pathlib import Path
import json,os,subprocess,hashlib
import numpy as np
R=Path(__file__).resolve().parents[2]
plan=json.loads((R/'experiments/layout-front/plan.json').read_text());results=[]
def metric(reference,current):
 assert reference.shape==current.shape
 assert np.isfinite(reference).all() and np.isfinite(current).all()
 error=current-reference; ref=float(np.sqrt(np.mean(reference*reference))); err=float(np.sqrt(np.mean(error*error)))
 db=float(20*np.log10(err/ref)) if err and ref else None
 assert (err==0 if ref==0 else err/ref<=1e-4),(ref,err,db)
 return {'reference_rms':ref,'error_rms':err,'relative_rms_db':db,'max_absolute_error':float(np.max(np.abs(error))),'bit_identical':bool(np.array_equal(reference.view(np.uint64),current.view(np.uint64)))}
for i,c in enumerate(plan['cases']):
 waves=[]; hashes=[]
 for side in ['before','after']:
  raw=R/'experiments/layout'/'audit.f64';spec=c[side]
  subprocess.run([str(R/spec['binary']),*[str(s).replace('{burn}','10') for s in spec['args']]],cwd=R,env=os.environ|{'RAW_OUTPUT':str(raw)},check=True,stdout=subprocess.DEVNULL)
  assert raw.exists(),c['name']
  waves.append(np.fromfile(raw,dtype='<f8')); hashes.append(hashlib.sha256(raw.read_bytes()).hexdigest());raw.unlink()
 frame_count=len(waves[0])//2; rate=frame_count//6
 assert frame_count==rate*6,(c['name'],frame_count)
 metrics={'startup_and_measurement':metric(*waves),'measurement':metric(waves[0][rate*4:],waves[1][rate*4:])}
 if '/off/' in c['name'] or c['name'].endswith('/off'):
  assert metrics['startup_and_measurement']['bit_identical'],(c['name'],'bypass')
 results.append({'case':c['name'],'sample_rate':rate,'frames':frame_count,'wave_sha256':dict(zip(['before','after'],hashes)),**metrics})
 if (i+1)%25==0:print('audio preflight',i+1,'/',len(plan['cases']),flush=True)
(R/'experiments/layout-front/audio-audit.json').write_text(json.dumps(results,indent=2)+'\n')
print('audio preflight PASS',len(results),flush=True)
