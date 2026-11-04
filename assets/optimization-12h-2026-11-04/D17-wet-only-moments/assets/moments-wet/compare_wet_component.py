import argparse,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--before',type=Path,required=True);p.add_argument('--after',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args();a.output.mkdir(parents=True,exist_ok=True)
with tempfile.TemporaryDirectory(prefix='wet-component-')as tmp:
 d=Path(tmp)
 for side,tree in [('before',a.before),('after',a.after)]:
  shutil.copytree(tree/'src/distortion',d/side/'distortion');text=(tree/'src/distortion.rs').read_text()
  text+='\nimpl Distortion {pub fn state_bits(&self)->[u64;8]{std::array::from_fn(|i|{if i<4{self.state.input[i/2][i%2]}else{self.state.integral[(i-4)/2][i%2]}}.to_bits())}'
  text+='pub fn validity(&self)->[bool;2]{'+('self.state.integral_valid'if side=='after'else'[true;2]')+'}}\n';(d/side/'distortion.rs').write_text(text)
 main=Path(__file__).with_name('wet-component-main.rs').read_text();source='#![allow(dead_code)]\n#[path="'+str(a.before.resolve()/'src/float_mode.rs')+'"]mod float_mode;\n#[path="before/distortion.rs"]mod before;\n#[path="after/distortion.rs"]mod after;\n'+main;(d/'main.rs').write_text(source)
 subprocess.run(['rustc','--edition=2024','-A','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(d/'main.rs'),'-o',str(d/'run')],check=True)
 result=subprocess.check_output([str(d/'run')],text=True);(a.output/'accuracy.log').write_text(result);print(result,end='')
 meta={'before_commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=a.before,text=True).strip(),'after_commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=a.after,text=True).strip(),'main_sha256':hashlib.sha256(main.encode()).hexdigest(),'binary_sha256':hashlib.sha256((d/'run').read_bytes()).hexdigest(),'result':result.strip()};(a.output/'accuracy.json').write_text(json.dumps(meta,indent=2)+'\n')
