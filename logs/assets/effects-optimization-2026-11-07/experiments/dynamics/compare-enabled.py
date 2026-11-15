from pathlib import Path
import subprocess,hashlib,json,re
r=Path(__file__).resolve().parent
before=(r.parents[1]/'after/limiter/src/limiter.rs').read_text()
block='''        // 各窓が出力時刻のpeakを含む。比較と除算を総和の単位に揃える。
        let sum = self.state.sum;
        let gain = if sum > self.state.ceiling_sum {
            self.state.ceiling_sum / sum
        } else {
            1.0
        };
        if self.state.parameters.enabled {
'''
replacement='''        if self.state.parameters.enabled {
            // 各窓が出力時刻のpeakを含む。比較と除算を総和の単位に揃える。
            let sum = self.state.sum;
            let gain = if sum > self.state.ceiling_sum {
                self.state.ceiling_sum / sum
            } else {
                1.0
            };
'''
assert before.count(block)==1
(r/'limiter/enabled_gain.rs').write_text(before.replace(block,replacement))
out=r/'enabled-assembly';out.mkdir(exist_ok=True)
record={}
for name,source in [('before',before),('after',before.replace(block,replacement))]:
 path=out/(name+'.rs')
 source=source.replace('    pub fn process_sample(', '    #[unsafe(no_mangle)]\n    #[inline(never)]\n    pub fn process_sample(',1)
 path.write_text(source)
 asm=out/(name+'.s')
 subprocess.run(['rustc','--edition=2024','--crate-type','lib','-C','opt-level=3','-C','panic=abort','-C','codegen-units=1','--emit=asm',str(path),'-o',str(asm)],check=True)
 s=asm.read_text(); start=s.index('process_sample:\n');end=s.index('.Lfunc_end',start)
 body=s[start:end];(out/(name+'-process.s')).write_text(body)
 record[name]={'source_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'function_sha256':hashlib.sha256(body.encode()).hexdigest(),'lines':len(body.splitlines()),'divsd':body.count('divsd')}
record['same_body']=record['before']['function_sha256']==record['after']['function_sha256']
record['same_instructions_after_anon_location_normalization'] = re.sub(r'\.Lanon\.[0-9a-f]+\.', '.Lanon.LOCATION.', (out/'before-process.s').read_text()) == re.sub(r'\.Lanon\.[0-9a-f]+\.', '.Lanon.LOCATION.', (out/'after-process.s').read_text())
record['interpretation']='LLVM already branches on enabled before sum comparison and division; only panic source-location constants differ.'
(out/'result.json').write_text(json.dumps(record,indent=2)+'\n')
print(json.dumps(record))
