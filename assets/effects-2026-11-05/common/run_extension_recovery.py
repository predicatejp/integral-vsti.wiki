#!/usr/bin/env python3
"""Continue the interrupted study without rerunning a completed family."""
from pathlib import Path
import datetime,hashlib,json,subprocess,sys
from extension_registration import load_registration
ROOT=Path(__file__).resolve().parent.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
registration=load_registration();recovery=json.loads((ROOT/'common/extension-recovery-registration.json').read_text())
for key,path in [('runner_sha256','common/run_blocks.py'),('statistics_sha256','common/standard_statistics.py')]:assert sha(ROOT/path)==registration[key]
for name in recovery['execution_order']:
 entry=registration['families'][name];assert sha(ROOT/entry['plan'])==entry['plan_sha256']
 assert sha(ROOT/entry['source_registration'])==entry['source_registration_sha256']
 for path,value in entry['binary_sha256'].items():assert sha(ROOT/path)==value,path
 assert not(ROOT/entry['result']).exists(),entry['result']
for name in recovery['execution_order']:
 entry=registration['families'][name]
 print(datetime.datetime.now(datetime.timezone.utc).isoformat(),name,'begin',flush=True)
 subprocess.run([sys.executable,str(ROOT/'common/run_blocks.py'),str(ROOT/entry['plan']),str(ROOT/entry['result'])],check=True,cwd=ROOT)
 print(datetime.datetime.now(datetime.timezone.utc).isoformat(),name,'complete',flush=True)
