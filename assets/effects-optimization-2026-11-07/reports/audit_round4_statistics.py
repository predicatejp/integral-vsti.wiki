#!/usr/bin/env python3
"""Independently reconstruct paired statistics and exact sign-flip checks."""
from pathlib import Path
import collections, hashlib, json, math
import numpy as np
from scipy import stats

R=Path(__file__).resolve().parent.parent
F=R/'round4/formal'
plan=json.loads((F/'plan.json').read_text())
raw=[json.loads(line) for line in (F/'raw.jsonl').read_text().splitlines()]
reference=json.loads((F/'comparisons.json').read_text())
if isinstance(reference,dict): reference=reference['comparisons']
stat_reference={(x['name'],x['variant']):x for x in json.loads((F/'statistics.json').read_text())}
names=[c['name'] for c in plan['cases']]
n=plan['blocks']; count=len(names)
assert n==16 and count==425 and len(raw)==n*count*2
lookup={(row['name'],row['block'],row['variant']):row for row in raw}
assert len(lookup)==len(raw)
assert len(plan['orders'])==n
minimum_gap=math.inf
for block,order in enumerate(plan['orders']):
    rows=sorted((row for row in raw if row['block']==block),key=lambda row:row['ordinal'])
    assert len(rows)==count*2
    assert [(names[i],v) for i,v in order]==[(x['name'],x['variant']) for x in rows]
    assert [x['ordinal'] for x in rows]==list(range(count*2))
    for first,second in zip(rows,rows[1:]): assert first['finish_unix']<=second['start_unix']
    if block:
        old=max(x['finish_unix'] for x in raw if x['block']==block-1)
        gap=rows[0]['start_unix']-old
        assert gap>=5
        minimum_gap=min(minimum_gap,gap)
assert min(x['burn_in_ns'] for x in raw)>=100_000_000
assert min(x['burn_in_cycles'] for x in raw)>=1
assert all(x['finish_unix']>=x['start_unix'] and math.isfinite(x['ns']) and x['ns']>0 for x in raw)
controls={'delay','eq','flanger'}
for case in plan['cases']:
    if case['name'].split('/')[1] in controls:
        assert case['before']==case['after']

max_differences=collections.defaultdict(float)
rows=[]
all_d=[]
for name in names:
    arrays={v:np.array([lookup[(name,b,v)]['ns'] for b in range(n)]) for v in ['before','after']}
    for variant,x in arrays.items():
        values={'n':n,'mean':float(x.mean()),'sd':float(x.std(ddof=1)), 'median':float(np.median(x)), 'min':float(x.min()), 'max':float(x.max())}
        for key,value in values.items():max_differences['statistics_'+key]=max(max_differences['statistics_'+key],abs(value-stat_reference[(name,variant)][key]))
    x,y=arrays['before'],arrays['after'];d=y-x;all_d.append(d)
    mean=float(d.mean());sd=float(d.std(ddof=1));se=sd/math.sqrt(n)
    t=mean/se; p=float(2*stats.t.sf(abs(t),n-1)); half=float(stats.t.ppf(.975,n-1)*se)
    row={'name':name,'effect':name.split('/')[1], 'control':'same-binary A/A' if name.split('/')[1] in controls else 'changed implementation', 'before_mean':float(x.mean()),'after_mean':float(y.mean()),'difference_n':n,'difference_mean':mean,'difference_sd':sd,'difference_median':float(np.median(d)),'difference_min':float(d.min()),'difference_max':float(d.max()),'change_percent':float(100*mean/x.mean()),'ci95_low':mean-half,'ci95_high':mean+half,'t':t,'df':n-1,'p':p,'shapiro_p':float(stats.shapiro(d).pvalue),'lag1':float(np.corrcoef(d[:-1],d[1:])[0,1])}
    rows.append(row)
