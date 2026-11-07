#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import json,hashlib,subprocess
R=Path(__file__).resolve().parent.parent
manifest=json.loads((R/'manifest.json').read_text());heads=json.loads((R/'round2/heads.json').read_text())
selected={'reverb','chorus','phaser','limiter'};withheld={'delay','eq','flanger'};records=[]
for fx in heads:
 repo=R/'after'/fx
 def git(*a):return subprocess.check_output(['git','-C',str(repo),*a],text=True).strip()
 assert git('rev-parse','HEAD')==heads[fx] and not git('status','--porcelain','--untracked-files=all')
 if fx in selected:
  candidate=R/'experiments/integration-final'/fx/'synth.rs'
  (repo/'src/synth.rs').write_bytes(candidate.read_bytes())
  subprocess.run(['cargo','fmt','--check'],cwd=repo,check=True)
  git('add','src/synth.rs');git('commit','-m','Keep effect bypass work outside the sample loop' if fx!='limiter' else 'Keep common synthesizer state before limiter history')
 elif fx in withheld:
  # この調査で作成した未公開commitだけを巻き戻す。固定snapshotに全候補を保持済み。
  git('reset','--hard',manifest['effects'][fx]['headRefOid'])
 records.append({'effect':fx,'head':git('rev-parse','HEAD'),'round2_head':heads[fx],'adopt_candidate':fx not in withheld,'change':('block bypass' if fx in selected-{'limiter'} else 'limiter state order' if fx=='limiter' else 'retained conservative compressor' if fx=='compressor' else 'original draft retained'),'tree':git('rev-parse','HEAD^{tree}')})
(R/'reports/round3-selection.json').write_text(json.dumps(records,indent=2)+'\n')
p=R/'round3/plan.json';plan=json.loads(p.read_text())
for c in plan['cases']:
 if c['name'].split('/')[1] in withheld:c['after']=c['before'].copy()
plan['unchanged_controls']=sorted(withheld)
plan['purpose']+=' Delay/EQ/Flangerは元draftを維持し、同一binaryを新旧ラベルで実行するA/A対照とする。'
p.write_text(json.dumps(plan,indent=2,ensure_ascii=False)+'\n')
sha=hashlib.sha256(p.read_bytes()).hexdigest();q=R/'harness/prepare_round3.py';s=q.read_text();import re
s=re.sub(r"PLAN_SHA256 = '[a-f0-9]+'",f"PLAN_SHA256 = '{sha}'",s);q.write_text(s)
print(json.dumps(records,indent=2),flush=True);print('plan',sha,flush=True)
