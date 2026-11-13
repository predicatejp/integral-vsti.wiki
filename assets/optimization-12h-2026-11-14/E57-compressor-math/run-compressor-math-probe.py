from pathlib import Path
import os,time,subprocess,random,json,importlib.util
r=Path('<experiment>')
spec=importlib.util.spec_from_file_location('stats',r/'baseline/scripts/bench-standard.py');stats=importlib.util.module_from_spec(spec);spec.loader.exec_module(stats)
out=r/'results/effects-e57-compressor-math.json'
paths={'linux':r/'asm/compressor-math-probe/linux','windows':r/'asm/compressor-math-probe/windows.exe'}
cases=['identity','detect-log10','detect-log2','detect-ln','gain-exp2','gain-exp','gain-pow10','drive-pow10','drive-exp2','drive-exp']
wine=r/'profiling-tools/wine11/opt/wine-stable/bin/wine';server=wine.with_name('wineserver')
env=dict(os.environ,WINEPREFIX=str(r/'wine11-prefix'),WINESERVER=str(server),WINEDEBUG='-all',WINEDLLOVERRIDES='winemenubuilder.exe=d')
os.sched_setaffinity(0,{0});rng=random.Random(2026111357);blocks=[];start=time.time_ns()
try:
 for block in range(10):
  if block:time.sleep(5)
  order=[(case,target) for case in cases for target in paths];rng.shuffle(order);runs=[]
  for case,target in order:
   cmd=[str(paths[target]),case] if target=='linux' else [str(wine),str(paths[target]),case]
   stamp=time.time_ns();raw=subprocess.check_output(cmd,env=env,text=True).strip();ns,n,bits=map(int,raw.split())
   runs.append({'case':case,'target':target,'start_unix_ns':stamp,'finish_unix_ns':time.time_ns(),'duration_ns':ns,'iterations':n,'ns_per_operation':ns/n,'last_bits':bits})
  blocks.append({'block':block+1,'runs':runs});print(f'Block {block+1}/10',flush=True)
finally:
 subprocess.run([str(server),'-k'],env=env,check=False)
comparisons={};pairs=[('detect-log10','detect-log2'),('detect-log10','detect-ln'),('gain-exp2','gain-exp'),('gain-exp2','gain-pow10'),('drive-pow10','drive-exp2'),('drive-pow10','drive-exp')]
for target in paths:
 for before,after in pairs:
  values={case:[next(x['ns_per_operation'] for x in b['runs'] if x['target']==target and x['case']==case) for b in blocks] for case in [before,after]}
  comparisons[target+'/'+after]=dict(target=target,before_method=before,after_method=after,**stats.paired_statistics(values[before],values[after]))
for result,p in zip(comparisons.values(),stats.holm([v['p'] for v in comparisons.values()])):
 result['p_holm']=p;result['status']='not_detected' if p is None or p>=.05 else ('faster' if result['difference']['mean']<0 else 'slower')
metadata=json.loads((r/'asm/compressor-math-probe/metadata.json').read_text())
out.write_text(json.dumps({'purpose':'isolated math diagnostics; not DSP acceptance','cpu':0,'seed':2026111357,'burn_in_ms_per_process':100,'cooldown_seconds':5,'start_unix_ns':start,'finish_unix_ns':time.time_ns(),'metadata':metadata,'blocks':blocks,'comparisons':comparisons},indent=2)+'\n')
for name,v in comparisons.items():print(name,v['before']['mean'],v['after']['mean'],v['difference']['mean'],v['status'],v['p_holm'])
