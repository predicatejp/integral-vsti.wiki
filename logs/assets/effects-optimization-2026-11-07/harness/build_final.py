#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""最終commitをローカル検証し、Windows試聴ZIPと実GUI画像をまとめる。"""
from pathlib import Path
import argparse,hashlib,json,os,shutil,struct,subprocess,time,zipfile
R=Path(__file__).resolve().parent.parent
MANIFEST=json.loads((R/'manifest.json').read_text())
parser=argparse.ArgumentParser();parser.add_argument('--round',default='round2');parser.add_argument('--heads',type=Path);parser.add_argument('--effects',nargs='+',default=list(MANIFEST['effects']));args=parser.parse_args()
HEADS=json.loads((args.heads or R/args.round/'heads.json').read_text())
OUT=R/'final-validation';OUT.mkdir(exist_ok=True)
DELIVER=R/'deliverables';(DELIVER/'windows').mkdir(parents=True,exist_ok=True);(DELIVER/'gui').mkdir(exist_ok=True)
TARGET=R/'build/bundle';TARGET.mkdir(parents=True,exist_ok=True)
BASE_ENV=os.environ|{'LIBGL_ALWAYS_SOFTWARE':'1','CARGO_BUILD_JOBS':'4'}
assert 'VST3_SDK_DIR' in BASE_ENV, 'Set VST3_SDK_DIR to the official SDK checkout.'
WINDOWS_ENV=BASE_ENV
RESULT=OUT/'results.json'
rows=json.loads(RESULT.read_text()) if RESULT.exists() else []
def source_identity(fx):
 repo=R/'after'/fx
 def git(*args):return subprocess.check_output(['git',*args],cwd=repo,text=True).strip()
 head=git('rev-parse','HEAD')
 assert head==HEADS[fx],(fx,'measured HEAD mismatch',head,HEADS[fx])
 assert not git('status','--porcelain','--untracked-files=all'),(fx,'dirty source')
 return {'commit':head,'tree':git('rev-parse','HEAD^{tree}')}
def run(fx,stage,cmd,env):
 identity=source_identity(fx)
 begin=time.time();serial=len(rows);log=OUT/f'{fx}-{stage}-{serial:04d}.log'
 while log.exists():
  serial+=1;log=OUT/f'{fx}-{stage}-{serial:04d}.log'
 with log.open('x') as f: process=subprocess.run(cmd,cwd=R/'after'/fx,env=env,stdout=f,stderr=subprocess.STDOUT)
 row={'effect':fx,'stage':stage,'command':cmd,'exit_code':process.returncode,'seconds':time.time()-begin,'log':log.name,'log_sha256':hashlib.sha256(log.read_bytes()).hexdigest(),**identity}
 rows.append(row);RESULT.write_text(json.dumps(rows,indent=2)+'\n')
 print(fx,stage,process.returncode,round(row['seconds'],1),flush=True)
 if process.returncode:raise RuntimeError(f'{fx}/{stage} failed: {log}')
 assert source_identity(fx)==identity,(fx,stage,'source changed during validation')
def validate_zip(path,head):
 with zipfile.ZipFile(path) as z:
  names=z.namelist();binary='SampleVsti.vst3/Contents/x86_64-win/SampleVsti.vst3'
  assert binary in names and not any(p.endswith('.so') or '/x86_64-linux/' in p for p in names)
  info=json.loads(z.read('SampleVsti.vst3/Contents/Resources/build-info.json'))
  assert info['commit']==head and info['version']=='dev-'+head and not info['dirty'] and info['target']=='x86_64-pc-windows-msvc',info
  pe=z.read(binary);offset=struct.unpack_from('<I',pe,0x3c)[0]
  assert pe[:2]==b'MZ' and pe[offset:offset+4]==b'PE\0\0' and struct.unpack_from('<H',pe,offset+4)[0]==0x8664
  for name in ['LICENSE','COPYRIGHT','THIRD_PARTY_NOTICES.txt']:assert f'SampleVsti.vst3/Contents/Resources/Licenses/{name}' in names
 return {'file':path.name,'sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'bytes':path.stat().st_size,'commit':head,'version':info['version'],'archive_files':len(names),'binary_machine':'AMD64 (0x8664)'}
artifacts_path=OUT/'artifacts.json';artifacts=json.loads(artifacts_path.read_text()) if artifacts_path.exists() else {}
for fx in args.effects:
 repo=R/'after'/fx;identity=source_identity(fx);head=identity['commit']
 target=repo/'target'
 # /target/ はsymlinkを除外しないため、この作業コピーのbuild cacheリンクだけを除外する。
 exclude=Path(subprocess.check_output(['git','rev-parse','--git-path','info/exclude'],cwd=repo,text=True).strip())
 if not exclude.is_absolute():exclude=repo/exclude
 exclude.parent.mkdir(parents=True,exist_ok=True)
 exclusions=exclude.read_text() if exclude.exists() else ''
 if '/target' not in exclusions.splitlines():exclude.write_text(exclusions+'\n/target\n')
 if not target.exists(): target.symlink_to(TARGET,target_is_directory=True)
 assert target.resolve()==TARGET.resolve()
 env=BASE_ENV|{'PR_NUMBER':str(MANIFEST['effects'][fx]['number'])}
 checks=env|{'CARGO_TARGET_DIR':str(R/'build/linux')}
 for stage,cmd in [('fmt',['cargo','fmt','--check']),('test',['cargo','test','--locked','--all-targets']),('clippy',['cargo','clippy','--locked','--all-targets','--','-D','warnings'])]:run(fx,stage,cmd,checks)
 run(fx,'abi-gui',['xvfb-run','-a','-s','-screen 0 1800x1000x24','python3','scripts/check-abi.py','--gui'],env)
 linux_info=json.loads((target/'vst3/SampleVsti.vst3/Contents/Resources/build-info.json').read_text())
 assert linux_info['commit']==head and linux_info['version']=='dev-'+head and not linux_info['dirty'] and linux_info['target']=='x86_64-unknown-linux-gnu',(fx,linux_info)
 run(fx,'validator',[os.environ.get('VST3_VALIDATOR','validator'),str(target/'vst3/SampleVsti.vst3')],env)
 gui=[]
 for name in ['gui-panel','gui-choices','gui-overlay','gui-voices']:
  path=target/f'{name}.png';assert path.is_file()
  destination=DELIVER/'gui'/f'{fx}-{name}.png';shutil.copy2(path,destination)
  sha=hashlib.sha256(path.read_bytes()).hexdigest()
  assert hashlib.sha256(destination.read_bytes()).hexdigest()==sha
  gui.append({'file':destination.name,'sha256':sha,'bytes':destination.stat().st_size,**identity})
 run(fx,'windows-build',['python3','scripts/build-vst3.py','--target','x86_64-pc-windows-msvc'],WINDOWS_ENV|{'PR_NUMBER':env['PR_NUMBER']})
 path=target/'dist'/f'SampleVsti-windows-x86_64-pr{env["PR_NUMBER"]}-{head}.zip'
 artifact=validate_zip(path,head);destination=DELIVER/'windows'/path.name;shutil.copy2(path,destination)
 assert hashlib.sha256(destination.read_bytes()).hexdigest()==artifact['sha256']
 assert source_identity(fx)==identity,(fx,'source changed before artifact publication')
 artifact.update({'tree':identity['tree'],'gui':gui})
 artifacts[fx]=artifact;artifacts_path.write_text(json.dumps(artifacts,indent=2)+'\n')
 print(fx,'ARTIFACT VERIFIED',artifact['file'],flush=True)
