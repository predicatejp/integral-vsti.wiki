import argparse,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--before',type=Path,required=True);p.add_argument('--after',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args();a.output.mkdir(parents=True,exist_ok=True)
main=Path(__file__).with_name('requested-state-main.rs').read_text();results={}
with tempfile.TemporaryDirectory(prefix='requested-state-')as tmp:
 d=Path(tmp)
 for side,tree in [('before',a.before),('after',a.after)]:
  dest=d/side;shutil.copytree(tree/'src',dest/'src');(dest/'benchmarks').mkdir();f=dest/'src/synth.rs';text=f.read_text();guard='assert_eq!(self.state.requested_processing,self.state.distortion.clipper);'if 'requested_processing:'in text else''
  text+='\nimpl Synthesizer {pub fn review_snapshot(&self)->[u64;12]{'+guard+'let s=&self.state;[s.processing as u64,s.distortion.clipper as u64,s.transition as u64,s.started as u64,s.previous_dry[0].to_bits(),s.previous_dry[1].to_bits(),s.used_voices as u64,s.next_oscillator_id as u64,s.polyphony as u64,s.master_gain.to_bits(),s.distortion.gain.to_bits(),s.distortion.mix.to_bits()]}}\n';f.write_text(text)
  source=(tree/'benchmarks/standard.rs').read_text().split('fn main() {')[0]+main;(dest/'benchmarks/main.rs').write_text(source)
  subprocess.run(['rustc','--edition=2024','-A','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(dest/'benchmarks/main.rs'),'-o',str(dest/'run')],check=True)
  result=subprocess.check_output([str(dest/'run'),str(dest/'trace.bin')],text=True);print(side,result.strip());results[side]={'summary':result.strip(),'commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=tree,text=True).strip(),'binary_sha256':hashlib.sha256((dest/'run').read_bytes()).hexdigest(),'trace_sha256':hashlib.sha256((dest/'trace.bin').read_bytes()).hexdigest(),'trace_bytes':(dest/'trace.bin').stat().st_size}
 with (d/'before/trace.bin').open('rb')as f,(d/'after/trace.bin').open('rb')as g:
  while True:
   b=f.read(1024*1024);c=g.read(1024*1024);assert b==c,'audio or state mismatch'
   if not b:break
 results['bit_identical']=True;results['main_sha256']=hashlib.sha256(main.encode()).hexdigest()
(a.output/'transition.json').write_text(json.dumps(results,indent=2)+'\n')
