from pathlib import Path
import argparse,subprocess,shutil,json,hashlib,os
p=argparse.ArgumentParser();p.add_argument('--before',type=Path,required=True);p.add_argument('--after',type=Path,required=True);p.add_argument('--output',type=Path,required=True);p.add_argument('--cpu',type=int);a=p.parse_args();a.output.mkdir(parents=True,exist_ok=True)
if a.cpu is not None:os.sched_setaffinity(0,{a.cpu})
modules={'synth':('Synthesizer','SynthesizerState'),'voice':('Voice','VoiceState'),'oscillator':('Oscillator','OscillatorState'),'envelope':('Envelope','EnvelopeState'),'filter':('Filter','FilterState'),'distortion':('Distortion','DistortionState')};rows={}
for side in ['before','after']:
 tree=getattr(a,side).resolve();d=a.output/side;shutil.copytree(tree/'src',d/'src');(d/'benchmarks').mkdir();head=(tree/'benchmarks/standard.rs').read_text().split('fn main() {')[0]
 for module,(component,state) in modules.items():
  file=d/'src'/f'{module}.rs'
  with file.open('a') as f:f.write(f'\npub fn measure_state_size() -> (usize,usize,usize) {{ (std::mem::size_of::<{component}>(),std::mem::size_of::<{state}>(),std::mem::align_of::<{state}>()) }}\n')
 body='fn main() {\n'+''.join('println!("'+module+',{:?}",'+module+'::measure_state_size());\n'for module in modules)+'}'
 (d/'benchmarks/sizes.rs').write_text(head+body);binary=d/'sizes';subprocess.run(['rustc','--edition=2024','-A','warnings','-C','opt-level=3',str(d/'benchmarks/sizes.rs'),'-o',str(binary)],check=True)
 values={}
 for line in subprocess.check_output([str(binary)],text=True).splitlines():
  name,rest=line.split(',',1);nums=[int(n.strip())for n in rest.strip('()').split(',')];values[name]=dict(component_bytes=nums[0],state_bytes=nums[1],state_alignment=nums[2])
 rows[side]={'commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=tree,text=True).strip(),'components':values}
 print(side,values,flush=True)
(a.output/'state-sizes.json').write_text(json.dumps(rows,indent=2)+'\n')
