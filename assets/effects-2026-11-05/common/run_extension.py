#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Serial execution of the frozen additional study, using the unchanged runner."""
from pathlib import Path
import datetime,hashlib,json,subprocess,sys
ROOT=Path(__file__).resolve().parent.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
registration=json.loads((ROOT/'common/extension-registration.json').read_text())
for key,path in [('runner_sha256','common/run_blocks.py'),('statistics_sha256','common/standard_statistics.py')]:
 assert sha(ROOT/path)==registration[key],path
assert sha(ROOT/registration['environment'])==registration['environment_sha256']
for path,expected in registration['source_manifest_sha256'].items():
 assert sha(ROOT/path)==expected,path
 manifest=json.loads((ROOT/path).read_text())
 sources=manifest.get('sources',manifest.get('source_sha256',manifest.get('files',{})))
 for source,value in sources.items():assert sha(ROOT/source)==(value['sha256']if isinstance(value,dict)else value),source
for name in registration['family_order']:
 entry=registration['families'][name]
 assert sha(ROOT/entry['plan'])==entry['plan_sha256'],name
 assert sha(ROOT/entry['source_registration'])==entry['source_registration_sha256'],name
 for path,expected in entry['binary_sha256'].items():assert sha(ROOT/path)==expected,path
 assert not (ROOT/entry['result']).exists(),entry['result']
for name in registration['family_order']:
 entry=registration['families'][name]
 print(datetime.datetime.now(datetime.timezone.utc).isoformat(),name,'begin',flush=True)
 subprocess.run([sys.executable,str(ROOT/'common/run_blocks.py'),str(ROOT/entry['plan']),str(ROOT/entry['result'])],check=True,cwd=ROOT)
 print(datetime.datetime.now(datetime.timezone.utc).isoformat(),name,'complete',flush=True)
