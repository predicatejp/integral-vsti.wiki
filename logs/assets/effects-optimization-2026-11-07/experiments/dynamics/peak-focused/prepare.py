from pathlib import Path
import argparse,hashlib,json,subprocess
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
FLAGS=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
NAMES=['off/sine-mono','on/sine-mono','off/saw-chords','on/saw-chords','on/slow-pad','on/idle-pad','fx/auto-threshold','fx/auto-makeup','fx/auto-mix']
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def rel(p):return p.relative_to(ROOT).as_posix()
def main():
 p=argparse.ArgumentParser();p.add_argument('--build',action='store_true');args=p.parse_args()
 expected=ROOT/'round1/source/compressor/src/compressor.rs'
 first=ROOT/'round1/standard-after/standard-compressor.rs';base=first.read_text()
 needle='#[path = '+json.dumps(str(expected))+']';assert base.count(needle)==1
 insertion='        self.state.reduction_db = target + coefficient * (self.state.reduction_db - target);\n'
 replacement=insertion+'        if peak == 0.0 {\n            return input;\n        }\n'
 sources={'peak-zero':expected,'both':HERE.parent/'focused/compressor-zero.rs'}
 cases=[];records=[]
 for variant,source in sources.items():
  s=source.read_text();assert s.count(insertion)==1
  directory=HERE/variant;directory.mkdir(exist_ok=True)
  fx=directory/'compressor.rs';fx.write_text(s.replace(insertion,replacement,1))
  rs=directory/'standard-compressor.rs';rs.write_text(base.replace(needle,'#[path = '+json.dumps(str(fx))+']',1));binary=rs.with_suffix('')
  if args.build:subprocess.run(['rustc',*FLAGS,str(rs),'-o',str(binary)],check=True)
  records.append({'variant':variant,'source_base':rel(source),'source_base_sha256':sha(source),'source':rel(fx),'source_sha256':sha(fx),'generated':rel(rs),'generated_sha256':sha(rs),'binary':rel(binary)})
  for name in NAMES:
   arguments=[48000,256,4,name,'{burn}']
   cases.append({'name':f'{variant}/{name}','effect':'compressor','variant':variant,'original_case':name,'before':{'binary':'round1/standard-after/standard-compressor','args':arguments},'after':{'binary':rel(binary),'args':arguments}})
 plan={'purpose':'Independent peak-zero shortcut and combination with zero-reduction exp2 shortcut, versus first Compressor.','blocks':10,'burn_in_ms':100,'cooldown_seconds':5,'seed':2026110713,'cpu':6,'cases':cases}
 assert len(cases)==18
 (HERE/'plan.json').write_text(json.dumps(plan,indent=2)+'\n')
 manifest={'generator_sha256':sha(Path(__file__)),'plan_sha256':sha(HERE/'plan.json'),'flags':FLAGS,'sources':records,'compiled':args.build}
 if args.build:manifest['binary_sha256']={c[side]['binary']:sha(ROOT/c[side]['binary'])for c in cases for side in ['before','after']}
 (HERE/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
 print(json.dumps({'pairs':len(cases),'compiled':args.build}))
if __name__=='__main__':main()
