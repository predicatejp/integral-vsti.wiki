#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""確定した測定・判断・成果物をmain向け既存draftとWikiへ反映する。"""
from pathlib import Path
import json,subprocess
R=Path(__file__).resolve().parent.parent
m=json.loads((R/'manifest.json').read_text())
assert (R/'round4/formal/complete.json').exists()
decision=json.loads((R/'reports/final-disposition.json').read_text())
heads=decision['heads']
assert decision['ready_to_publish'] and decision['measured_heads']==json.loads((R/'round4/heads.json').read_text())
assert (R/'publication-files.json').exists()
artifacts=json.loads((R/'final-validation/artifacts.json').read_text())
assert all(artifacts[fx]['commit']==head for fx,head in heads.items())
remote='https://github.com/predicatejp/integral-vsti.git'
auth=['git','-c','credential.helper=','-c','credential.helper=!gh auth git-credential']
def output(cmd,cwd=None):return subprocess.check_output(cmd,cwd=cwd,text=True).strip()
main=output(auth+['ls-remote',remote,'refs/heads/main']).split()[0];assert main==m['base'],('main advanced',main)
for fx,head in heads.items():
 info=m['effects'][fx];repo=R/'after'/fx
 assert output(['git','rev-parse','HEAD'],repo)==head
 assert not output(['git','status','--porcelain','--untracked-files=all'],repo)
 pr=json.loads(output(['gh','pr','view',str(info['number']),'--repo','predicatejp/sample-vsti','--json','state,baseRefName,headRefName,headRefOid,isDraft']))
 assert pr['state']=='OPEN' and pr['baseRefName']=='main' and pr['isDraft']
 assert pr['headRefName']=='trial/'+fx and pr['headRefOid'] in [info['headRefOid'],head],(fx,pr)
 if pr['headRefOid']!=head:
  subprocess.run(auth+['push',remote,'HEAD:refs/heads/trial/'+fx],cwd=repo,check=True)
 print('source',fx,head,flush=True)
w=R/'wiki'
# sparse checkoutの未展開の既存資産を変更せず、今回のページと資産だけを追加。
paths=['Home.md',*[p.name for p in w.glob('Effect-Prototypes-*.md')],*[p.name for p in w.glob('Effects-Optimization-*.md')],'assets/effects-optimization-2026-11-07']
staged=[p for p in subprocess.check_output(['git','diff','--cached','--name-only','-z'],cwd=w).decode().split('\0') if p]
assert all(p in paths or p.startswith('assets/effects-optimization-2026-11-07/') for p in staged), ('unrelated staged paths',staged)
subprocess.run(['git','add','--sparse','--',*paths],cwd=w,check=True)
# 実測資料とGit patchは原本byteを保つ。編集したWiki本文だけをwhitespace検査する。
subprocess.run(['git','diff','--cached','--check','--',*[p for p in paths if p.endswith('.md')]],cwd=w,check=True)
subprocess.run(['git','commit','-m','Record effect optimization comparisons and audition bundles'],cwd=w,check=True,stdout=subprocess.DEVNULL)
subprocess.run(auth+['push','origin','HEAD'],cwd=w,check=True)
wiki_commit=output(['git','rev-parse','HEAD'],w)
titles=json.loads((R/'reports/pr-bodies/titles.json').read_text());verified=[]
for fx,head in heads.items():
 title=titles[fx];number=m['effects'][fx]['number'];body=R/'reports/pr-final'/f'{fx}.md'
 assert body.exists() and '{{' not in body.read_text()
 subprocess.run(['gh','pr','edit',str(number),'--repo','predicatejp/sample-vsti','--base','main','--title',title['title'],'--body-file',str(body)],check=True,stdout=subprocess.DEVNULL)
 pr=json.loads(output(['gh','pr','view',str(number),'--repo','predicatejp/sample-vsti','--json','state,baseRefName,headRefOid,isDraft,url']))
 assert pr['state']=='OPEN' and pr['baseRefName']=='main' and pr['headRefOid']==head and pr['isDraft'],(fx,pr)
 verified.append({'effect':fx,**pr});print('PR verified',number,flush=True)
(R/'publication-pushed.json').write_text(json.dumps({'wiki_commit':wiki_commit,'source_base':main,'prs':verified},indent=2)+'\n')
print('published',wiki_commit,flush=True)
