from pathlib import Path
import argparse,json,time
import numpy as np
from scipy import stats
p=argparse.ArgumentParser();p.add_argument('result',type=Path);a=p.parse_args();r=a.result
assert (r/'complete.json').exists()
plan=json.loads((r/'plan.json').read_text());names=[x['name'] for x in plan['cases']]
raw=[json.loads(x) for x in (r/'raw.jsonl').read_text().splitlines()]
assert len(raw)==len(names)*plan['blocks']*2
lookup={(x['name'],x['block'],x['variant']):x['ns'] for x in raw}
d=np.array([[lookup[(name,b,'after')]-lookup[(name,b,'before')] for b in range(plan['blocks'])] for name in names])
seed=2026110715;resamples=131071;started=time.time()
# 1配列のsamplesは、各対応差の符号を反転するSciPy公式の対応置換検定。
result=stats.permutation_test((d,),statistic=np.mean,permutation_type='samples',vectorized=True,n_resamples=resamples,batch=256,alternative='two-sided',axis=-1,rng=np.random.default_rng(seed))
rows=[{'name':name,'paired_mean':float(mean),'p':float(p),'p_holm':None} for name,mean,p in zip(names,result.statistic,result.pvalue)]
previous=0.
for rank,i in enumerate(sorted(range(len(rows)),key=lambda i:rows[i]['p'])):
 previous=max(previous,min(1.,(len(rows)-rank)*rows[i]['p']));rows[i]['p_holm']=previous
 rows[i]['classification']=('faster' if rows[i]['paired_mean']<0 else 'slower') if previous<.05 else 'not_detected'
record={'purpose':'事前指定の対応t検定に対する感度分析。一次判定の差し替えには用いない。','scipy_function':'stats.permutation_test','statistic':'mean of paired differences','permutation_type':'samples','n_resamples':resamples,'exact_enumeration':resamples>=2**plan['blocks'],'distinct_sign_patterns':2**plan['blocks'],'evaluated_resamples':min(resamples,2**plan['blocks']),'seed':seed,'batch':256,'blocks':plan['blocks'],'family_comparisons':len(rows),'elapsed_seconds':time.time()-started,'comparisons':rows}
(r/'permutation-sensitivity.json').write_text(json.dumps(record,indent=2)+'\n')
print('permutation sensitivity complete',len(rows),time.time()-started,flush=True)
