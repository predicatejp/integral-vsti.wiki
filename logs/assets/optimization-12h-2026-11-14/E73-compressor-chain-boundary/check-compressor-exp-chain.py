from pathlib import Path
import os,subprocess,json,time,hashlib
r=Path('<experiment>');p=r/'compressor-exp-chain-boundary.rs';out=r/'asm/compressor-exp-chain';out.mkdir(exist_ok=True)
common=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
windows=['--target=x86_64-pc-windows-msvc','-C','target-feature=+crt-static','-C','linker=<llvm-root>/usr/lib/llvm-19/bin/lld-link','-C','linker-flavor=lld-link','-C','link-arg=-nodefaultlib:ucrt','-C','link-arg=-defaultlib:libucrt','-C','link-arg=/ignore:4099']
for suffix in ['crt/lib/x86_64','sdk/lib/um/x86_64','sdk/lib/ucrt/x86_64']:windows+=['-Lnative=<windows-sdk-root>/'+suffix]
env=dict(os.environ,LD_LIBRARY_PATH='<llvm-root>/usr/lib/x86_64-linux-gnu')
meta={'probe_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'rustc':subprocess.check_output(['rustc','-vV'],text=True),'implementations':{},'targets':{}}
for name,tree in [('before','snapshots/c23-delay-feedback'),('after','effects-c23-compressor-windows-exp')]:
 t=r/tree;h=hashlib.sha256()
 for f in sorted((t/'src').rglob('*')):
  if f.is_file():h.update(f.relative_to(t).as_posix().encode()+b'\0');h.update(f.read_bytes())
 meta['implementations'][name]={'commit':subprocess.check_output(['git','-c','gc.auto=0','-c','maintenance.auto=false','-C',str(t),'rev-parse','HEAD'],text=True).strip(),'source_sha256':h.hexdigest()}
wine=r/'profiling-tools/wine11/opt/wine-stable/bin/wine';server=wine.with_name('wineserver');wenv=dict(env,WINEPREFIX=str(r/'wine-effects-boundary-prefix'),WINESERVER=str(server),WINEDEBUG='-all',WINEDLLOVERRIDES='winemenubuilder.exe=d',WINEARCH='win64')
for osname,flags in [('linux',common),('windows',common+windows)]:
 b=out/('windows.exe'if osname=='windows'else'linux');subprocess.run(['rustc',*flags,str(p),'-o',str(b)],env=env,check=True)
 csv=r/f'results/effects-e73-compressor-chain-{osname}.csv';log=r/f'results/effects-e73-compressor-chain-{osname}.log';started=time.time_ns()
 try:
  with csv.open('w')as f,log.open('w')as e:subprocess.run([str(wine),str(b)]if osname=='windows'else[str(b)],stdout=f,stderr=e,env=wenv if osname=='windows'else env,check=True)
 finally:
  if osname=='windows':subprocess.run([str(server),'-k'],env=wenv,check=False)
 meta['targets'][osname]={'flags':flags,'binary_sha256':hashlib.sha256(b.read_bytes()).hexdigest(),'csv_sha256':hashlib.sha256(csv.read_bytes()).hexdigest(),'started_unix_ns':started,'finished_unix_ns':time.time_ns(),'summary':log.read_text()}
 print(osname,log.read_text(),flush=True)
(r/'results/effects-e73-compressor-chain.metadata.json').write_text(json.dumps(meta,indent=2)+'\n')
