#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""GitHubへ保存したアーカイブ・ZIP・画像を認証付きGETでSHA照合する。"""
from pathlib import Path
import concurrent.futures,datetime,hashlib,json,subprocess,time,urllib.error,urllib.parse,urllib.request
R=Path(__file__).resolve().parent.parent
pushed=json.loads((R/'publication-pushed.json').read_text());manifest=json.loads((R/'publication-files.json').read_text())
w=R/'wiki'
branch=subprocess.check_output(['git','branch','--show-current'],cwd=w,text=True).strip()
remote=subprocess.check_output(['git','-c','credential.helper=','-c','credential.helper=!gh auth git-credential','ls-remote','origin','refs/heads/'+branch],cwd=w,text=True).split()[0]
assert remote==pushed['wiki_commit']
class NoRedirect(urllib.request.HTTPRedirectHandler):
 def redirect_request(self,*args,**kwargs):return None
# 認証値はメモリ中のHTTPヘッダだけで使用し、URL・ログ・記録へ出力しない。
token=subprocess.check_output(['gh','auth','token'],text=True).strip()
base='https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/'
def check(item):
 url=base+urllib.parse.quote(item['path'],safe='/')+'?revision='+remote
 for attempt in range(4):
  try:
   req=urllib.request.Request(url,headers={'Authorization':'Bearer '+token})
   opener=urllib.request.build_opener(NoRedirect)
   with opener.open(req,timeout=30) as response:
    assert response.status==200
    digest=hashlib.sha256();size=0;first=True
    while data:=response.read(1024*1024):
     if first and item['path'].endswith('.png'):assert data.startswith(b'\x89PNG\r\n\x1a\n')
     if first and item['path'].endswith('.zip'):assert data.startswith(b'PK\x03\x04')
     first=False;size+=len(data);digest.update(data)
   assert size==item['bytes'] and digest.hexdigest()==item['sha256'],item['path']
   return item|{'http_status':200,'sha256_verified':True}
  except urllib.error.HTTPError as e:
   if e.code not in [404,502,503,504] or attempt==3:raise
   time.sleep(2**attempt)
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:files=list(pool.map(check,manifest['files']))
record={'verified_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'content_wiki_commit':remote,'source_base':pushed['source_base'],'pull_requests':pushed['prs'],'authentication':'GitHub credential supplied in memory; no credential stored','files':files}
p=w/'assets/effects-optimization-2026-11-07/reports/publication-verification.json';p.write_text(json.dumps(record,indent=2)+'\n')
assert not subprocess.check_output(['git','diff','--cached','--name-only'],cwd=w).strip(), 'unexpected staged changes before delivery receipt'
subprocess.run(['git','add','--sparse','--',str(p.relative_to(w))],cwd=w,check=True)
subprocess.run(['git','commit','-m','Record checks of published effect artifacts'],cwd=w,check=True,stdout=subprocess.DEVNULL)
subprocess.run(['git','-c','credential.helper=','-c','credential.helper=!gh auth git-credential','push','origin','HEAD'],cwd=w,check=True)
proof=subprocess.check_output(['git','rev-parse','HEAD'],cwd=w,text=True).strip()
(R/'publication-verified.json').write_text(json.dumps(record|{'verification_wiki_commit':proof},indent=2)+'\n')
print('remote SHA verified',len(files),'files; Wiki',proof,flush=True)
