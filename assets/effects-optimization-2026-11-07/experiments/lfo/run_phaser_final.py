import argparse,json,random,subprocess,time,statistics,hashlib,platform
from pathlib import Path
p=Path(__file__).resolve().parent
parser=argparse.ArgumentParser();parser.add_argument('mode',choices=['error','bench']);parser.add_argument('--effect',choices=['chorus','flanger','phaser']);args=parser.parse_args()
import fcntl
cpu_guard=(p/'cpu.lock').open('a')
fcntl.flock(cpu_guard,fcntl.LOCK_EX)
variants=json.loads((p/'variants-phaser-final.json').read_text())
if args.effect:variants={args.effect:variants[args.effect]}
out=p/f'phaser-final-{args.mode}{"-"+args.effect if args.effect else ""}.json'
seed=20261107089
plan={'purpose':'candidate screening, formal Synth comparison is separate','seed':seed,'mode':args.mode,'variants':variants,'rates':[44100,48000,96000,192000] if args.mode=='error' else [48000], 'cases':list(range(11))+[12,13] if args.mode=='error' else [0,1,2,12,13],'seconds':4,'blocks':1 if args.mode=='error' else 10,'cooldown_seconds':0 if args.mode=='error' else 3,'burn_in_seconds':0 if args.mode=='error' else .05,'compiler':subprocess.check_output(['rustc','--version'],text=True).strip(),'platform':platform.platform(),'start_utc':time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime()),'source_sha256':{f.name:hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted((p/'variants').glob('*.rs'))},'runs':[]}
basejobs=[(fx,v,case,fs) for fx,items in variants.items() for v in items if args.mode=='bench' or v!='base' for case in plan['cases'] if fx=='phaser' or case<12 for fs in plan['rates']]
rng=random.Random(seed)
for block in range(plan['blocks']):
 jobs=basejobs.copy();rng.shuffle(jobs)
 for fx,v,case,fs in jobs:
  started=time.time_ns()
  result=subprocess.run([str(p/'harness-phaser-final'),args.mode,fx,v,str(case),str(fs),'4'],check=True,capture_output=True,text=True)
  data=json.loads(result.stdout);plan['runs'].append({'block':block,'effect':fx,'variant':v,'case':case,'rate':fs,'started_unix_ns':started,**data})
 out.write_text(json.dumps(plan,indent=2)+'\n')
 print(args.mode, args.effect, 'block', block+1, 'runs',len(plan['runs']),flush=True)
 if block+1<plan['blocks']:time.sleep(plan['cooldown_seconds'])
plan['end_utc']=time.strftime('%Y-%m-%dT%H:%M:%SZ',time.gmtime());out.write_text(json.dumps(plan,indent=2)+'\n')
if args.mode=='error':
 for fx,items in variants.items():
  for v in items:
   rows=[r for r in plan['runs'] if r['effect']==fx and r['variant']==v]
   if rows:print(fx,v,'maxabs',max(r['max_absolute_error'] for r in rows),'worstRMSdB',max(r['relative_error_db'] for r in rows),'finite',all(r['finite'] for r in rows),flush=True)
else:
 for fx,items in variants.items():
  for case in plan['cases']:
   if fx!='phaser' and case>=12:continue
   base=[r['ns_per_frame'] for r in plan['runs'] if r['effect']==fx and r['variant']=='base' and r['case']==case]
   for v in items:
    times=[r['ns_per_frame'] for r in plan['runs'] if r['effect']==fx and r['variant']==v and r['case']==case]
    print(fx,case,v,'mean',statistics.mean(times),'relative%',100*(statistics.mean(times)/statistics.mean(base)-1),flush=True)
