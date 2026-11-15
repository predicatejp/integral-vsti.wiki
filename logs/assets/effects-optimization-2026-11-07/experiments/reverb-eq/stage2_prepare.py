"""Compile registered small candidates after the common quiet window is released."""
from pathlib import Path
import hashlib,json,os,subprocess
R=Path(__file__).resolve().parent
OUT=R/'stage2';OUT.mkdir(exist_ok=True)
NAMES=['reverb-ring-nonempty','reverb-ring-length32','reverb-ring-taylor5','reverb-ring-taylor4','reverb-ring-decay4','eq-rational-normalization']
FIRST={'reverb':'reverb-ring-f64','eq':'eq-gain-exp2'}
FLAGS=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']

def build(name,baseline,folder):
    out=OUT/folder/name;out.mkdir(parents=True,exist_ok=True);kind=name.split('-')[0]
    # Explicit final RATE makes the same kernel usable for high-rate cache checks.
    source=(R/'harness.rs').read_text().replace('48000,args[3].parse().unwrap()', 'args.get(4).map_or(48000,|v|v.parse().unwrap()),args[3].parse().unwrap()')
    (out/'harness.rs').write_text(source)
    for target,original in [('reference-body.rs',R/'variants'/(baseline+'.rs')),('candidate-body.rs',R/'variants'/(name+'.rs')),('float-mode-body.rs',R.parent.parent/'before/reverb/src/float_mode.rs')]:
        (out/target).write_text(original.read_text().replace('//!','//'))
    env=os.environ.copy();env['CARGO_MANIFEST_DIR']=str(out)
    subprocess.run(['taskset','-c','18','rustc',*FLAGS,'--cfg',kind,str(out/'harness.rs'),'-o',str(out/'run')],env=env,check=True)
    record=dict(candidate=name,baseline=baseline,flags=FLAGS,files={p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(out.iterdir()) if p.is_file() and p.name != "manifest.json"})
    (out/'manifest.json').write_text(json.dumps(record,indent=2))

if __name__=='__main__':
    for name in NAMES:
        kind=name.split('-')[0]
        build(name,FIRST[kind],'performance')
        build(name,kind+'-reference','accuracy')
    for name in ['reverb-ring-f64','reverb-ring-f32','reverb-ring-nonempty']:
        build(name,'reverb-reference','high-rate')
