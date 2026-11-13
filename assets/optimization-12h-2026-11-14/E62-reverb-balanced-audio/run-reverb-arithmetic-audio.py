from pathlib import Path
import subprocess,time,json
r=Path('<experiment>');meta=[]
for case,e in [('balanced',62),('mix',63)]:
 for rate in [44100,48000,96000,192000]:
  out=r/'results'/f'effects-e{e}-reverb-{case}-{rate}-audio.csv';start=time.time_ns()
  with out.open('w')as f:subprocess.run(['flock','-s',str(r/'measurement.lock'),'taskset','-c','16-31',str(r/f'reverb-{case}-audio-check'),str(rate)],stdout=f,check=True)
  meta.append({'case':case,'rate':rate,'start_request_unix_ns':start,'completed_unix_ns':time.time_ns(),'output':out.name});print(out.name,flush=True)
(r/'results/effects-e62-e63-audio-timing.json').write_text(json.dumps(meta,indent=2)+'\n')
