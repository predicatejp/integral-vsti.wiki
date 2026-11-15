from pathlib import Path
import hashlib,json,random,subprocess,time
from scipy import stats
import numpy as np
r=Path(__file__).resolve().parent;rng=random.Random(20261113281);blocks=[];values={m:{s:[] for s in ['before','after']}for m in ['same','depth','mix']}
start=time.time_ns()
for block in range(10):
 if block:time.sleep(5)
 runs=[(m,s)for m in values for s in ['before','after']];rng.shuffle(runs);records=[]
 for mode,side in runs:
  ns=float(subprocess.check_output([str(r/'chorus-equality-bench'),side,mode],text=True));values[mode][side].append(ns);records.append({'mode':mode,'side':side,'ns':ns})
 blocks.append(records);print(f'block {block+1}',flush=True)
summary={}
for mode,v in values.items():
 a=np.asarray(v['before']);b=np.asarray(v['after']);d=b-a;t=stats.ttest_rel(b,a);ci=t.confidence_interval()
 summary[mode]={'before_ns':a.tolist(),'after_ns':b.tolist(),'before_mean_ns':float(a.mean()),'after_mean_ns':float(b.mean()),'difference_mean_ns':float(d.mean()),'difference_sd_ns':float(d.std(ddof=1)),'t':float(t.statistic),'p':float(t.pvalue),'df':int(t.df),'ci95':[float(ci.low),float(ci.high)]}
ordered=sorted(summary,key=lambda m:summary[m]['p']);previous=0
for rank,mode in enumerate(ordered):previous=max(previous,min(1,summary[mode]['p']*(len(ordered)-rank)));summary[mode]['p_holm']=previous
out={'start_unix_ns':start,'finish_unix_ns':time.time_ns(),'blocks':blocks,'conditions':{'blocks':10,'cooldown_seconds':5,'burn_in_ms':10,'calls_per_measurement':2000000,'seed':20261113281,'affinity':subprocess.check_output(['taskset','-pc',str(__import__('os').getpid())],text=True).strip()},'summary':summary,'probe_sha256':hashlib.sha256((r/'chorus-equality-bench.rs').read_bytes()).hexdigest(),'binary_sha256':hashlib.sha256((r/'chorus-equality-bench').read_bytes()).hexdigest()}
(r/'component-measurements.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(summary,indent=2))
