import argparse,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--source',type=Path,required=True);p.add_argument('--harness',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
final=(a.source/'src/synth.rs').read_text();condition='''        if clipper_changed && !self.state.started {
            self.state.processing = self.state.distortion.clipper;
            self.reset_distortion();
        }''';nested='''        if clipper_changed {
            if !self.state.started {
                self.state.processing = self.state.distortion.clipper;
                self.reset_distortion();
            }
        }''';assert condition in final
results={}
with tempfile.TemporaryDirectory(prefix='state-codegen-')as temp:
 t=Path(temp);shutil.copytree(a.source/'src',t/'src');(t/'benchmarks').mkdir();shutil.copyfile(a.harness,t/'benchmarks/standard.rs')
 for name,source in [('measured',final.replace(condition,nested)),('final',final)]:
  (t/'src/synth.rs').write_text(source)
  subprocess.run(['rustc','--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16','benchmarks/standard.rs','-o','standard'],cwd=t,check=True)
  subprocess.run(['objcopy','--dump-section','.text='+str(t/(name+'.text')),str(t/'standard')],check=True)
  results[name]={'text_bytes':(t/(name+'.text')).stat().st_size,'text_sha256':hashlib.sha256((t/(name+'.text')).read_bytes()).hexdigest(),'binary_sha256':hashlib.sha256((t/'standard').read_bytes()).hexdigest()}
 results['text_identical']=(t/'measured.text').read_bytes()==(t/'final.text').read_bytes()
a.output.write_text(json.dumps(results,indent=2)+'\n');assert results['text_identical'];print(json.dumps(results))
