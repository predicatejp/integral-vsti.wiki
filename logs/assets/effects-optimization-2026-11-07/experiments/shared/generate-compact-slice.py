from pathlib import Path
import hashlib,json,difflib
here=Path(__file__).resolve().parent
root=here.parents[1]
old='''        if values[..34] == self.state.parameters[..34] {
            if effect_changed {
                self.state.parameters = values;
            }
            return effect_changed;
        }
'''
new=old.replace('self.state.parameters = values;', 'self.state.parameters[34..].copy_from_slice(&values[34..]);')
master_old='''            if values[..13] == self.state.parameters[..13]
                && values[14..34] == self.state.parameters[14..34]
            {
                self.state.parameters = values;
                return true;
            }
'''
master_new=master_old.replace('self.state.parameters = values;', 'self.state.parameters[13] = values[13];\n                self.state.parameters[34..].copy_from_slice(&values[34..]);')
records=[]
for fx in ['delay','reverb','chorus','flanger','phaser','eq','compressor','limiter']:
 source=here/'compact-master'/fx/'synth.rs';before=source.read_text()
 assert before.count(old)==1 and before.count(master_old)==1
 after=before.replace(old,new,1).replace(master_old,master_new,1)
 assert after.replace(new,old,1).replace(master_new,master_old,1)==before
 assert after.count('self.state.parameters = values;')==1
 target=here/'compact-slice'/fx/'synth.rs';target.parent.mkdir(parents=True,exist_ok=True);target.write_text(after)
 first=root/'round1/source'/fx/'src/synth.rs'
 records.append({'effect':fx,'first_source':str(first.relative_to(root)),'first_sha256':hashlib.sha256(first.read_bytes()).hexdigest(),'source':str(source.relative_to(root)),'source_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'target':str(target.relative_to(root)),'target_sha256':hashlib.sha256(target.read_bytes()).hexdigest(),'diff':''.join(difflib.unified_diff(before.splitlines(True),after.splitlines(True),fromfile='compact-master/'+fx+'/synth.rs',tofile='compact-slice/'+fx+'/synth.rs'))})
(here/'compact-slice-generation.json').write_text(json.dumps(records,indent=2)+'\n')
print('compact-slice: 8 source files; two fast-path copies narrowed per file; final full copy preserved')
