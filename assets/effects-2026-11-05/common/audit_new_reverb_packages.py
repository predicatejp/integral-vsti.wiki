"""Rebuild RV09/RV10 from their downloaded-style archives and reproduce results."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess,sys,tarfile
import numpy as np
ROOT=Path(__file__).resolve().parent.parent
AUDIT=ROOT/'reverb/package-audit/new-rv09-rv10'
if AUDIT.exists():shutil.rmtree(AUDIT)
AUDIT.mkdir(parents=True)
specs={
 'rv09':('convolution_stereo','stereo_convolution_validation.py',['validation.json'],['selected-waveforms.npz']),
 'rv10':('fdn_passive','passive_damping_validation.py',['audio-metrics.json','energy-metrics.json','conditions.json'],['energy-traces.npz','audio-n4.npz','audio-n8.npz','audio-n16.npz']),
}
records=[]
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
for exp,(binary,analysis,metrics,arrays) in specs.items():
 archive=ROOT/f'reverb/results/{exp}/reproduction.tar.gz'
 with tarfile.open(archive) as a:
  for m in a.getmembers():
   assert (AUDIT/m.name).resolve().is_relative_to(AUDIT.resolve()) and (m.isfile() or m.isdir()),m.name
  a.extractall(AUDIT)
 base=AUDIT/exp;data=base/f'reverb/results/{exp}';original=ROOT/f'reverb/results/{exp}'
 manifest=json.loads((base/'source-sha256.json').read_text())
 assert all(digest(base/p)==h for p,h in manifest.items())
 commands=[['rustc','--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',f'reverb/snapshots/{exp}/{binary}_main.rs','-o',f'reverb/snapshots/{exp}/{binary}'],
 ['rustc','--edition=2024','-D','warnings','-C','opt-level=3','--test',f'reverb/snapshots/{exp}/{binary}.rs','-o',f'reverb/snapshots/{exp}/unit-tests'],
 [f'reverb/snapshots/{exp}/unit-tests'],[sys.executable,f'reverb/analysis/{analysis}'],[sys.executable,f'reverb/analysis/report_{exp}.py']]
 execution=[]
 for command in commands:
  result=subprocess.run(command,cwd=base,text=True,capture_output=True)
  execution.append({'command':['python3' if arg==sys.executable else arg for arg in command],'exit_code':result.returncode,'stdout':result.stdout.replace(str(base),'.'),'stderr':result.stderr.replace(str(base),'.')})
  assert result.returncode==0,result.stderr
  print(exp,command[-1],'passed',flush=True)
 for name in metrics:assert json.loads((data/name).read_text())==json.loads((original/name).read_text()),name
 checked=[]
 for name in arrays:
  with np.load(data/name) as a,np.load(original/name) as b:
   assert set(a.files)==set(b.files),name
   for key in a.files:
    left,right=a[key],b[key]
    assert left.dtype==right.dtype and left.shape==right.shape and left.tobytes()==right.tobytes(),(name,key)
   checked.append({'file':name,'arrays':len(a.files),'identical_dtype_shape_and_bytes':True})
 figures=[]
 for p in (data/'figures').glob('*.png'):
  assert digest(p)==digest(original/'figures'/p.name),p.name
  figures.append({'file':p.name,'sha256':digest(p)})
 manuscript=f'Effects-Reverb-{exp.upper()}-2026-11-05.md'
 assert (base/'reverb/manuscripts'/manuscript).read_bytes()==(ROOT/'reverb/manuscripts'/manuscript).read_bytes()
 records.append({'experiment':exp,'archive_sha256':digest(archive),'source_files':len(manifest),'commands':execution,'exact_metric_files':metrics,'audio_arrays':checked,'exact_figures':figures,'manuscript_exact':True,'passed':True})
 print(exp,'independent archive verified',flush=True)
(ROOT/'reverb/results/package-audit-rv09-rv10.json').write_text(json.dumps({'all_passed':all(r['passed'] for r in records),'experiments':records},indent=2)+'\n')
