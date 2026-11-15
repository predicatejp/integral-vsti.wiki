from pathlib import Path
import hashlib,json,re,subprocess,sys
r=Path('<experiment>');source=r/'miri-parameter-mask/src/main.rs';p=r/'snapshots/c36-miri-selectors/src/parameters.rs';old=source.read_text().split('mod automation_mask16',1)[1];new=p.read_text()
def method(s,name):
 start=s.index('pub fn '+name+'(');a=s.index('{',start);depth=1;i=a+1
 while depth:
  depth+=(s[i]=='{')-(s[i]=='}');i+=1
 return s[start:i]
checks={}
for name in ['new','contains','any']:
 a=method(old,name);b=method(new,name);assert a==b,name
 checks[name]={'exact_text_match':True,'sha256':hashlib.sha256(a.encode()).hexdigest()}
result=dict(validated_source_commit='105421e29fd8b312b0c476fbb6bdd167249c60fe',final_commit='e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80',old_probe=str(source.relative_to(r)),probe_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),final_file=str(p.relative_to(r)),final_file_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),methods=checks,validation_log='results/parameter-mask-miri.log',historical_success_record='automation-notes.md:131',note='C36 adds a safe words() accessor returning the [u64;3] value; tested SIMD new/contains/any bodies are byte-for-byte unchanged.')
scope=['src/oscillator.rs','src/oscillator','src/voice.rs','src/envelope.rs','src/filter.rs','src/volume.rs']
subprocess.run(['git','-C',str(r/'snapshots/c36-miri-selectors'),'diff','--exit-code','b6398c2377c4296eb0aa045a7efee425f1efe51b','HEAD','--',*scope],check=True)
result['c32_to_c36_identical_dsp_scope']=scope
public='94aa1ab3cb7e8263e5b4f9422c38e535a8016528'
public_tree=subprocess.check_output(['git','-C',str(Path(sys.argv[1]).resolve()),'rev-parse',public+':src'],text=True).strip()
measured_tree=subprocess.check_output(['git','-C',str(r/'snapshots/c36-miri-selectors'),'rev-parse','HEAD:src'],text=True).strip()
assert public_tree==measured_tree
result['public_commit']=public
result['public_and_c36_source_tree']=public_tree

(r/'results/miri-mask-c36-source-audit.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(checks))
