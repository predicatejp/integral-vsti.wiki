from pathlib import Path
import subprocess,json,hashlib
r=Path('<experiment>'); meta={'rustc':subprocess.check_output(['rustc','-vV'],text=True),'cases':{}}
flags=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
for case in ['balanced','mix']:
 p=r/f'reverb-{case}-audio-check.rs';out=r/f'reverb-{case}-audio-check'
 subprocess.run(['rustc',*flags,str(p),'-o',str(out)],check=True)
 src=r/f'effects-c23-reverb-{case}'/'src/reverb.rs';test=r/f'reverb-{case}-tests'
 subprocess.run(['rustc','--edition=2024','-D','warnings','--test',str(src),'-o',str(test)],check=True)
 subprocess.run([str(test)],check=True)
 meta['cases'][case]={'source_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'binary_sha256':hashlib.sha256(out.read_bytes()).hexdigest(),'flags':flags}
(r/'results/effects-e62-e63-build.metadata.json').write_text(json.dumps(meta,indent=2)+'\n')
