#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""固定計画の全ケース×前後をブロック内で無作為化し、全生値を保存する。"""
from pathlib import Path
import argparse,csv,fcntl,hashlib,io,json,math,os,platform,random,subprocess,time
import numpy as np
from scipy import stats
ROOT=Path(__file__).resolve().parent.parent

def metrics(values):
 return dict(n=len(values),mean=float(np.mean(values)),sd=float(np.std(values,ddof=1)),median=float(np.median(values)),min=float(np.min(values)),max=float(np.max(values)))
def csv_write(path,rows):
 with path.open('w',newline='') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0]),lineterminator='\n');w.writeheader();w.writerows(rows)
def analyze(dest):
 plan=json.loads((dest/'plan.json').read_text());raw=[json.loads(s) for s in (dest/'raw.jsonl').read_text().splitlines()]
 assert len(raw)==2*len(plan['cases'])*plan['blocks']
 result=[];summaries=[]
 for case in plan['cases']:
  key=case['name'];paired=[]
  for variant in ['before','after']:
   rows=sorted([r for r in raw if r['name']==key and r['variant']==variant],key=lambda r:r['block'])
   assert [r['block'] for r in rows]==list(range(plan['blocks']))
   assert len({r['fingerprint'] for r in rows})==1,(key,variant,'non-deterministic')
   x=np.array([r['ns'] for r in rows]);paired.append(x);summaries.append({'name':key,'variant':variant,**metrics(x)})
  x,y=paired;d=y-x;v=metrics(d);se=v['sd']/math.sqrt(len(d));ci=float(stats.t.ppf(.975,len(d)-1))*se
  t,p=(float(stats.ttest_rel(y,x).statistic),float(stats.ttest_rel(y,x).pvalue)) if se else (None,None)
  lag=float(np.corrcoef(d[:-1],d[1:])[0,1]) if np.std(d[:-1]) and np.std(d[1:]) else None
  result.append({'name':key,'before_mean':float(np.mean(x)),'after_mean':float(np.mean(y)),**{'difference_'+k:v for k,v in v.items()},'change_percent':float(100*np.mean(d)/np.mean(x)),'ci95_low':float(np.mean(d)-ci),'ci95_high':float(np.mean(d)+ci),'t':t,'df':len(d)-1,'p':p,'p_holm':None,'shapiro_p':float(stats.shapiro(d).pvalue) if se else None,'lag1':lag,'classification':'undefined'})
 previous=0.
 for rank,i in enumerate(sorted(range(len(result)),key=lambda i:result[i]['p'] if result[i]['p'] is not None else 1.)):
  row=result[i]
  if row['p'] is not None:
   previous=max(previous,min(1.,(len(result)-rank)*row['p']));row['p_holm']=previous
   row['classification']=('faster' if row['difference_mean']<0 else 'slower') if previous<.05 else 'not_detected'
 csv_write(dest/'measurements.csv',raw);csv_write(dest/'statistics.csv',summaries);csv_write(dest/'comparisons.csv',result)
 (dest/'comparisons.json').write_text(json.dumps(result,indent=2));(dest/'statistics.json').write_text(json.dumps(summaries,indent=2))
 for row in result:print(row['name'],round(row['change_percent'],2),row['classification'],flush=True)

def execute(case,variant,cpu,burn):
 spec=case[variant];args=[str(x).replace('{burn}',str(burn)) for x in spec['args']]
 result=subprocess.check_output(['taskset','-c',str(cpu),str(ROOT/spec['binary']),*args],text=True,cwd=ROOT)
 row=next(csv.DictReader(io.StringIO(result)))
 for field in ['ns','peak','rms']:row[field]=float(row[field]);assert math.isfinite(row[field])
 for field in ['burn_in_ns','burn_in_cycles','measurement_ns']:row[field]=int(row[field])
 assert row['burn_in_ns']>=burn*1_000_000 and row['burn_in_cycles']>=1
 return row

def main():
 parser=argparse.ArgumentParser();parser.add_argument('plan',type=Path);parser.add_argument('output',type=Path);parser.add_argument('--analyze-only',action='store_true');a=parser.parse_args();dest=a.output.resolve()
 if a.analyze_only:analyze(dest);return
 dest.mkdir(parents=True,exist_ok=False);plan=json.loads(a.plan.read_text());assert plan['blocks']>=10 and plan['burn_in_ms']>=10 and plan['cooldown_seconds']>=3
 pairs=[(i,v) for i in range(len(plan['cases'])) for v in ['before','after']];gen=random.Random(plan['seed']);orders=[]
 for block in range(plan['blocks']):order=pairs.copy();gen.shuffle(order);orders.append(order)
 plan['orders']=orders;(dest/'plan.json').write_text(json.dumps(plan,indent=2))
 hashes={spec['binary']:hashlib.sha256((ROOT/spec['binary']).read_bytes()).hexdigest() for c in plan['cases'] for spec in [c['before'],c['after']]}
 env={'rustc':subprocess.check_output(['rustc','-Vv'],text=True),'kernel':platform.release(),'machine':platform.machine(),'python':platform.python_version(),'lscpu':json.loads(subprocess.check_output(['lscpu','-J'],text=True)),'binary_sha256':hashes}
 (dest/'environment.json').write_text(json.dumps(env,indent=2));fingerprints={}
 with (ROOT/'perf.lock').open('w') as lock:
  fcntl.flock(lock,fcntl.LOCK_EX);started=time.monotonic()
  with (dest/'raw.jsonl').open('x') as out:
   for block,order in enumerate(orders):
    if block:time.sleep(plan['cooldown_seconds'])
    for ordinal,(i,variant) in enumerate(order):
     case=plan['cases'][i];begin=time.time();row=execute(case,variant,plan['cpu'],plan['burn_in_ms']);record={'block':block,'ordinal':ordinal,'name':case['name'],'variant':variant,'start_unix':begin,'finish_unix':time.time(),**row}
     key=(case['name'],variant);assert fingerprints.setdefault(key,row['fingerprint'])==row['fingerprint'];out.write(json.dumps(record)+'\n');out.flush()
    print(f'block {block+1}/{plan["blocks"]} complete, {time.monotonic()-started:.1f}s',flush=True)
  (dest/'complete.json').write_text(json.dumps({'rows':len(pairs)*plan['blocks'],'elapsed_seconds':time.monotonic()-started},indent=2))
 analyze(dest)
if __name__=='__main__':main()
