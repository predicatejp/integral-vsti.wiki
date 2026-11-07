#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""完了した検証・配布物を照合し、Wiki原稿とPR本文を公開用へ揃える。"""
from pathlib import Path
import argparse,hashlib,json,shutil,subprocess
R=Path(__file__).resolve().parent.parent
parser=argparse.ArgumentParser();parser.add_argument('--round',default='round2');parser.add_argument('--heads',type=Path);args=parser.parse_args()
F=R/args.round
assert (F/'formal/complete.json').exists()
assert (F/'formal/source-verification.json').exists()
heads=json.loads((args.heads or F/'heads.json').read_text());manifest=json.loads((R/'manifest.json').read_text())
artifacts=json.loads((R/'final-validation/artifacts.json').read_text());results=json.loads((R/'final-validation/results.json').read_text())
assert set(artifacts)==set(heads)
URL='https://raw.githubusercontent.com/wiki/predicatejp/sample-vsti/assets/effects-optimization-2026-11-07/'
WIKI='https://github.com/predicatejp/sample-vsti/wiki/'
EFFECTS=['delay','reverb','chorus','flanger','phaser','eq','compressor','limiter']
OUT=R/'reports';(OUT/'pr-final').mkdir(exist_ok=True)
STAGES=['fmt','test','clippy','abi-gui','validator','windows-build']
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def title(fx):return 'EQ' if fx=='eq' else fx.title()
def section(path,name,content):
 s=path.read_text();a=f'<!-- GENERATED:{name}:BEGIN -->';b=f'<!-- GENERATED:{name}:END -->'
 if a in s:s=s[:s.index(a)]+a+'\n'+content+'\n'+s[s.index(b):]
 else:s+='\n'+a+'\n'+content+'\n'+b+'\n'
 path.write_text(s)
summary=[]
for fx in EFFECTS:
 assert '<!-- GENERATED:final-results:BEGIN -->' in (R/f'report-drafts/Effects-Optimization-{title(fx)}-2026-11-07.md').read_text(), (fx, 'formal statistics missing')
 art=artifacts[fx];head=heads[fx];repo=R/'after'/fx
 assert art['commit']==head
 assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=repo,text=True).strip()==head
 assert not subprocess.check_output(['git','status','--porcelain','--untracked-files=all'],cwd=repo,text=True).strip()
 for stage in STAGES:
  rows=[x for x in results if x['effect']==fx and x['stage']==stage]
  assert rows and rows[-1]['exit_code']==0 and rows[-1]['commit']==head,(fx,stage)
  assert sha(R/'final-validation'/rows[-1]['log'])==rows[-1]['log_sha256']
 zip_path=R/'deliverables/windows'/art['file'];assert sha(zip_path)==art['sha256']
 assert len(art['gui'])==4
 for gui in art['gui']:
  assert gui['commit']==head and sha(R/'deliverables/gui'/gui['file'])==gui['sha256']
 zip_url=URL+'windows/'+art['file']
 validation='ローカルでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）バンドル生成が成功しました。ZIPのPE形式・ライセンス通知・コミット情報を照合しました。'
 template=(OUT/'pr-bodies'/f'{fx}.md').read_text()
 assert template.count('{{VALIDATION}}')==template.count('{{ZIP_URL}}')==1
 (OUT/'pr-final'/f'{fx}.md').write_text(template.replace('{{VALIDATION}}',validation).replace('{{ZIP_URL}}',zip_url))
 summary.append(f"| [{title(fx)}](Effects-Optimization-{title(fx)}-2026-11-07) | [#{manifest['effects'][fx]['number']}](https://github.com/predicatejp/sample-vsti/pull/{manifest['effects'][fx]['number']}) | [ZIP]({zip_url}) | `{head[:12]}` |")
 panel=next(x['file'] for x in art['gui'] if x['file'].endswith('-gui-panel.png'))
 section(R/f'report-drafts/Effects-Optimization-{title(fx)}-2026-11-07.md','artifacts',f'''## 試聴用バイナリと操作盤

[Windows x86_64 ZIP]({zip_url})、バージョンは`dev-{head}`。

![{title(fx)} GUI]({URL}gui/{panel})

{validation}

[検証ログと各stageのcommit]({URL}reports/final-validation/results.json) · [ZIP・GUIのSHA-256]({URL}reports/final-validation/artifacts.json)''')
section(R/'report-drafts/Effects-Optimization-2026-11-07.md','artifacts','''## 更新したdraft PRと試聴ZIP

各ZIPは同名のVST3バンドルなので、試作ごとに差し替えて使用する。全Voice合成後・Master前に選んだエフェクトを配置し、右側パネルに全設定を表示する。

| 試作 | draft PR（base: main） | Windows x86_64 | commit |
| --- | --- | --- | --- |
'''+ '\n'.join(summary)+f'''

8種類すべてでRust fmt・all-targets test・Clippy、Linux上のVST3 ABI/GUIホスト試験、Steinberg Validator、Windows x86_64（MSVC）の生成が成功した。ZIP内部の`Contents/x86_64-win/SampleVsti.vst3`はPE AMD64で、版・build-info.json・PR先頭commitを揃えた。

[検証結果]({URL}reports/final-validation/results.json) · [成果物のSHA-256]({URL}reports/final-validation/artifacts.json) · [全実験のソース・生値・図・再現手順]({URL}reproduction.tar.gz)''')
# 検証logと配布物manifestは、実験アーカイブのreports対象へ保存する。
shutil.copytree(R/'final-validation',OUT/'final-validation',dirs_exist_ok=True)
for p in (R/'report-drafts').glob('*.md'):
 s=p.read_text()
 if '## 最終候補の正式比較\n' in s and '<!-- ROUND2_FINAL_' in s:
  start=s.index('## 最終候補の正式比較\n');end=s.index('## 探索1',start);s=s[:start]+s[end:]
 p.write_text(s)
 shutil.copy2(p,OUT/p.name)
print('publication text and artifact identities verified',len(heads))
