#!/usr/bin/env python3
"""Build published Rust sources and run their non-timing checks after extraction."""
from pathlib import Path
import argparse,hashlib,json,os,subprocess,sys,tempfile,math
ROOT=Path(__file__).resolve().parents[1]
FLAGS=['--edition=2024','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
SOURCES=['snapshots/initial','truepeak','compressor-followup','stereo-link','inverse-limiter','truepeak-matched','precision-buffer']
def main():
 parser=argparse.ArgumentParser();parser.add_argument('--rustc',default='rustc');parser.add_argument('--reference',type=Path);parser.add_argument('--output',type=Path,default=ROOT/'results/reproduction-validation.json');args=parser.parse_args();records={'compiler':subprocess.check_output([args.rustc,'--version','--verbose'],text=True),'builds':[],'tests':[],'audio':[]}
 subprocess.run([sys.executable,str(ROOT/'precision-buffer/prepare_sources.py')],cwd=ROOT,check=True)
 for folder in SOURCES:
  source=ROOT/folder/'main.rs';binary=ROOT/folder/'dynamics-bench';subprocess.run([args.rustc,*FLAGS,str(source),'-o',str(binary)],cwd=ROOT,check=True);records['builds'].append({'source':str(source.relative_to(ROOT)),'binary_sha256':hashlib.sha256(binary.read_bytes()).hexdigest()})
  if folder!='precision-buffer':
   tests=ROOT/folder/'dynamics-tests';subprocess.run([args.rustc,'--edition=2024','--test','-C','opt-level=3',str(source),'-o',str(tests)],cwd=ROOT,check=True);run=subprocess.run([str(tests)],cwd=ROOT,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,check=True);records['tests'].append({'source':str(source.relative_to(ROOT)),'output':run.stdout})
 # The first analysis script retains its original prototype path.
 (ROOT/'prototype').mkdir(exist_ok=True);(ROOT/'prototype/dynamics-bench').write_bytes((ROOT/'snapshots/initial/dynamics-bench').read_bytes());(ROOT/'prototype/dynamics-bench').chmod(0o755)
 check=json.loads(subprocess.check_output([str(ROOT/'precision-buffer/dynamics-bench'),'check'],cwd=ROOT,text=True));records['state_checks']=check
 if args.reference:
  methods=[('snapshots/initial','comp.peaklog.max.fixture'),('snapshots/initial','limit.box.max.5.fixture'),('truepeak','tp.itu.max.5.fixture'),('compressor-followup','comp.decoupled.max.matched.fixture'),('stereo-link','comp.rmsiir.after.fixture'),('inverse-limiter','limit.invbox.max.5.fixture'),('truepeak-matched','tp.itu.max.5.fixture')]
  with tempfile.TemporaryDirectory(dir=ROOT)as d:
   import struct
   d=Path(d);x=b''.join(struct.pack('<dd',math.sin(n*.123)*1.1,math.cos(n*.179)*.9)for n in range(4096));(d/'input').write_bytes(x)
   for folder,case in methods:
    hashes=[]
    for side,base in [('reference',args.reference),('extracted',ROOT)]:
     cmd=[str(base/folder/'dynamics-bench'),'render',case,'48000',str(d/'input'),str(d/(side+'-audio')),str(d/(side+'-gain'))];subprocess.run(cmd,cwd=ROOT,check=True,stdout=subprocess.DEVNULL);hashes.append(tuple(hashlib.sha256((d/(side+'-'+name)).read_bytes()).hexdigest()for name in ['audio','gain']))
    assert hashes[0]==hashes[1];records['audio'].append({'folder':folder,'case':case,'frames':4096,'reference_bits_equal':True,'audio_sha256':hashes[0][0],'gain_sha256':hashes[0][1]})
   for policy in ['f64','f32','mixed']:
    for method in ['decoupled','rmsafter','box','invbox']:
     hashes=[]
     for side,base in [('reference',args.reference),('extracted',ROOT)]:
      cmd=[str(base/'precision-buffer/dynamics-bench'),'render',policy,method,'48000',str(d/'input'),str(d/(side+'-audio')),str(d/(side+'-gain')),'-18,4,6,10,100,-1,6,0'];subprocess.run(cmd,cwd=ROOT,check=True,stdout=subprocess.DEVNULL);hashes.append(tuple(hashlib.sha256((d/(side+'-'+name)).read_bytes()).hexdigest()for name in ['audio','gain']))
     assert hashes[0]==hashes[1];records['audio'].append({'folder':'precision-buffer','policy':policy,'case':method,'frames':4096,'reference_bits_equal':True,'audio_sha256':hashes[0][0],'gain_sha256':hashes[0][1]})
 args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(records,indent=2)+'\n');print(json.dumps({'builds':len(records['builds']),'unit_suites':len(records['tests']),'state_checks':len(check['cases']),'audio_checks':len(records['audio'])}))
if __name__=='__main__':main()
