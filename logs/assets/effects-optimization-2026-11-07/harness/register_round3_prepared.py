#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""全ビルド完了後、A/A対照を登録対象として検証したprepared記録を確定。"""
import json,subprocess
from prepare_round3 import ROOT,ROUND,EFFECTS,SCRIPTS,PLAN_SHA256,plan,original_inputs,tracked_hashes,digest,git,clean,write_json,verify
assert not (ROUND/'prepared.json').exists()
value=plan();inputs=original_inputs(value);heads=json.loads((ROUND/'heads.json').read_text());trees={};files={f'harness/{n}':digest(ROOT/'harness'/n) for n in SCRIPTS}
for fx,head in heads.items():
 repo=ROUND/'source'/fx;clean(repo);clean(ROOT/'after'/fx)
 assert git(repo,'rev-parse','HEAD')==head==git(ROOT/'after'/fx,'rev-parse','HEAD')
 trees[fx]=git(repo,'rev-parse','HEAD^{tree}');files.update(tracked_hashes(repo))
for folder in ['focused-after','standard-after','unit-after']:
 for p in sorted((ROUND/folder).iterdir()):
  assert p.is_file();files[str(p.relative_to(ROOT))]=digest(p)
for c in value['cases']:
 control=c['name'].split('/')[1] in value['unchanged_controls']
 assert c['after']['binary'] in files or (control and c['before']==c['after'] and c['after']['binary'] in inputs)
write_json(ROUND/'prepared.json',{'plan_sha256':PLAN_SHA256,'heads':heads,'trees':trees,'original_inputs_sha256':inputs,'file_sha256':files,'rustc':subprocess.check_output(['rustc','-Vv'],text=True),'snapshot_policy':'committed detached snapshots, A/A controls use registered original binaries; verify source HEAD/tree/clean state and all input hashes before and after audio and measurement','registration_recovery':'All compilation succeeded. The original preparation assertion only allowed newly compiled after binaries and rejected the first deliberately reused A/A binary. The guard now also validates explicitly named unchanged controls; no performance observations existed at this point.'})
verify();print('round3 prepared and A/A controls verified',len(value['cases']),flush=True)
