from pathlib import Path
import os,subprocess,csv,json,math
R=Path(__file__).resolve().parent
O=R/'tail-windows';O.mkdir(exist_ok=True)
s=(R/'long-tail/main.rs').read_text()
old='''if (n+1)%rate==0 {if window[0]>0. && window[1]>0. {let db=10.*(window[1]/window[0]).log10();if db>worst'''
new='''if (n+1)%rate==0 {if window[0]>0. && window[1]>0. {let db=10.*(window[1]/window[0]).log10();println!("window,{rate},{decay},{damping},{size},{},{:.17e},{db:.12}",n/rate,(window[0]/(2*rate) as f64).sqrt());if db>worst'''
assert old in s
(O/'main.rs').write_text(s.replace(old,new))
for p in ['reference-body.rs','candidate-body.rs','float-mode-body.rs']:(O/p).write_bytes((R/'long-tail'/p).read_bytes())
env=os.environ.copy();env['CARGO_MANIFEST_DIR']=str(O)
subprocess.run(['taskset','-c','18','rustc','--edition=2024','--cfg','reverb','-D','warnings','-C','opt-level=3',str(O/'main.rs'),'-o',str(O/'run')],env=env,check=True)
r=subprocess.check_output(['taskset','-c','18',str(O/'run'),'grid'],text=True)
lines=[x.removeprefix('window,') for x in r.splitlines() if x.startswith('window,')]
(R/'long-tail-windows.csv').write_text('rate,decay,damping,size,second,reference_rms,error_relative_db\n'+'\n'.join(lines)+'\n')
records=list(csv.DictReader((R/'long-tail-windows.csv').open()));bad=[x for x in records if float(x['error_relative_db'])>-80]
largest=max(bad,key=lambda x:float(x['reference_rms']))
summary=dict(windows=len(records),over_minus80_windows=len(bad),largest_reference_window_over_minus80=largest,largest_reference_dbfs=20*math.log10(float(largest['reference_rms'])))
(R/'long-tail-window-summary.json').write_text(json.dumps(summary,indent=2));print(json.dumps(summary))
