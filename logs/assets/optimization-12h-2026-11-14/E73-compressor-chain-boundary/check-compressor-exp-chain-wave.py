from pathlib import Path
import os,subprocess,json,time,hashlib
r=Path('<experiment>');p=r/'compressor-exp-chain-wave.rs';binary=r/'asm/compressor-exp-chain/wave.exe';old=json.loads((r/'results/effects-e73-compressor-chain.metadata.json').read_text());flags=old['targets']['windows']['flags'];env=dict(os.environ,LD_LIBRARY_PATH='<llvm-root>/usr/lib/x86_64-linux-gnu');subprocess.run(['rustc',*flags,str(p),'-o',str(binary)],env=env,check=True)
wine=r/'profiling-tools/wine11/opt/wine-stable/bin/wine';server=wine.with_name('wineserver');env.update(WINEPREFIX=str(r/'wine-effects-boundary-prefix'),WINESERVER=str(server),WINEDEBUG='-all',WINEDLLOVERRIDES='winemenubuilder.exe=d',WINEARCH='win64');csv=r/'results/effects-e73-compressor-chain-wave.csv';log=r/'results/effects-e73-compressor-chain-wave.log';started=time.time_ns()
try:
 with csv.open('w')as out,log.open('w')as err:subprocess.run([str(wine),str(binary)],stdout=out,stderr=err,env=env,check=True)
finally:subprocess.run([str(server),'-k'],env=env,check=False)
m={'probe_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'binary_sha256':hashlib.sha256(binary.read_bytes()).hexdigest(),'csv_sha256':hashlib.sha256(csv.read_bytes()).hexdigest(),'flags':flags,'started_unix_ns':started,'finished_unix_ns':time.time_ns(),'summary':log.read_text()};old['waveform']=m;(r/'results/effects-e73-compressor-chain.metadata.json').write_text(json.dumps(old,indent=2)+'\n');print(m['summary'])
