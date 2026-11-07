from pathlib import Path
import argparse,hashlib,json,re,subprocess
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
FLAGS=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
CASES={
 'limiter':['off/sine-mono','on/sine-mono','off/saw-chords','on/saw-chords','on/slow-pad','on/idle-pad','fx/auto-ceiling','fx/auto-input-gain'],
 'compressor':['off/sine-mono','on/sine-mono','off/saw-chords','on/saw-chords','on/slow-pad','on/idle-pad','fx/auto-threshold','fx/auto-makeup','fx/auto-mix']}
def rel(p):return p.relative_to(ROOT).as_posix()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 parser=argparse.ArgumentParser();parser.add_argument('--build',action='store_true');args=parser.parse_args()
 comp=ROOT/'round1/source/compressor/src/compressor.rs';text=comp.read_text()
 old='''        let gain = (-self.state.reduction_db * (std::f64::consts::LOG2_10 / 20.0)).exp2()
            * self.state.makeup_gain;'''
 new='''        let reduction_gain = if self.state.reduction_db == 0.0 {
            1.0
        } else {
            (-self.state.reduction_db * (std::f64::consts::LOG2_10 / 20.0)).exp2()
        };
        let gain = reduction_gain * self.state.makeup_gain;'''
 assert text.count(old)==1
 (HERE/'compressor-zero.rs').write_text(text.replace(old,new,1))
 sources={'compressor':HERE/'compressor-zero.rs','limiter':HERE.parent/'limiter-u32/limiter.rs'}
 cases=[];records=[]
 for fx,names in CASES.items():
  first=ROOT/f'round1/standard-after/standard-{fx}.rs';s=first.read_text();expected=ROOT/f'round1/source/{fx}/src/{fx}.rs'
  needle='#[path = '+json.dumps(str(expected))+']';assert s.count(needle)==1
  replacement='#[path = '+json.dumps(str(sources[fx]))+']'
  candidate=s.replace(needle,replacement,1);assert candidate.replace(replacement,needle,1)==s
  directory=HERE/'binaries';directory.mkdir(exist_ok=True)
  rust=directory/f'standard-{fx}.rs';rust.write_text(candidate);binary=rust.with_suffix('')
  records.append({'effect':fx,'first_source_sha256':sha(expected),'candidate_source':rel(sources[fx]),'candidate_source_sha256':sha(sources[fx]),'generated_source':rel(rust),'generated_sha256':sha(rust),'binary':rel(binary)})
  if args.build:subprocess.run(['rustc',*FLAGS,str(rust),'-o',str(binary)],check=True)
  for reference,base in [('first','standard-after'),('draft','standard-before')]:
   for name in names:
    command=[48000,256,4,name,'{burn}']
    cases.append({'name':f'{fx}/{reference}/{name}','effect':fx,'reference':reference,'original_case':name,
                  'before':{'binary':f'round1/{base}/standard-{fx}','args':command},
                  'after':{'binary':rel(binary),'args':command}})
 plan={'purpose':'Limiter u32 timestamp / Compressor zero-reduction shortcut focused comparison; first and original draft references are separate pairs.','blocks':10,'burn_in_ms':100,'cooldown_seconds':5,'seed':2026110712,'cpu':6,'cases':cases}
 assert len(cases)==34
 (HERE/'plan.json').write_text(json.dumps(plan,indent=2)+'\n')
 record={'generator_sha256':sha(Path(__file__)),'plan_sha256':sha(HERE/'plan.json'),'flags':FLAGS,'sources':records,'compiled':args.build}
 if args.build:record['binary_sha256']={c[side]['binary']:sha(ROOT/c[side]['binary'])for c in cases for side in ['before','after']}
 (HERE/'manifest.json').write_text(json.dumps(record,indent=2)+'\n');print(json.dumps({'pairs':len(cases),'compiled':args.build}))
if __name__=='__main__':main()
