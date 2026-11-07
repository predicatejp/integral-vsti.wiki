from pathlib import Path
import hashlib,json,random,subprocess,os
HERE=Path(__file__).resolve().parent;D=HERE.parent;ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
old=set()
for n in [1,2,3]:old.update(x['variant']for x in json.loads((D/f'performance-screen{n:02}.json').read_text()))
groups=[];jobs=[];comparisons=[]
for n in [4,5,6,7]:
 name=f'screen{n:02}';meta=json.loads((D/f'metadata-{name}.json').read_text());binary=D/f'harness-{name}'
 assert sha(binary)==meta['binary_sha256']
 variants=set(meta['variants']);extra=sorted(old-variants)if n==4 else []
 variants.update(extra)
 for fx in {v.split('_')[0]for v in variants}:variants.add(fx+'_baseline')
 cases=meta.get('performance_cases',[0,4,5]);variants=sorted(variants)
 group={'name':name,'binary':str(binary.relative_to(ROOT)),'binary_sha256':sha(binary),'original_metadata_sha256':sha(D/f'metadata-{name}.json'),'variants':variants,'performance_cases':cases,'additional_earlier_named_candidates':extra}
 groups.append(group)
 for v in variants:
  for c in cases:jobs.append({'group':name,'variant':v,'case':c,'binary':group['binary']})
  if not v.endswith('_baseline'):
   for c in cases:comparisons.append({'name':f'{name}/draft/{v}/case{c}','group':name,'before':v.split('_')[0]+'_baseline','after':v,'case':c,'reference':'draft'})
  if n in [6,7] and v not in ['compressor_baseline','compressor_initial_adopted']:
   for c in cases:comparisons.append({'name':f'{name}/first/{v}/case{c}','group':name,'before':'compressor_initial_adopted','after':v,'case':c,'reference':'first'})
randomizer=random.Random(2026110715);orders=[]
for _ in range(10):
 order=list(range(len(jobs)));randomizer.shuffle(order);orders.append(order)
plan={'purpose':'Independent remeasurement of frozen screen04-07 binaries. Earlier named candidates are newly compared in frozen screen04; original screen01-03 binaries were not retained and are not claimed as replayed.','blocks':10,'burn_ms':150,'measurement_ms':400,'cool_seconds':5,'cpu':6,'seed':2026110715,'paired_baseline_reuse':'Each group/case baseline is measured once per block and paired with every candidate in that group/case; all comparisons share one Holm family.','groups':groups,'jobs':jobs,'comparisons':comparisons,'orders':orders}
(HERE/'plan.json').write_text(json.dumps(plan,indent=2)+'\n')
checks=[]
# Frozen baseline commands and earlier named candidates must exist before timing.
for g in groups:
 selected=g['additional_earlier_named_candidates']+[v for v in g['variants']if v.endswith('_baseline')]
 for v in selected:
  result=subprocess.check_output(['taskset','-c','20',str(ROOT/g['binary']),'error',v],text=True,env=os.environ|{'ALLOW_ERROR_FAILURE':'1','CASE_COUNT':'16'})
  rows=[json.loads(s)for s in result.splitlines()]
  assert rows and all(x['variant']==v for x in rows)
  checks.append({'group':g['name'],'variant':v,'rows':rows})
(HERE/'preflight-errors.json').write_text(json.dumps(checks,indent=2)+'\n')
(HERE/'manifest.json').write_text(json.dumps({'plan_sha256':sha(HERE/'plan.json'),'generator_sha256':sha(Path(__file__)),'preflight_sha256':sha(HERE/'preflight-errors.json'),'binary_sha256':{g['binary']:g['binary_sha256']for g in groups}},indent=2)+'\n')
print(json.dumps({'jobs_per_block':len(jobs),'comparisons':len(comparisons),'blocks':10,'preflight_commands':len(checks)}))
