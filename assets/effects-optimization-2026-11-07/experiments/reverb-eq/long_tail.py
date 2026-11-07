from pathlib import Path
import os,subprocess,json
R=Path(__file__).resolve().parent
O=R/'long-tail';O.mkdir(exist_ok=True)
s=(R/'harness.rs').read_text().replace('for rate in [44100,48000,96000,192000,384000]', 'for rate in [44100,96000,192000]').replace('for decay in [0.1,0.3,1.,3.,10.]', 'for decay in [10.]').replace('0..rate*12','0..rate*120')
(O/'main.rs').write_text(s)
for p,origin in [('reference-body.rs','reverb-reference'),('candidate-body.rs','reverb-ring-f32-damping')]:
    (O/p).write_text((R/'variants'/(origin+'.rs')).read_text().replace('//!','//'))
(O/'float-mode-body.rs').write_text((R.parent.parent/'before/reverb/src/float_mode.rs').read_text().replace('//!','//'))
env=os.environ.copy();env['CARGO_MANIFEST_DIR']=str(O)
subprocess.run(['taskset','-c','18','rustc','--edition=2024','--cfg','reverb','-D','warnings','-C','opt-level=3',str(O/'main.rs'),'-o',str(O/'run')],env=env,check=True)
with (R/'grid-long-tail-f32.csv').open('w') as f:subprocess.run(['taskset','-c','18',str(O/'run'),'grid'],stdout=f,check=True)
print('long-tail complete')
