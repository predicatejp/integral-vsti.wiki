import argparse,json,re,shutil,subprocess,tempfile
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--before',type=Path,required=True);p.add_argument('--after',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args();a.output.mkdir(parents=True,exist_ok=True);all={}
probe=Path(__file__).with_name('sort-mask-probe-template.rs').read_text()
with tempfile.TemporaryDirectory(prefix='sort-mask-asm-')as temp:
 d=Path(temp)
 for target in ['linux','windows']:
  all[target]={}
  for side,tree in [('before',a.before.resolve()),('after',a.after.resolve())]:
   binary=d/(target+'-'+side)
   command=['rustc','--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort']
   if target=='linux':command+=['-C','codegen-units=16',str(tree/'benchmarks/standard.rs')]
   else:
    source=d/'probe.rs';source.write_text(probe.replace('DISTORTION_PATH',str(tree/'src/distortion.rs')));command+=['--crate-name','sort_mask_probe','--crate-type=lib','--target','x86_64-pc-windows-msvc','--emit=obj',str(source)]
   subprocess.run(command+['-o',str(binary)],check=True)
   text=subprocess.check_output(['objdump','-d','-C','--no-show-raw-insn',str(binary)],text=True);funcs={};name=None;lines=[]
   for line in text.splitlines()+['0 <end>:']:
    m=re.match(r'^[0-9a-f]+ <(.+)>:$',line)
    if m:
     if name and 'distortion::Distortion'in name and'process_adaa_'in name:
      body='\n'.join(lines);kind='soft'if'::<true>'in name else'hard';unit='samples'if'process_adaa_samples'in name else'sample';key=kind+'-'+unit
      ins=[re.split(r'\t',x)[-1].strip().split()[0]for x in lines if re.match(r'^\s*[0-9a-f]+:',x)and re.split(r'\t',x)[-1].strip()]
      funcs[key]={'instructions':len(ins),'conditional_jumps':sum(x.startswith('j')and x not in ['jmp','jmpq']for x in ins),'calls':sum(x.startswith('call')for x in ins),'conditional_moves':sum(x.startswith('cmov')for x in ins)};(a.output/f'{target}-{side}-{key}.asm').write_text(body+'\n')
     name=m.group(1);lines=[]
    else:lines.append(line)
   all[target][side]=funcs
(a.output/'assembly.json').write_text(json.dumps(all,indent=2)+'\n');print(json.dumps(all,indent=2))
