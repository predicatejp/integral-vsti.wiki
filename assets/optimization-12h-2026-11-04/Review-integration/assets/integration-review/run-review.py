#!/usr/bin/env python3
"""Reproduce the integration review against a selected source checkout and native VST3 library."""
import argparse,hashlib,json,os,subprocess,tempfile
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--source',type=Path,required=True);p.add_argument('--library',type=Path,required=True);p.add_argument('--output',type=Path,required=True);p.add_argument('--cpu',type=int);a=p.parse_args()
if a.cpu is not None:os.sched_setaffinity(0,{a.cpu})
a.source=a.source.resolve();a.library=a.library.resolve();a.output.mkdir(parents=True,exist_ok=True);here=Path(__file__).resolve().parent
standard=(a.source/'benchmarks/standard.rs').read_text();metadata={'commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=a.source,text=True).strip(),'library_sha256':hashlib.sha256(a.library.read_bytes()).hexdigest(),'rustc':subprocess.check_output(['rustc','-Vv'],text=True),'fixtures':{}}
with tempfile.TemporaryDirectory(prefix='vsti-review-')as temp:
 for kind in ['dsp','abi']:
  if kind=='dsp':source=standard.split('fn main() {')[0]+(here/'dsp-main.rs').read_text()
  else:source=standard.split('struct PlaybackState {')[0]+(here/'vst-playback.rs').read_text()+(here/'abi-main.rs').read_text()
  source=source.replace('../src/',str(a.source/'src')+'/');file=Path(temp)/(kind+'.rs');file.write_text(source);binary=Path(temp)/kind
  command=['rustc','--edition=2024','-A','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
  if kind=='dsp':command+=['--cfg','test']
  subprocess.run(command+[str(file),'-o',str(binary)],check=True)
  env=os.environ.copy();env['SAMPLE_VSTI_BENCH_LIB']=str(a.library)
  result=subprocess.check_output([str(binary)],text=True,env=env);(a.output/(kind+'.log')).write_text(result);print(result,end='')
  metadata['fixtures'][kind]={'sha256':hashlib.sha256(source.encode()).hexdigest(),'binary_sha256':hashlib.sha256(binary.read_bytes()).hexdigest()}
(a.output/'metadata.json').write_text(json.dumps(metadata,indent=2)+'\n')
