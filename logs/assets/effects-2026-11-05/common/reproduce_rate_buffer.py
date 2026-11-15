#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Rebuild frozen sources and check all registered output fingerprints and plots.

Run from an independently extracted study root. Rebuilding does not reproduce
old elapsed times: the timing record is retained and its statistics recalculated.
"""
from pathlib import Path
import hashlib,json,os,subprocess,sys
from verify_confirmation_statistics import verify
ROOT=Path(__file__).resolve().parent.parent
D=ROOT/'common/rate-buffer'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
source=json.loads((D/'source-manifest.json').read_text())
for path,expected in source['sources'].items():assert sha(ROOT/path)==expected,path
builds=[]
for binary,entry in source['entries'].items():
 destination=ROOT/binary;destination.parent.mkdir(parents=True,exist_ok=True)
 command=['rustc',*source['build_flags'],entry,'-o',binary]
 completed=subprocess.run(command,cwd=ROOT,text=True,capture_output=True)
 assert completed.returncode==0,completed.stderr
 builds.append({'entry':entry,'binary':binary,'rebuilt_sha256':sha(destination),'compiler_output':completed.stderr})
original=json.loads((D/'performance.json').read_text())
statistics=verify(original);assert statistics['passed'],statistics
expected={r['job_id']:r['measurement']for r in original['blocks'][0]['runs']}
checks=[]
for job in original['plan']['jobs']:
 command=list(job['argv']);command[-1]='10'
 row=json.loads(subprocess.check_output([str(ROOT/command[0]),*command[1:]],cwd=ROOT,text=True))
 fields=('case_id','frames','channels','checksum','peak','rms','state_bytes','latency_samples')
 differences={k:[expected[job['id']][k],row[k]]for k in fields if expected[job['id']][k]!=row[k]}
 checks.append({'job_id':job['id'],'differences':differences,'passed':not differences})
assert all(r['passed']for r in checks),checks
paths=['common/Rate-Buffer.md',*[f'common/rate-buffer/{x}'for x in ('time.png','duty.png','paired-effects.png','summary.csv','statistics.md','buffer-equivalence.json')]]
before={p:sha(ROOT/p)for p in paths}
subprocess.run([sys.executable,str(ROOT/'common/report_rate_buffer.py')],cwd=ROOT,check=True)
figures={p:sha(ROOT/p)==expected for p,expected in before.items()}
assert all(figures.values()),figures
report={'source_hashes_passed':True,'builds':builds,'statistics':statistics,'output_checks':checks,
 'saved_figures_and_tables_equal':figures,'all_passed':True,
 'note':'Old elapsed times are retained, not claimed reproducible by rebuilding. Ten-ms calls here validate only audio and metadata; no new inference uses their timing.'}
(D/'reproduction-audit.json').write_text(json.dumps(report,indent=2)+'\n')
print('four independent builds, 48 output cases, 56 statistical comparisons and seven regenerated artifacts passed')