def holm(records,key,outkey,classkey):
    previous=0.0
    for rank,index in enumerate(sorted(range(len(records)),key=lambda i:records[i][key])):
        previous=max(previous,min(1.0,(len(records)-rank)*records[index][key]))
        records[index][outkey]=previous
        records[index][classkey]=('faster' if records[index]['difference_mean']<0 else 'slower') if previous<.05 else 'not_detected'
holm(rows,'p','p_holm','classification')
expected={x['name']:x for x in reference}
for row in rows:
    ref=expected[row['name']]
    for key,value in row.items():
        if key in ref and isinstance(value,(float,int)):
            error=abs(value-ref[key]);max_differences[key]=max(max_differences[key],error)
            assert math.isclose(value,ref[key],rel_tol=1e-10,abs_tol=1e-10),(row['name'],key,value,ref[key])
    assert row['classification']==ref['classification']
# Independent complete enumeration, using absolute sums for the symmetric two-sided null.
# The tolerance matches 100 * machine epsilon times the observed statistic.
signs=1.0-2.0*((np.arange(1<<n,dtype=np.uint32)[:,None]>>np.arange(n,dtype=np.uint32))&1)
for row,d in zip(rows,all_d):
    observed=abs(float(d.sum()));gamma=100*np.finfo(float).eps*observed
    distribution=signs@d
    row['exact_signflip_p']=float(np.count_nonzero(np.abs(distribution)>=observed-gamma)/(1<<n))
holm(rows,'exact_signflip_p','exact_signflip_p_holm','exact_signflip_classification')
permutation_file=F/'permutation-sensitivity.json'
comparison_to_primary_sensitivity=None
if permutation_file.exists():
    parent=json.loads(permutation_file.read_text()); by_name={x['name']:x for x in parent['comparisons']}
    assert parent['exact_enumeration'] and parent['evaluated_resamples']==65536
    for row in rows:
        p=by_name[row['name']]
        assert row['exact_signflip_p']==p['p'],(row['name'],row['exact_signflip_p'],p['p'])
        assert row['exact_signflip_p_holm']==p['p_holm']
        assert row['exact_signflip_classification']==p['classification']
    comparison_to_primary_sensitivity='All 425 independently enumerated p values, Holm adjustments and classifications match.'
by_effect={fx:{'conditions':sum(x['effect']==fx for x in rows),'primary':dict(collections.Counter(x['classification'] for x in rows if x['effect']==fx)), 'signflip':dict(collections.Counter(x['exact_signflip_classification'] for x in rows if x['effect']==fx))} for fx in sorted({x['effect'] for x in rows})}
record={'source_files':{p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in [F/'raw.jsonl',F/'plan.json',F/'comparisons.json',F/'statistics.json']},'observations':len(raw),'conditions':count,'blocks':n,'family_comparisons':count,'primary':dict(collections.Counter(x['classification'] for x in rows)),'exact_signflip':dict(collections.Counter(x['exact_signflip_classification'] for x in rows)),'by_effect':by_effect,'minimum_cooldown_seconds':minimum_gap,'minimum_burn_in_ns':min(x['burn_in_ns'] for x in raw),'minimum_burn_in_cycles':min(x['burn_in_cycles'] for x in raw),'maximum_recalculation_differences':dict(max_differences),'shapiro_p_lt_05':sum(x['shapiro_p']<.05 for x in rows),'abs_lag1_gt_05':sum(abs(x['lag1'])>.5 for x in rows),'parent_sensitivity_comparison':comparison_to_primary_sensitivity,'classification_disagreements':[x['name'] for x in rows if x['classification']!=x['exact_signflip_classification']],'primary_slower':[x for x in rows if x['classification']=='slower'],'signflip_slower':[x for x in rows if x['exact_signflip_classification']=='slower'],'comparisons':rows}
(R/'reports/round4-independent-statistics.json').write_text(json.dumps(record,indent=2)+'\n')
print(json.dumps({k:v for k,v in record.items() if k not in ['comparisons','source_files','primary_slower','signflip_slower']},indent=2))
print('Signflip slower:',[(x['name'],x['exact_signflip_p_holm']) for x in rows if x['exact_signflip_classification']=='slower'])
