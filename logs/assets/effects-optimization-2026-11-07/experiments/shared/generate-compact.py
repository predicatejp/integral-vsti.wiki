from pathlib import Path
import hashlib,json
root=Path(__file__).resolve().parent
first='''        let source_changed = values[..34] != self.state.parameters[..34];
        let effect_changed = values[34..] != self.state.parameters[34..];
        if !source_changed && !effect_changed {
            return false;
        }
'''
short='''        let effect_changed = values[34..] != self.state.parameters[34..];
'''
old='''        // 共通エフェクトを適用し、音源設定が同じならVoiceへの配送を省く。
        if !source_changed {
            self.state.parameters = values;
            return true;
        }
'''
new='''        // 共通エフェクトを適用し、音源設定が同じならVoiceへの配送を省く。
        if values[..34] == self.state.parameters[..34] {
            if effect_changed {
                self.state.parameters = values;
            }
            return effect_changed;
        }
'''
records=[]
for fx in ['delay','reverb','chorus','flanger','phaser','eq','compressor','limiter']:
 base=root/'verified-split'/fx/'synth.rs';source=base.read_text()
 assert source.count(first)==1 and source.count(old)==1
 compact=source.replace(first,short,1).replace(old,new,1)
 assert 'source_changed' not in compact
 comparison='&& values[14..] == self.state.parameters[14..]'
 assert compact.count(comparison)==1
 master=compact.replace(comparison,'&& values[14..34] == self.state.parameters[14..34]',1)
 for name,result in [('compact',compact),('compact-master',master)]:
  path=root/name/fx/'synth.rs';path.parent.mkdir(parents=True,exist_ok=True);path.write_text(result)
  records.append({'candidate':name,'effect':fx,'source':str(base.relative_to(root)),'source_sha256':hashlib.sha256(base.read_bytes()).hexdigest(),'output':str(path.relative_to(root)),'output_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'line_difference':len(result.splitlines())-len(source.splitlines())})
(root/'compact-generation.json').write_text(json.dumps(records,indent=2)+'\n')
print('generated 16 source files; each has exactly the requested routing changes')
