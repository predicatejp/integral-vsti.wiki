from pathlib import Path
import os,subprocess,json,time,hashlib
r=Path('<experiment>');wine=r/'profiling-tools/wine11/opt/wine-stable/bin/wine';server=wine.with_name('wineserver')
env=dict(os.environ,WINEPREFIX=str(r/'wine11-prefix'),WINESERVER=str(server),WINEDEBUG='-all',WINEDLLOVERRIDES='winemenubuilder.exe=d');meta={'started_unix_ns':time.time_ns(),'cases':{}}
try:
 for osname in ['linux','windows']:
  binary=r/'asm/phaser-exp-audio'/('windows.exe' if osname=='windows' else 'linux');out=r/f'results/effects-e64-phaser-exp-{osname}-audio.csv'
  command=[str(wine),str(binary)] if osname=='windows' else [str(binary)]
  out.write_text(subprocess.check_output(command,env=env,text=True));meta['cases'][osname]={'binary_sha256':hashlib.sha256(binary.read_bytes()).hexdigest(),'csv_sha256':hashlib.sha256(out.read_bytes()).hexdigest()}
finally:subprocess.run([str(server),'-k'],env=env,check=False)
meta['finished_unix_ns']=time.time_ns();(r/'results/effects-e64-audio-run.metadata.json').write_text(json.dumps(meta,indent=2)+'\n')
