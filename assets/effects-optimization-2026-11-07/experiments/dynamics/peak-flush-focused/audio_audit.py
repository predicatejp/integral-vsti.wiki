from pathlib import Path
import hashlib,importlib.util,json,os,subprocess,tempfile
import numpy as np
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
spec=importlib.util.spec_from_file_location('shared_audio_metric',ROOT/'experiments/shared/stage2/audio_audit.py');audit=importlib.util.module_from_spec(spec);spec.loader.exec_module(audit)
rows=[];plan=json.loads((HERE/'plan.json').read_text());manifest=json.loads((HERE/'manifest.json').read_text());assert manifest['compiled']
for path,digest in manifest['binary_sha256'].items():assert hashlib.sha256((ROOT/path).read_bytes()).hexdigest()==digest
with tempfile.TemporaryDirectory(prefix='wave-',dir=HERE)as temporary:
 for case in plan['cases']:
  waves=[];hashes={}
  for side in ['before','after']:
   p=Path(temporary)/f'{side}.f64';s=case[side];args=[str(x).replace('{burn}','10')for x in s['args']]
   subprocess.run(['taskset','-c','20',str(ROOT/s['binary']),*args],cwd=ROOT,env=os.environ|{'RAW_OUTPUT':str(p)},check=True,stdout=subprocess.DEVNULL)
   assert p.stat().st_size==48000*6*16;hashes[side]=hashlib.sha256(p.read_bytes()).hexdigest();waves.append(np.fromfile(p,dtype='<f8').reshape(-1,2));p.unlink()
  row={'name':case['name'],'wave_sha256':hashes,**audit.metric(*waves)}
  if '/off/'in case['name']:assert row['startup_and_measurement']['bit_identical']
  rows.append(row)
(HERE/'audio-audit.json').write_text(json.dumps(rows,indent=2)+'\n')
(HERE/'audio-complete.json').write_text(json.dumps({'pairs':len(rows),'all_passed':True,'plan_sha256':hashlib.sha256((HERE/'plan.json').read_bytes()).hexdigest()},indent=2)+'\n')
print('peak-flush-focused audio PASS',len(rows))
