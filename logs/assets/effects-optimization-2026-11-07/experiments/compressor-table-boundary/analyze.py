from pathlib import Path
from collections import defaultdict
import csv,json,math
D=Path(__file__).resolve().parent
cases=defaultdict(dict);status=defaultdict(lambda:dict(cases=0,nonfinite=0,negative_reduction=0,zero_output=0,largest_reduction=0.,largest_gain=0.))
for row in csv.DictReader((D/'boundary.csv').open()):
    for k in ['threshold_db','knee_db','peak','reduction_db','output','gain']:row[k]=float(row[k])
    key=(row['flush'],int(row['case']));cases[key][row['variant']]=row
    s=status[(row['flush'],row['variant'])];s['cases']+=1
    s['nonfinite']+=not all(math.isfinite(row[k]) for k in ['reduction_db','output','gain'])
    s['negative_reduction']+=row['reduction_db']<0;s['zero_output']+=row['output']==0
    s['largest_reduction']=max(s['largest_reduction'],row['reduction_db']);s['largest_gain']=max(s['largest_gain'],row['gain'])
groups=defaultdict(lambda:dict(cases=0,reference_energy=0.,error_energy=0.,max_absolute=0.,reference_zero_candidate_nonzero=0,over_budget=0,maximum_pointwise_relative=0.))
violations=[]
for (flush,case),values in cases.items():
    assert len(values)==5
    for baseline in ['draft','first']:
        reference=values[baseline]['output']
        for variant in ['ln','exp','both']:
            row=values[variant];difference=row['output']-reference
            key=(flush,baseline,variant,row['knee_db']);g=groups[key];g['cases']+=1
            g['reference_energy']+=reference*reference;g['error_energy']+=difference*difference;g['max_absolute']=max(g['max_absolute'],abs(difference))
            undefined=reference==0 and difference!=0
            ratio=abs(difference/reference) if reference else None
            over=undefined or (ratio is not None and ratio>1e-4)
            g['reference_zero_candidate_nonzero']+=undefined;g['over_budget']+=over
            if ratio is not None:g['maximum_pointwise_relative']=max(g['maximum_pointwise_relative'],ratio)
            if over:violations.append(dict(flush=flush,case=case,baseline=baseline,variant=variant,threshold_db=row['threshold_db'],knee_db=row['knee_db'],peak=row['peak'],reference_reduction=values[baseline]['reduction_db'],candidate_reduction=row['reduction_db'],reference_output=reference,candidate_output=row['output'],max_absolute=abs(difference),relative=ratio))
summary=[]
for (flush,baseline,variant,knee),g in sorted(groups.items()):
    e=g['error_energy'];r=g['reference_energy'];db=10*math.log10(e/r) if e and r else None
    summary.append(dict(flush=flush,baseline=baseline,variant=variant,knee_db=knee,relative_rms_db=db,**g))
result=dict(condition_pairs=len(cases),output_rows=sum(s['cases'] for s in status.values()),status=[dict(flush=k[0],variant=k[1],**v)for k,v in status.items()],groups=summary,violations=len(violations),examples=sorted(violations,key=lambda r:r['max_absolute'],reverse=True)[:40])
(D/'summary.json').write_text(json.dumps(result,indent=2,allow_nan=False));(D/'violations.json').write_text(json.dumps(violations,indent=2,allow_nan=False))
print(json.dumps(dict(condition_pairs=len(cases),violations=len(violations),status=result['status'],examples=result['examples'][:3]),indent=2,allow_nan=False))
