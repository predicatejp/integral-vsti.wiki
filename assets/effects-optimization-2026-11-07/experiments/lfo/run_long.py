from pathlib import Path
import json,subprocess,time,fcntl
p=Path(__file__).resolve().parent
out=p/'long-lfo-results.json'
plan={'generated_seconds_per_case':3600,'checkpoint_seconds':1,'rate_update_samples':64,'cases':[],'runs':[]}
for fx,variant in [('chorus','lfo_cubic'),('phaser','lfo_cubic'),('phaser','frequency_scale')]:
 for fs in [44100,48000,96000,192000]:
  for rate,variable in [(.05,False),(.7,False),(5.0,False),(5.0,True)]:
   plan['cases'].append({'effect':fx,'variant':variant,'sample_rate':fs,'rate_hz':rate,'variable':variable})
if out.exists():plan['runs']=json.loads(out.read_text())['runs']
out.write_text(json.dumps(plan,indent=2)+'\n')
for c in plan['cases'][len(plan['runs']):]:
 with (p/'cpu.lock').open('a') as guard:
  fcntl.flock(guard,fcntl.LOCK_EX)
  start=time.monotonic()
  r=subprocess.run([str(p/'long_lfo'),c['effect'],c['variant'],str(c['sample_rate']),str(c['rate_hz']),str(int(c['variable'])),'3600'],check=True,capture_output=True,text=True)
  plan['runs'].append({**c,**json.loads(r.stdout),'accuracy_test_wall_seconds':time.monotonic()-start})
 out.write_text(json.dumps(plan,indent=2)+'\n')
 print(len(plan['runs']),c,plan['runs'][-1]['max_state_difference'],flush=True)
 time.sleep(.1)
