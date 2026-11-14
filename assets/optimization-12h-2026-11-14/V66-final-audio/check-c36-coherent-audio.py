from pathlib import Path
import subprocess,json,time,os
r=Path('<experiment>');env=dict(os.environ)
python='/tmp/sample-vsti-bench-venv/bin/python';checker=r/'harness/check-audio-rms.py';history=[]
sets=[('coherent',r/'harness-coherent-volume/manifest.json')]
try:
 for platform,ref,candidate in [('linux',r/'coherent-volume-main/audio',r/'harness/voice-c36-coherent-audio/audio'),('windows',r/'harness/voice-final-coherent-reference-windows11/audio',r/'harness/voice-c36-coherent-windows11-audio/audio')]:
  for name,manifest in sets:
   for rate in [44100,48000,96000]:
    stem=f'c36-final-{platform}-{name}-{rate}';command=['flock','-s',str(r/'measurement.lock'),'taskset','-c','16-31',python,str(checker),str(ref),str(candidate),str(r/'results'/(stem+'.json')),'--rates',str(rate),'--cache-reference',str(r/'harness/reference-cache')]
    if manifest:command+=['--manifest',str(manifest)]
    start=time.time_ns()
    with (r/'results'/(stem+'.log')).open('w')as f:p=subprocess.run(command,stdout=f,stderr=subprocess.STDOUT)
    history.append(dict(stem=stem,command=command,start_unix_ns=start,finish_unix_ns=time.time_ns(),returncode=p.returncode))
    (r/'results/c36-final-coherent-runs.json').write_text(json.dumps(history,indent=2)+'\n')
    print(stem,p.returncode,flush=True)
finally:
 wine=r/'profiling-tools/wine11/opt/wine-stable/bin/wineserver'
 env.update(WINEPREFIX=str(r/'wine-voice-coherent-audio-prefix'))
 subprocess.run(['flock','-s',str(r/'measurement.lock'),'taskset','-c','16-31',str(wine),'-k'],env=env,check=False)
 subprocess.run([str(wine),'-w'],env=env,check=False)
