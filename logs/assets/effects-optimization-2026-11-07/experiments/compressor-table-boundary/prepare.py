from pathlib import Path
import hashlib,json,os,subprocess
D=Path(__file__).resolve().parent;R=D.parents[1]
paths={'draft':R/'before/compressor/src/compressor.rs',
       'first':R/'round1/source/compressor/src/compressor.rs'}
paths.update({name:R/'experiments/compressor-table-safe'/name/'compressor.rs' for name in ['ln','exp','both']})
records={}
for name,path in paths.items():
    original=path.read_text();source=original.replace('//!','//')
    source+='\nimpl Compressor { pub fn diagnostic_reduction(&self)->f64 { self.state.reduction_db } }\n'
    (D/(name+'.rs')).write_text(source)
    records[name]={'source':path.relative_to(R).as_posix(),'original_sha256':hashlib.sha256(original.encode()).hexdigest(),'copied_sha256':hashlib.sha256(source.encode()).hexdigest()}
mode=(R/'before/compressor/src/float_mode.rs').read_text().replace('//!','//')
mode+='''
pub fn choose_flush(enabled:bool)->FloatMode {
 let previous=read();write((previous & !0x8040) | if enabled {0x8040}else{0});
 FloatMode {previous,_thread:std::marker::PhantomData}
}
'''
(D/'float_mode.rs').write_text(mode)
flags=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
subprocess.run(['taskset','-c','18','rustc',*flags,str(D/'main.rs'),'-o',str(D/'run')],check=True)
records['harness']={'sha256':hashlib.sha256((D/'main.rs').read_bytes()).hexdigest(),'flags':flags,'binary_sha256':hashlib.sha256((D/'run').read_bytes()).hexdigest(),'boundary_input_sha256':hashlib.sha256((D/'negative-native-over.csv').read_bytes()).hexdigest()}
(D/'manifest.json').write_text(json.dumps(records,indent=2))
with (D/'boundary.csv').open('w') as output:
    subprocess.run(['taskset','-c','18',str(D/'run')],stdout=output,check=True)
