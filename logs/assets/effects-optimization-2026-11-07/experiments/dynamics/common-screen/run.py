from pathlib import Path
import argparse,fcntl,hashlib,json,math,os,platform,subprocess,time
import numpy as np
from scipy import stats
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def metrics(x):
 return {'n':len(x),'mean':float(np.mean(x)),'sd':float(np.std(x,ddof=1)),'median':float(np.median(x)),'min':float(np.min(x)),'max':float(np.max(x))}
def analyze(plan,rows):
 summaries=[];comparisons=[]
 for job in plan['jobs']:
  selected=sorted([r for r in rows if all(r[k]==job[k]for k in ['group','variant','case'])],key=lambda r:r['block'])
  assert [r['block']for r in selected]==list(range(plan['blocks']))
  summaries.append({k:job[k]for k in ['group','variant','case']}|metrics([r['ns_per_frame']for r in selected]))
 for c in plan['comparisons']:
  samples=[]
  for side in ['before','after']:
   values=sorted([r for r in rows if r['group']==c['group']and r['variant']==c[side]and r['case']==c['case']],key=lambda r:r['block'])
   assert [r['block']for r in values]==list(range(plan['blocks']))
   samples.append(np.array([r['ns_per_frame']for r in values]))
  x,y=samples;d=y-x;m=metrics(d);se=m['sd']/math.sqrt(len(d));ci=float(stats.t.ppf(.975,len(d)-1))*se
  test=stats.ttest_rel(y,x)if se else None
  comparisons.append(c|{'before_mean':float(np.mean(x)),'after_mean':float(np.mean(y)),**{'difference_'+k:v for k,v in m.items()},'change_percent':float(100*np.mean(d)/np.mean(x)),'ci95_low':m['mean']-ci,'ci95_high':m['mean']+ci,'t':float(test.statistic)if test else None,'p':float(test.pvalue)if test else None,'df':len(d)-1,'p_holm':None,'classification':'undefined','shapiro_p':float(stats.shapiro(d).pvalue)if se else None})
 previous=0.
 for rank,index in enumerate(sorted(range(len(comparisons)),key=lambda i:comparisons[i]['p']if comparisons[i]['p']is not None else 1.)):
  c=comparisons[index]
  if c['p']is not None:
   previous=max(previous,min(1.,(len(comparisons)-rank)*c['p']));c['p_holm']=previous
   c['classification']=('faster'if c['difference_mean']<0 else'slower')if previous<.05 else'not_detected'
 (HERE/'statistics.json').write_text(json.dumps(summaries,indent=2)+'\n')
 (HERE/'comparisons.json').write_text(json.dumps(comparisons,indent=2)+'\n')
 return len(comparisons)
def main():
 parser=argparse.ArgumentParser();parser.add_argument('--analyze-only',action='store_true');args=parser.parse_args()
 plan=json.loads((HERE/'plan.json').read_text());manifest=json.loads((HERE/'manifest.json').read_text())
 assert sha(HERE/'plan.json')==manifest['plan_sha256']
 assert plan['blocks']>=10 and plan['cool_seconds']>=3
 if args.analyze_only:
  assert (HERE/'execution-complete.json').exists()
  rows=[json.loads(s)for s in(HERE/'raw.jsonl').read_text().splitlines()]
 else:
  assert not(HERE/'raw.jsonl').exists()
  for path,digest in manifest['binary_sha256'].items():assert sha(ROOT/path)==digest
  for path,digest in manifest['source_sha256'].items():assert sha(HERE/path)==digest
  env={'runner_sha256':sha(Path(__file__)),'plan_sha256':sha(HERE/'plan.json'),'kernel':platform.release(),'python':platform.python_version(),'lscpu':json.loads(subprocess.check_output(['lscpu','-J'],text=True)),'binary_sha256':manifest['binary_sha256']}
  (HERE/'environment.json').write_text(json.dumps(env,indent=2)+'\n')
  rows=[]
  with(ROOT/'perf.lock').open('w')as lock:
   fcntl.flock(lock,fcntl.LOCK_EX);started=time.monotonic();print('LOCK acquired',flush=True)
   with(HERE/'raw.jsonl').open('x')as out:
    for block,order in enumerate(plan['orders']):
     if block:time.sleep(plan['cool_seconds'])
     for ordinal,index in enumerate(order):
      job=plan['jobs'][index];begin=time.time()
      result=subprocess.check_output(['taskset','-c',str(plan['cpu']),str(ROOT/job['binary']),'bench',job['variant'],str(job['case'])],text=True)
      value=json.loads(result);assert value['variant']==job['variant']and value['case']==job['case']
      assert value['elapsed_ns']>=plan['measurement_ms']*1_000_000 and value['frames']>0
      assert value['burn_in_ns']>=plan['burn_ms']*1_000_000 and value['burn_in_cycles']>=1
      assert math.isfinite(value['ns_per_frame'])and value['ns_per_frame']>0
      row={'block':block,'ordinal':ordinal,'group':job['group'],'start_unix':begin,'finish_unix':time.time(),**value};rows.append(row);out.write(json.dumps(row)+'\n');out.flush()
     print(f'block {block+1}/{plan["blocks"]}: {time.monotonic()-started:.1f}s',flush=True)
   (HERE/'execution-complete.json').write_text(json.dumps({'rows':len(rows),'elapsed_seconds':time.monotonic()-started},indent=2)+'\n')
 assert len(rows)==plan['blocks']*len(plan['jobs'])
 comparisons=analyze(plan,rows)
 (HERE/'complete.json').write_text(json.dumps({'rows':len(rows),'comparisons':comparisons,'blocks':plan['blocks'],'plan_sha256':sha(HERE/'plan.json'),'raw_sha256':sha(HERE/'raw.jsonl')},indent=2)+'\n')
 print('complete',len(rows),comparisons,flush=True)
if __name__=='__main__':main()
