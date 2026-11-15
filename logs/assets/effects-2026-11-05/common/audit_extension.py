#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Check provenance, all trials, and independently recompute paired statistics."""
from pathlib import Path
import argparse,datetime,hashlib,json
from audit_confirmations import audit_structure, FINGERPRINT_FIELDS, OPTIONAL_FIELDS
from verify_confirmation_statistics import verify
from extension_registration import load_registration
ROOT=Path(__file__).resolve().parent.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
parser=argparse.ArgumentParser();parser.add_argument('--metadata-only',action='store_true');args=parser.parse_args()
registration=load_registration();records=[]
assert sha(ROOT/registration['environment'])==registration['environment_sha256']
for path,expected in registration['source_manifest_sha256'].items():assert sha(ROOT/path)==expected,path
for name,entry in registration['families'].items():
 errors=[];result=json.loads((ROOT/entry['result']).read_text());plan=json.loads((ROOT/entry['plan']).read_text())
 assert sha(ROOT/entry['plan'])==entry['plan_sha256']==result['plan_sha256']
 assert result['plan']==plan
 assert sha(ROOT/entry['source_registration'])==entry['source_registration_sha256']
 assert result['binary_sha256']==entry['binary_sha256']
 if not args.metadata_only:
  for path,expected in entry['binary_sha256'].items():assert sha(ROOT/path)==expected,path
 for key,path in [('runner_sha256','common/run_blocks.py'),('statistics_sha256','common/standard_statistics.py')]:
  assert sha(ROOT/path)==registration[key]==result[key]
 structure=audit_structure(result,errors,name);structure.pop('fingerprints')
 statistics=verify(result)
 recovery_audio=None
 if name=='DM18'and registration.get('recovery_registration_sha256'):
  recovery=json.loads((ROOT/'common/extension-recovery-registration.json').read_text())
  old_path=ROOT/recovery['interrupted_result'];assert sha(old_path)==recovery['interrupted_result_sha256']
  interrupted=json.loads(old_path.read_text())
  new_rows={r['job_id']:r['measurement']for r in result['blocks'][0]['runs']}
  checked=0
  for block in interrupted['blocks']:
   for run in block['runs']:
    previous=run['measurement'];current=new_rows[run['job_id']]
    for key in FINGERPRINT_FIELDS+OPTIONAL_FIELDS:
     if key in previous:assert previous[key]==current[key],(run['job_id'],key)
    checked+=1
  recovery_audio={'preserved_trials_checked':checked,'audio_control_fingerprints_equal':True,
                  'interrupted_times_used_for_new_statistics':False}
 records.append({'family':name,'result_sha256':sha(ROOT/entry['result']),'structure':structure,
  'structure_errors':errors,'statistics':statistics,'recovery_audio':recovery_audio,'passed':not errors and statistics['passed']})
report={'checked_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),
 'registration_sha256':sha(ROOT/'common/extension-registration.json'),
 'recovery_registration_sha256':registration.get('recovery_registration_sha256'),
 'all_passed':all(x['passed']for x in records),'families':records}
(ROOT/'common/extension-audit.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({'all_passed':report['all_passed'],'families':len(records)}))
assert report['all_passed']
