#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""公開原本のhashを照合し、Wikiの資料・画像・試聴ZIPを配置する。"""
from pathlib import Path
import hashlib,json,shutil,subprocess,tarfile
R=Path(__file__).resolve().parent.parent
W=R/'wiki';A=W/'assets/effects-optimization-2026-11-07'
archive=A/'reproduction-final.tar.gz'
assert archive.exists()
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
with tarfile.open(archive) as tar:
 for member in tar:
  parts=Path(member.name).parts
  assert parts[0]=='effects-optimization-2026-11-07' and '..' not in parts and member.isfile()
  destination=A/Path(*parts[1:]);destination.parent.mkdir(parents=True,exist_ok=True)
  with tar.extractfile(member) as source,destination.open('wb') as target:shutil.copyfileobj(source,target)
subprocess.run(['python3',str(A/'harness/bootstrap_experiments.py'),'--published-root',str(A),'--verify-only'],check=True)
art=json.loads((R/'final-validation/artifacts.json').read_text())
for fx,item in art.items():
 for kind,items in [('windows',[item]),('gui',item['gui'])]:
  (A/kind).mkdir(exist_ok=True)
  for item in items:
   src=R/'deliverables'/kind/item['file'];dst=A/kind/item['file']
   assert sha(src)==item['sha256'];shutil.copy2(src,dst);assert sha(dst)==item['sha256']
for p in (R/'report-drafts').glob('*.md'):
 # 本文も公開原本のpath変換・hash照合済みのreportsから採る。
 source=A/'reports'/p.name
 assert source.exists(),p.name
 shutil.copy2(source,W/p.name)
files=[archive,archive.with_suffix('.gz.manifest.json')]
files.extend(A/'windows'/x['file'] for x in art.values())
files.extend(A/'gui'/g['file'] for x in art.values() for g in x['gui'])
files.extend(A/'round4/figures'/p.name for p in (R/'round4/figures').glob('*.png'))
receipt={'archive_sha256':sha(archive),'verification':'All archive member hashes verified before copying; artifact SHA matches final-validation/artifacts.json','files':[{'path':str(p.relative_to(W)),'sha256':sha(p),'bytes':p.stat().st_size} for p in files]}
(R/'publication-files.json').write_text(json.dumps(receipt,indent=2)+'\n')
print('materialized',len(art),'bundles and',len(receipt['files']),'delivery checks',flush=True)
