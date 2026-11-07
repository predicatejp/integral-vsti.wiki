from pathlib import Path
import subprocess,json,re,hashlib
R=Path(__file__).resolve().parent;O=R/'assembly';O.mkdir(exist_ok=True)
rows=[]
for name in ['reverb-reference','reverb-ring-f64','reverb-ring-eager','reverb-ring-nonempty','eq-gain-exp2','eq-v2','eq-canonical']:
    b=R/'build'/name/'run'
    if not b.exists():continue
    listing=subprocess.check_output(['nm','-S',str(b)],text=True).splitlines()
    line=next((x for x in listing if 'candidate' in x and 'Effect6sample' in x),None)
    if line is None:continue
    a,size,typ,symbol=line.split();raw=subprocess.check_output(['objdump','-d','--no-show-raw-insn','--disassemble='+symbol,str(b)],text=True).replace(str(b),name)
    (O/(name+'.txt')).write_text(raw)
    operations=re.findall(r'^\s*[0-9a-f]+:\s+(\S+)',raw,re.M)
    rows.append(dict(variant=name,binary_sha256=hashlib.sha256(b.read_bytes()).hexdigest(),function_bytes=int(size,16),instructions=len(operations),conditional_jumps=sum(x.startswith('j') and x!='jmp' for x in operations),pushes=operations.count('push'),stack_references=len(re.findall(r'\(%rsp\)',raw))))
(R/'assembly-summary.json').write_text(json.dumps(rows,indent=2));print(json.dumps(rows,indent=2))
