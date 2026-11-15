from pathlib import Path
import json,os,subprocess
import numpy as np
R=Path(__file__).resolve().parent;ROOT=R.parent.parent
out=[]
for fx in ['delay','reverb','eq','chorus','flanger','phaser','compressor','limiter']:
 modes=['off','free','sync','free-changing','sync-changing'] if fx=='delay' else ['off','fixed','fixed-sample','automation']
 for mode in modes:
  values=[]
  for kind,path in [('before',R/'before'/f'full-{fx}'),('correct',R/'verified-split'/fx/f'full-{fx}')]:
   file=R/f'audio-{fx}-{kind}.f64';env=os.environ|{'RAW_OUTPUT':str(file)}
   subprocess.run(['taskset','-c','2',str(path),'48000','256','4',mode,'10'],env=env,stdout=subprocess.DEVNULL,check=True)
   values.append(np.fromfile(file,dtype='<f8'));file.unlink()
  d=values[1]-values[0];err=float(np.max(np.abs(d)));assert err==0,(fx,mode,err)
  out.append({'effect':fx,'mode':mode,'max_absolute_error':err,'rms_error':float(np.sqrt(np.mean(d*d)))})
(R/'verified-split/audio-audit.json').write_text(json.dumps(out,indent=2));print('Correct dispatch waveform audit:',len(out),'cases, exact match')
# 不正候補を速度改善と解釈しないための反証も保存する。
errors=[]
for fx in ['reverb','eq','chorus','flanger','phaser','compressor','limiter']:
 waves=[]
 for folder in [R/'before',R/'after'/fx]:
  file=R/'invalid-check.f64';subprocess.run(['taskset','-c','2',str(folder/f'full-{fx}'),'48000','256','4','automation','10'],env=os.environ|{'RAW_OUTPUT':str(file)},stdout=subprocess.DEVNULL,check=True);waves.append(np.fromfile(file,dtype='<f8'));file.unlink()
 d=waves[1]-waves[0];rms=float(np.sqrt(np.mean(d*d)));ref=float(np.sqrt(np.mean(waves[0]*waves[0])))
 errors.append({'effect':fx,'max_absolute_error':float(np.max(np.abs(d))),'relative_rms_db':float(20*np.log10(rms/ref))})
(R/'result/invalid-audio-audit.json').write_text(json.dumps(errors,indent=2));print('Invalid candidate waveform discrepancies recorded.')
