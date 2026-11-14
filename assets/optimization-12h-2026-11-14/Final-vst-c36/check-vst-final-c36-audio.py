from pathlib import Path
import hashlib,json,os,subprocess,sys,time
import numpy as np
r=Path('<experiment>');platform=sys.argv[1];assert platform in ['linux','windows'];artifacts=r/'vst-final-c36-artifacts'/platform
wine=r/'profiling-tools/wine11/opt/wine-stable/bin/wine';server=wine.with_name('wineserver')
env=dict(os.environ,WINEPREFIX=str(r/'wine11-prefix'),WINESERVER=str(server),WINEDEBUG='-all',WINEDLLOVERRIDES='winemenubuilder.exe=d')
names=['pitch-mono','pitch-poly','volume-mono','pitch-volume','reverb-mix','constant-mono']
work=r/f'vst-final-c36-audio-{platform}';work.mkdir(exist_ok=True)
meta=json.loads((artifacts/'implementations.json').read_text());rows=[];started=time.time_ns()
def path(p):return 'Z:'+str(p).replace('/','\\') if platform=='windows' else str(p)
try:
 for precision in [32,64]:
  for name in names:
   arrays={};digests={}
   for side in ['before','after']:
    output=work/(side+'.f64');extension='.dll' if platform=='windows' else '.so'
    executable=artifacts/('audio-probe.exe' if platform=='windows' else 'audio-probe')
    args=([str(wine)] if platform=='windows' else [])+[str(executable),path(artifacts/(side+extension)),name,'10',path(output),str(precision)]
    subprocess.run(args,env=env if platform=='windows' else None,stdout=subprocess.DEVNULL,check=True)
    data=output.read_bytes();digests[side]=hashlib.sha256(data).hexdigest();arrays[side]=np.frombuffer(data,dtype='<f8').reshape(-1,2);output.unlink()
   a,b=arrays['before'],arrays['after'];assert a.shape==b.shape==(192000,2) and np.isfinite(a).all() and np.isfinite(b).all()
   error=b-a;rms=np.sqrt(np.mean(error*error,axis=0));peak=np.max(np.abs(error),axis=0)
   row=dict(case=name,precision=precision,frames=len(a),rms_per_channel=rms.tolist(),peak_per_channel=peak.tolist(),reference_rms_per_channel=np.sqrt(np.mean(a*a,axis=0)).tolist(),passed=bool(np.all(rms<=1e-4)),audio_sha256=digests)
   rows.append(row);print(name,precision,'rms',rms,'peak',peak,'pass',row['passed'],flush=True)
finally:
 for p in work.glob('*.f64'):p.unlink()
 work.rmdir()
 if platform=='windows':subprocess.run([str(server),'-k'],env=env,check=False);subprocess.run([str(server),'-w'],env=env,check=False)
result=dict(implementations=meta,conditions=dict(platform=platform,rate=48000,block=256,preparation_seconds=2,seconds=4,full_scale=1,criterion='each channel absolute error RMS <= 1e-4; unaligned waveform at identical time',probe_sha256=hashlib.sha256((r/f'vst-audio-probe-{platform}.cpp').read_bytes()).hexdigest(),started_unix_ns=started,finished_unix_ns=time.time_ns()),results=rows)
(r/f'results/vst-final-c36-audio-{platform}.json').write_text(json.dumps(result,indent=2)+'\n')
assert all(row['passed'] for row in rows)
