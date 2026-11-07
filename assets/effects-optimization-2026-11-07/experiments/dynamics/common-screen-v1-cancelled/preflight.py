from pathlib import Path
import hashlib,json,os,subprocess
HERE=Path(__file__).resolve().parent
manifest=json.loads((HERE/'manifest.json').read_text());plan=json.loads((HERE/'plan.json').read_text())
for p,digest in manifest['source_sha256'].items():assert hashlib.sha256((HERE/p).read_bytes()).hexdigest()==digest
rows=[]
for variant in sorted({j['variant']for j in plan['jobs']}):
 for start,end in [(0,14),(15,18)]:
  output=subprocess.check_output(['taskset','-c','20',str(HERE/'harness'),'error',variant],text=True,env=os.environ|{'CASE_START':str(start),'CASE_COUNT':str(end),'ALLOW_ERROR_FAILURE':'1'})
  result=[json.loads(s)for s in output.splitlines()];assert len(result)==4*(end-start)
  rows.extend(result)
(HERE/'audio-errors.json').write_text(json.dumps(rows,indent=2)+'\n')
summary=[]
for variant in sorted({j['variant']for j in plan['jobs']}):
 selected=[r for r in rows if r['variant']==variant];normal=[r for r in selected if r['case']<14 or r['case']==15];long=[r for r in selected if r['case']in[16,17]]
 summary.append({'variant':variant,'normal_max_relative_rms':max(r['relative_rms']for r in normal),'normal_max_absolute':max(r['max_absolute']for r in normal),'long_time_max_relative_rms':max(r['relative_rms']for r in long),'max_ceiling_over':max(r['ceiling_over']for r in selected),'off_silence_bit_identical':all(r['different_samples']==0 for r in selected if r['case']in[5,7])})
(HERE/'audio-summary.json').write_text(json.dumps(summary,indent=2)+'\n')
print('audio preflight complete',len(summary),len(rows),flush=True)
