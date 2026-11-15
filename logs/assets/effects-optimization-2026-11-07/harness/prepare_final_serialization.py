#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import json,hashlib,re,subprocess
R=Path(__file__).resolve().parent.parent;manifest=json.loads((R/'manifest.json').read_text());h=json.loads((R/'round3/heads.json').read_text());records=[]
for fx in ['reverb','chorus','phaser','compressor','limiter']:
 repo=R/'after'/fx
 def git(*a):return subprocess.check_output(['git','-C',str(repo),*a])
 assert git('rev-parse','HEAD').decode().strip()==h[fx]
 assert not git('status','--porcelain','--untracked-files=all').strip()
 old=git('show',manifest['effects'][fx]['headRefOid']+':src/parameters.rs');path=repo/'src/parameters.rs'
 changed=path.read_bytes()!=old
 if changed:
  path.write_bytes(old);subprocess.run(['cargo','fmt','--check'],cwd=repo,check=True);git('add','src/parameters.rs');git('commit','-m','Preserve the original parameter save and restore conversions')
 records.append({'effect':fx,'head':git('rev-parse','HEAD').decode().strip(),'parameter_conversion_restored':changed})
(R/'reports/final-serialization-selection.json').write_text(json.dumps(records,indent=2)+'\n')
d=R/'round4';d.mkdir()
p=json.loads((R/'round3/plan.json').read_text());p['seed']=2026110726;p['purpose']='保存ABIの既存回帰条件を維持するためパラメータ換算を元draftへ戻した構成の最終確認。425条件・16対応ブロック・100ms burn-in・5秒間隔・順序を事前固定。Delay/EQ/Flangerは同一binaryのA/A対照。'
for c in p['cases']:c['after']['binary']=c['after']['binary'].replace('round3/','round4/')
(d/'plan.json').write_text(json.dumps(p,indent=2,ensure_ascii=False)+'\n');sha=hashlib.sha256((d/'plan.json').read_bytes()).hexdigest()
s=(R/'harness/prepare_round3.py').read_text().replace('round3','round4').replace('2026110725','2026110726');s=re.sub(r"PLAN_SHA256 = '[a-f0-9]+'",f"PLAN_SHA256 = '{sha}'",s)
(R/'harness/prepare_round4.py').write_text(s)
s=(R/'harness/audio_audit_round3.py').read_text().replace('round3','round4');(R/'harness/audio_audit_round4.py').write_text(s)
print(json.dumps(records,indent=2),flush=True);print('final plan',sha,flush=True)
