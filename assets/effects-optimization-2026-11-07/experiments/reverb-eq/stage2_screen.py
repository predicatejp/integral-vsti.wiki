"""Time stage2 only after release; it never compiles or changes sources."""
from pathlib import Path
import fcntl,hashlib,json,random,subprocess,time,sys
R=Path(__file__).resolve().parent;O=R/'stage2'
profile=sys.argv[1];assert profile in ['performance','high-rate']
if profile=='performance':
    names=['reverb-ring-nonempty','reverb-ring-length32','reverb-ring-taylor5','reverb-ring-taylor4','reverb-ring-decay4','eq-rational-normalization']
    cases=[(name,mode,48000) for name in names for mode in (['fixed','decay','damping'] if name.startswith('reverb') else ['fixed','frequency','gain','q'])]
else:
    names=['reverb-ring-f64','reverb-ring-f32','reverb-ring-nonempty']
    cases=[(name,'fixed',rate) for name in names for rate in [48000,192000,384000]]
jobs=[(*case,side) for case in cases for side in ['before','after']]
rng=random.Random(2026110752);orders=[]
for block in range(10):
    order=jobs.copy();rng.shuffle(order);orders.append(order)
path=O/(profile+'-observations.json');assert not path.exists()
def binary(name):return O/profile/name/'run'
plan=dict(profile=profile,blocks=10,burn_ms=100,cooldown_seconds=5,cpu=10,seed=2026110752,orders=orders,binaries={name:hashlib.sha256(binary(name).read_bytes()).hexdigest() for name in names},comparison='first integrated candidate versus additional change' if profile=='performance' else 'original eight-line f64 versus candidate')
(O/(profile+'-plan.json')).write_text(json.dumps(plan,indent=2))
rows=[]
with (R.parent.parent/'perf.lock').open('a') as lock:
    fcntl.flock(lock,fcntl.LOCK_EX)
    for block,order in enumerate(orders):
        if block:time.sleep(5)
        for name,mode,rate,side in order:
            begin=time.time()
            row=subprocess.check_output(['taskset','-c','10',str(binary(name)),side,mode,'100',str(rate)],text=True).strip().split(',')
            rows.append(dict(block=block,candidate=name,mode=mode,rate=rate,side=side,ns=float(row[2]),measurement_ns=int(row[3]),burn_cycles=int(row[4]),started=begin,finished=time.time()))
        print(profile,block+1,flush=True)
path.write_text(json.dumps(rows,indent=2))
