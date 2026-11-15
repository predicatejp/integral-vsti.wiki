from pathlib import Path
import csv,hashlib,json,os,subprocess,time
r=Path('<experiment>');wine=r/'profiling-tools/wine11/opt/wine-stable/bin/wine';server=wine.with_name('wineserver')
env=dict(os.environ,WINEPREFIX=str(r/'wine-effects-boundary-prefix'),WINESERVER=str(server),WINEDEBUG='-all',WINEDLLOVERRIDES='winemenubuilder.exe=d')
inputs={'before':r/'harness/reference-v3/audio.exe','after':r/'harness/cutoff-exp-audio/audio.exe'}
metadata={side:json.loads((r/('harness/reference-windows11' if side=='before' else 'harness/cutoff-exp-audio-windows11')/'metadata.json').read_text()) for side in inputs}
assert metadata['before']['commit']=='d937f28ad00e755a1aefd7c0c01dd967464a630a'
assert metadata['after']['commit']=='c3c811bdc28ce348f9aa6a90c4ffcb990ee20f80'
assert (r/'cutoff-exp-compressor-boundary-attempt3.exe').stat().st_mtime_ns >= (r/'cutoff-exp-compressor-boundary.rs').stat().st_mtime_ns
out=r/'results/cutoff-exp-compressor-boundary';out.mkdir(exist_ok=True)
work=r/'cutoff-exp-compressor-inputs';work.mkdir(exist_ok=True)
def win(path):return 'Z:'+str(path).replace('/','\\')
settings=['42=0','43=0','44=0','34=0','108=0','13=0']
cases=['saw-bass','slow-pad','auto-cutoff-amount','auto-reverb-mix'];rates=[44100,48000,96000]
results=[];start=time.time_ns()
report=dict(implementations=metadata,probe=json.loads((r/'results/cutoff-exp-compressor-build-attempt3.json').read_text()),conditions=dict(cases=cases,rates=rates,block=128,preparation_seconds=2,seconds=4,overrides=settings,threshold_offsets_in_ulps=list(range(-4,5)),candidate_count=8,ratio=4,attack_ms=0,release_ms=0,makeup_db=0,mix=1,knees=[0,1e-200,1e-12,1e-6,.1,6],downstream_implementation='d937f28 baseline compressor for both inputs',affinity=sorted(os.sched_getaffinity(0))),results=results)
try:
 for rate in rates:
  for case in cases:
   stem=f'{rate}-{case}';files={side:work/(side+'.f64') for side in inputs};hashes={}
   for side,binary in inputs.items():
    output=subprocess.check_output([str(wine),str(binary),str(rate),'128','4',case,win(files[side]),*settings],env=env,text=True)
    hashes[side]=hashlib.sha256(files[side].read_bytes()).hexdigest()
   table=out/(stem+'.csv');trace=out/(stem+'-trace.csv');log=out/(stem+'.log')
   with table.open('w') as stdout,log.open('w') as stderr:
    subprocess.run([str(wine),str(r/'cutoff-exp-compressor-boundary-attempt3.exe'),win(files['before']),win(files['after']),str(rate),win(trace)],stdout=stdout,stderr=stderr,env=env,check=True)
   rows=[{key:(int(value) if key in ['rank','source_frame'] else float(value)) for key,value in row.items()} for row in csv.DictReader(table.open())]
   record=dict(rate=rate,case=case,rows=rows,input_sha256=hashes,scan=log.read_text(),trace=trace.name if trace.exists() else None)
   results.append(record)
   for file in files.values():file.unlink()
   report['completed_cases']=len(results);report['started_unix_ns']=start;report['finished_unix_ns']=time.time_ns()
   (r/'results/cutoff-exp-compressor-boundary.json').write_text(json.dumps(report,indent=2)+'\n')
   print(stem,'max rms',max((max(row['rms_l'],row['rms_r']) for row in rows),default=0),'max f32 rms',max((max(row['f32_rms_l'],row['f32_rms_r']) for row in rows),default=0),flush=True)
finally:
 for p in work.glob('*.f64'):p.unlink()
 work.rmdir()
 subprocess.run([str(server),'-k'],env=env,check=False);subprocess.run([str(server),'-w'],env=env,check=False)
 (r/'results/cutoff-exp-compressor-boundary.wallclock.json').write_text(json.dumps(dict(start_unix_ns=start,finish_unix_ns=time.time_ns()))+'\n')
