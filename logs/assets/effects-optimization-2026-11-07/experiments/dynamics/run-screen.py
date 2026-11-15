from pathlib import Path
import fcntl,json,subprocess,time,random,statistics,argparse,hashlib,shutil,os
r=Path(__file__).resolve().parent
parser=argparse.ArgumentParser();parser.add_argument('name');parser.add_argument('--blocks',type=int,default=5);parser.add_argument('variants',nargs='*');a=parser.parse_args()
variants=a.variants or [fx+'_'+p.stem for fx in ['compressor','limiter'] for p in sorted((r/fx).glob('*.rs'))]
perf_cases=[int(x) for x in os.environ.get('PERF_CASES','0,4,5').split(',')]
binary=r/("harness-"+a.name)
shutil.copy2(r/"harness",binary)
metadata={"binary_sha256":hashlib.sha256(binary.read_bytes()).hexdigest(),"variants":variants,"blocks":a.blocks,"seed":6107,"cpu":6,"burn_ms":150,"measurement_ms":400,"performance_cases":perf_cases,"cool_seconds":2,"cases":list(range(int(os.environ.get("CASE_COUNT","16")))),"rustc":subprocess.check_output(["rustc","--version"],text=True).strip()}
(r/("metadata-"+a.name+".json")).write_text(json.dumps(metadata,indent=2)+"\n")
errors=[]
for variant in variants:
 run=subprocess.run(['taskset','-c','6',str(binary),'error',variant],check=True,text=True,capture_output=True)
 errors.extend(json.loads(x) for x in run.stdout.splitlines())
(r/f'errors-{a.name}.json').write_text(json.dumps(errors,indent=2)+'\n');print('ERRORS',len(errors),flush=True)
jobs=[(v,c) for v in variants for c in perf_cases]
rng=random.Random(6107);results=[]
with (r.parents[1]/'perf.lock').open('w') as lock:
 fcntl.flock(lock,fcntl.LOCK_EX);print('LOCK acquired',flush=True)
 for block in range(a.blocks):
  rng.shuffle(jobs)
  for v,c in jobs:
   run=subprocess.run(['taskset','-c','6',str(binary),'bench',v,str(c)],check=True,text=True,capture_output=True)
   row=json.loads(run.stdout);row['block']=block;results.append(row)
  (r/f'performance-{a.name}.json').write_text(json.dumps(results,indent=2)+'\n')
  print('block',block,flush=True)
  if block+1<a.blocks:time.sleep(2)
for v in variants:
 d=[x for x in errors if x['variant']==v]
 print(v,'maxrel',max(x['relative_rms'] for x in d),'maxabs',max(x['max_absolute'] for x in d),'ns',[round(statistics.median(x['ns_per_frame'] for x in results if x['variant']==v and x['case']==c),2) for c in perf_cases])
