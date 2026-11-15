#!/usr/bin/env python3
"""Exploratory screen; formal inference is performed by the common suite."""
from pathlib import Path
import fcntl,hashlib,json,random,statistics,subprocess,time,sys
R=Path(__file__).resolve().parent
names=sys.argv[1:];jobs=[]
for name in names:
    modes=['parameters'] if name.startswith('param-') else (['fixed','decay','damping'] if name.startswith('reverb') else ['fixed','frequency','gain','q'])
    for mode in modes:
        for side in ['before','after']:jobs.append((name,mode,side))
gen=random.Random(2026110710);rows=[];orders=[]
def binary(name):return R/'parameter-variants'/(name[6:]+'-bench') if name.startswith('param-') else R/'build'/name/'run'
for _ in range(10):
    order=jobs.copy();gen.shuffle(order);orders.append(order)
prefix='screen-'+ '-'.join(names)
assert not (R/(prefix+'.json')).exists()
(R/(prefix+'-plan.json')).write_text(json.dumps(dict(blocks=10,burn_ms=200,cooldown_seconds=5,seed=2026110710,cpu=10,orders=orders,binary_sha256={name:hashlib.sha256(binary(name).read_bytes()).hexdigest() for name in names}),indent=2))
with (R.parent.parent/'perf.lock').open('a') as lock:
    fcntl.flock(lock,fcntl.LOCK_EX)
    for block in range(10):
        if block:time.sleep(5)
        order=orders[block]
        for name,mode,side in order:
            start=time.time()
            cmd=[side,'200'] if name.startswith('param-') else [side,mode,'200']
            v=subprocess.check_output(['taskset','-c','10',str(binary(name)),*cmd],text=True).strip().split(',')
            rows.append(dict(block=block,variant=name,mode=mode,side=side,ns=float(v[2]),measurement_ns=int(v[3]),burn_cycles=int(v[4]),start=start,end=time.time()))
        print('block',block+1,'complete',flush=True)
path=R/('screen-'+ '-'.join(names)+'.json');path.write_text(json.dumps(rows,indent=2))
for name in names:
    for mode in sorted({r['mode'] for r in rows if r['variant']==name}):
        x=[r['ns'] for r in rows if r['variant']==name and r['mode']==mode and r['side']=='before'];y=[r['ns'] for r in rows if r['variant']==name and r['mode']==mode and r['side']=='after']
        print(json.dumps(dict(variant=name,mode=mode,before=statistics.mean(x),after=statistics.mean(y),percent=100*(statistics.mean(y)/statistics.mean(x)-1))),flush=True)
