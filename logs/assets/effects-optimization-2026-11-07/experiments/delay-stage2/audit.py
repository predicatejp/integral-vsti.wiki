from pathlib import Path
import json,os,subprocess
import numpy as np
R=Path(__file__).resolve().parent
rows=[]
for rate in [44100,48000,88200,96000,192000,384000]:
 for mode in ['off','fixed','short','sync','tempo','time','feedback','toggle','reset','tail','silence']:
  seconds=30 if mode=='tail' else 4;reference=None
  for variant in ['original','first','nonempty','fade-u32','local-time','weighted-mix','weighted-read']:
   file=R/'audio.f64';subprocess.run(['taskset','-c','4',str(R/variant/'unit'),mode,str(rate),str(seconds),'10'],env=os.environ|{'RAW_OUTPUT':str(file)},stdout=subprocess.DEVNULL,check=True)
   audio=np.fromfile(file,dtype='<f8');file.unlink()
   if variant=='original':reference=audio;continue
   diff=audio-reference;err=float(np.sqrt(np.mean(diff*diff)));rms=float(np.sqrt(np.mean(reference*reference)));maximum=float(np.max(np.abs(diff)))
   db=float(20*np.log10(err/rms)) if err and rms else None
   assert maximum==0 if rms==0 else (db is None or db<=-80),(variant,rate,mode,db,maximum)
   rows.append({'variant':variant,'rate':rate,'mode':mode,'audio_seconds':seconds+2,'reference_rms':rms,'error_rms':err,'relative_rms_db':db,'max_absolute_error':maximum})
 print('Completed audio audit',rate,flush=True)
(R/'audio-audit.json').write_text(json.dumps(rows,indent=2));print('PASS',len(rows),'comparisons',flush=True)
