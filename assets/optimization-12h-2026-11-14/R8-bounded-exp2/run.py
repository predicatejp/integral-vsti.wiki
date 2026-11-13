from pathlib import Path
import importlib.util,os,subprocess,json,random,time,hashlib,sys
R=Path(__file__).resolve().parent.parent
spec=importlib.util.spec_from_file_location('standard',R/'baseline/scripts/bench-standard.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
P=R/'bounded-exp2-probe';wine=R/'profiling-tools/wine11/opt/wine-stable/bin/wine';server=wine.with_name('wineserver');env=dict(os.environ,WINEPREFIX=str(R/'wine11-prefix'),WINESERVER=str(server),WINEDEBUG='-all',WINEDLLOVERRIDES='winemenubuilder.exe=d')
commands={'linux':[str(P/'probe-linux')],'windows':[str(wine),str(P/'probe-windows.exe')]}
names=[(platform,method) for platform in commands for method in ['horner','estrin']]
seed=2026111436;rng=random.Random(seed);blocks=[];start=time.time_ns();accuracy={}
try:
 for platform,command in commands.items():accuracy[platform]=subprocess.check_output([*command,'accuracy'],env=env,text=True)
 for number in range(10):
  if number:time.sleep(5)
  order=[(platform,method,side) for platform,method in names for side in ['before','after']];rng.shuffle(order);runs=[]
  for platform,method,side in order:
   t=time.time_ns();out=subprocess.check_output([*commands[platform], 'reference' if side=='before' else method,'1024'],env=env,text=True).split();runs.append(dict(platform=platform,method=method,side=side,ns=float(out[0]),checksum=out[1],start_ns=t,finish_ns=time.time_ns()))
  blocks.append(dict(number=number+1,runs=runs));print('Block',number+1,flush=True)
 result={}
 for platform,method in names:
  samples={side:[next(run['ns'] for run in block['runs'] if (run['platform'],run['method'],run['side'])==(platform,method,side)) for block in blocks] for side in ['before','after']};result[platform+'-'+method]=m.paired_statistics(**samples)
 for row,p in zip(result.values(),m.holm([r['p'] for r in result.values()])):row.update(p_holm=p,status='not_detected' if p>=.05 else 'faster' if row['difference']['mean']<0 else 'slower')
 metadata=json.loads((P/'metadata.json').read_text());metadata['python_driver_sha256']=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
 data=dict(conditions=dict(cpu='Intel Core i9-14900K',affinity=list(os.sched_getaffinity(0)),blocks=10,cooldown_seconds=5,burn_in_ms=10,seed=seed,samples_per_run=1024*4096,input_range=[-4,4],input_count=4096,correction='Holm across all four paired tests',windows_runtime='Windows MSVC via Wine 11'),metadata=metadata,accuracy=accuracy,blocks=blocks,cases=result)
 (R/'results/bounded-exp2-probe.json').write_text(json.dumps(data,indent=2)+'\n')
 for name,row in result.items():print(name,row['before']['mean'],row['after']['mean'],row['status'])
finally:
 (R/'results/bounded-exp2-probe.wallclock.json').write_text(json.dumps(dict(start_unix_ns=start,finish_unix_ns=time.time_ns()))+'\n')
 subprocess.run([str(server),'-k'],env=env,check=False)
