#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import hashlib,json,os,subprocess,tempfile,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]

def main():
 plan=json.loads((HERE/'plan.json').read_text());rows=[]
 with tempfile.TemporaryDirectory(dir=HERE,prefix='wave-') as temp:
  raw=Path(temp)/'audio.f64'
  for i,c in enumerate(plan['cases']):
   waves=[];hashes={}
   for side in ['before','after']:
    s=c[side]
    subprocess.run([str(ROOT/s['binary']),*[str(x).replace('{burn}','10') for x in s['args']]],cwd=ROOT,env=os.environ|{'RAW_OUTPUT':str(raw)},check=True,stdout=subprocess.DEVNULL)
    waves.append(raw.read_bytes());hashes[side]=hashlib.sha256(waves[-1]).hexdigest();raw.unlink()
   rate=int(c['name'].split('/')[2]);assert len(waves[0])==rate*6*16
   assert waves[0]==waves[1],c['name']
   rows.append({'case':c['name'],'wave_sha256':hashes,'frames':rate*6,'bit_identical':True,'max_absolute_error':0.0,'error_rms':0.0})
   if (i+1)%10==0:print('audio',i+1,flush=True)
 (HERE/'audio-audit.json').write_text(json.dumps(rows,indent=2)+'\n')
 print('PASS all bit identical',len(rows),flush=True)
if __name__=='__main__':main()
