"""Verify the public compact f64 data reproduces every published WAV sample."""
from pathlib import Path
import json,hashlib,struct
import numpy as np
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'results'/'listening';j=json.loads((OUT/'listening.json').read_text())
with np.load(OUT/'input.npz')as data:x=data['input'].copy();active=data['active'].copy()
def wave_samples(path):
 raw=path.read_bytes();at=12
 while at<len(raw):
  name=raw[at:at+4];length=struct.unpack_from('<I',raw,at+4)[0]
  if name==b'data':return np.frombuffer(raw[at+8:at+8+length],dtype='<f4').reshape(-1,2)
  at+=8+length+(length%2)
 raise ValueError('WAV data missing')
rows=[]
for a in j['audio']:
 if a['name']=='dry':corrected=x;gr=0.
 else:
  m=next(r for r in j['methods']if r['name']==a['name'])
  with np.load(OUT/(a['name']+'.npz'))as data:y=data['raw_output'].copy();g=data['gain'].copy()
  corrected=y*10**(m['output_correction_db']/20);delay=m['latency_samples'];aligned=np.zeros_like(corrected);ga=np.ones_like(g)
  if delay:aligned[:-delay]=corrected[delay:];ga[:-delay]=g[delay:]
  else:aligned=corrected;ga=g
  corrected=aligned;gr=float(np.mean(-20*np.log10(ga[active])));assert abs(gr-m['mean_gr_db'])<1e-12
 expected=(corrected*j['common_output_trim']).astype('<f4');actual=wave_samples(OUT/a['file']);assert np.array_equal(expected.view('<u4'),actual.view('<u4'))
 sha=hashlib.sha256((OUT/a['file']).read_bytes()).hexdigest();assert sha==a['sha256'];rows.append({'name':a['name'],'samples_bits_equal':True,'samples':expected.size,'sha256':sha,'mean_gr_db':gr})
result={'cases':rows,'compact_npz_bytes':sum(p.stat().st_size for p in OUT.glob('*.npz'))};(OUT/'reconstruction-check.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({'cases':len(rows),'all_samples_bits_equal':True,'compact_npz_bytes':result['compact_npz_bytes']}))
