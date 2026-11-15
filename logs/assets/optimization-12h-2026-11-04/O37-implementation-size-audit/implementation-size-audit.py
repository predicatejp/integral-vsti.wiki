"""Compare committed implementation size and native DSP layouts without editing the checkout.
Usage: python audit_implementation_size.py REPOSITORY BEFORE AFTER OUTPUT_DIRECTORY
Run on a build CPU. A temporary source copy is removed automatically.
"""
from pathlib import Path
import collections,json,re,subprocess,sys,tarfile,tempfile
repo=Path(sys.argv[1]);before=sys.argv[2];after=sys.argv[3];out=Path(sys.argv[4]);out.mkdir(parents=True,exist_ok=True)
def git(*args):return subprocess.check_output(['git',*args],cwd=repo,text=True)
refs={k:git('rev-parse',r).strip()for k,r in [('before',before),('after',after)]}
def masked_rust(text):
 """Blank comments/literals, preserving byte positions and line breaks."""
 s=list(text);i=0;n=len(s)
 def blank(a,b):
  for p in range(a,b):
   if s[p]!='\n':s[p]=' '
 while i<n:
  if text.startswith('//',i):
   end=text.find('\n',i);end=n if end<0 else end;blank(i,end);i=end
  elif text.startswith('/*',i):
   a=i;i+=2;depth=1
   while i<n and depth:
    if text.startswith('/*',i):depth+=1;i+=2
    elif text.startswith('*/',i):depth-=1;i+=2
    else:i+=1
   blank(a,i)
  elif text[i]=='"':
   a=i;i+=1
   while i<n:
    if text[i]=='\\':i+=2
    elif text[i]=='"':i+=1;break
    else:i+=1
   blank(a,min(i,n))
  elif text[i]=='r' and (m:=re.match(r'r(#+)"',text[i:])):
   a=i;closing='"'+m[1];end=text.find(closing,i+len(m[0]));i=n if end<0 else end+len(closing);blank(a,i)
  elif text[i]=="'" and (m:=re.match(r"'(?:\\(?:u\{[0-9a-fA-F]+\}|x[0-9a-fA-F]{2}|.)|[^'\\\n])'",text[i:])):
   end=i+len(m[0]);blank(i,end);i=end
  else:i+=1
 return ''.join(s)
def closing(code,start,op,cl):
 depth=0
 for i in range(start,len(code)):
  if code[i]==op:depth+=1
  elif code[i]==cl:
   depth-=1
   if depth==0:return i+1
 raise ValueError('unclosed item')
def test_lines(path,text):
 if path=='src/tests.rs' or path.startswith('tests/'):return set(range(1,len(text.splitlines())+1))
 code=masked_rust(text);lines=set()
 for match in re.finditer(r'#\[cfg\(test\)\]',code):
  start=match.start();at=match.end()
  while True:
   while at<len(code) and code[at].isspace():at+=1
   if code.startswith('#[',at):at=closing(code,at+1,'[',']')
   else:break
  body=re.search(r'[;{]',code[at:]);assert body,(path,at)
  pos=at+body.start();end=pos+1 if code[pos]==';'else closing(code,pos,'{','}')
  lines.update(range(text.count('\n',0,start)+1,text.count('\n',0,end-1)+2))
 for match in re.finditer(r'#\[cfg_attr\(test,[^\n]+\]\s*',code):lines.add(text.count('\n',0,match.start())+1)
 return lines
def category(path,line,tests):
 if Path(path).name=='README.md':return 'README'
 if path.startswith('benchmarks/'):return 'standard_benchmark'
 if path.startswith('tests/')or path=='src/tests.rs':return 'regression_test'
 if path.startswith('src/'):
  return 'regression_test'if line in tests else 'product_code'
 return 'other'
changes=git('diff','--numstat','--no-renames',before,after).splitlines();totals=collections.defaultdict(lambda:{'added':0,'deleted':0});files=[];texts={}
for line in changes:
 added,deleted,path=line.split('\t',2);item={'path':path,'added':int(added),'deleted':int(deleted),'categories':{}}
 for side,ref in refs.items():
  try:texts[side,path]=git('show',f'{ref}:{path}')
  except subprocess.CalledProcessError:texts[side,path]=''
  tests=test_lines(path,texts[side,path])if path.endswith('.rs')else set();old=new=0
  diff=git('diff','--unified=0','--no-renames',before,after,'--',path)
  for row in diff.splitlines():
   if m:=re.match(r'@@ -(\d+)(?:,\d+)? \+(\d+)(?:,\d+)? @@',row):old,new=map(int,m.groups());continue
   if row.startswith(('---','+++')):continue
   if row.startswith('-'):
    if side=='before':
     c=category(path,old,tests);totals[c]['deleted']+=1;item['categories'].setdefault(c,{'added':0,'deleted':0})['deleted']+=1
    old+=1
   elif row.startswith('+'):
    if side=='after':
     c=category(path,new,tests);totals[c]['added']+=1;item['categories'].setdefault(c,{'added':0,'deleted':0})['added']+=1
    new+=1
   elif row.startswith(' '):old+=1;new+=1
 files.append(item)
assert sum(v['added']for v in totals.values())==sum(v['added']for v in files)
assert sum(v['deleted']for v in totals.values())==sum(v['deleted']for v in files)
states={'OscillatorState':('oscillator.rs','oscillator'),'EnvelopeState':('envelope.rs','envelope'),'SvfState':('filter.rs','filter'),'FilterState':('filter.rs','filter'),'DistortionState':('distortion.rs','distortion'),'VoiceState':('voice.rs','voice'),'SynthesizerState':('synth.rs','synth')}
layouts={};fields={}
for side,ref in refs.items():
 with tempfile.TemporaryDirectory(prefix='dsp-size-audit-')as temp:
  d=Path(temp);proc=subprocess.Popen(['git','archive',ref,'src'],cwd=repo,stdout=subprocess.PIPE)
  with tarfile.open(fileobj=proc.stdout,mode='r|')as archive:
   for member in archive:
    if member.isfile():
     target=d/member.name;assert target.is_relative_to(d);target.parent.mkdir(parents=True,exist_ok=True);target.write_bytes(archive.extractfile(member).read())
  assert proc.wait()==0
  calls=[];fields[side]={}
  for state,(path,module)in states.items():
   p=d/'src'/path;s=p.read_text();code=masked_rust(s);m=re.search(r'\bstruct '+state+r'\s*\{',code);assert m,state;start=code.index('{',m.start());end=closing(code,start,'{','}');body=s[start+1:end-1];clean=masked_rust(body)
   fields[side][state]={m[1]:re.sub(r'\s+',' ',m[2]).strip() for m in re.finditer(r'(?m)^\s*(?:pub(?:\([^)]*\))?\s+)?([a-zA-Z_][\w]*)\s*:\s*([^\n]+)',clean)}
   func='audit_'+state.lower();p.write_text(s+f'\npub fn {func}(){{println!("{state},{{}},{{}}",std::mem::size_of::<{state}>(),std::mem::align_of::<{state}>());}}\n');calls.append(f'{module}::{func}();')
  for path,name in [('oscillator/adaa.rs','Bank'),('oscillator/wavetable.rs','Selection')]:
   p=d/'src'/path;p.write_text(p.read_text()+f'\npub fn audit_size(){{println!("{name},{{}},{{}}",std::mem::size_of::<{name}>(),std::mem::align_of::<{name}>());}}\n')
  p=d/'src/oscillator.rs';p.write_text(p.read_text()+'\npub fn audit_children(){adaa::audit_size();wavetable::audit_size();}\n');calls.append('oscillator::audit_children();')
  modules=['abi','distortion','envelope','filter','float_mode','oscillator','parameters','random','synth','voice','volume'];main='#![allow(dead_code)]\n'+''.join(f'#[path="src/{m}.rs"] mod {m};\n'for m in modules)+'fn main(){'+''.join(calls)+'}\n';(d/'main.rs').write_text(main)
  subprocess.run(['rustc','--edition=2024','-A','warnings','-C','opt-level=1','main.rs','-o','probe'],cwd=d,check=True)
  layouts[side]={name:{'bytes':int(size),'alignment':int(align)} for name,size,align in (row.split(',')for row in subprocess.check_output([str(d/'probe')],text=True).splitlines())}
field_changes={name:{'added':{k:v for k,v in fields['after'][name].items()if k not in fields['before'][name]},'removed':{k:v for k,v in fields['before'][name].items()if k not in fields['after'][name]},'type_changes':{k:{'before':v,'after':fields['after'][name][k]}for k,v in fields['before'][name].items()if k in fields['after'][name]and v!=fields['after'][name][k]}}for name in states}
owned_state={side:{'voice_oscillators':3*layouts[side]['OscillatorState']['bytes'],'voice_envelopes':2*layouts[side]['EnvelopeState']['bytes'],'voice_filter':layouts[side]['FilterState']['bytes'],'voice_distortion':layouts[side]['DistortionState']['bytes'],'voice_local':layouts[side]['VoiceState']['bytes']-3*layouts[side]['OscillatorState']['bytes']-2*layouts[side]['EnvelopeState']['bytes']-layouts[side]['FilterState']['bytes']-layouts[side]['DistortionState']['bytes'],'synth_local':layouts[side]['SynthesizerState']['bytes']-32*layouts[side]['VoiceState']['bytes']}for side in refs}
result={'refs':refs,'owned_state':owned_state,'rustc':subprocess.check_output(['rustc','--version','--verbose'],text=True).strip(),'line_rule':'Git added/deleted physical lines including comments and blanks; cfg(test) item spans and cfg_attr(test) attributes plus src/tests.rs are regression tests; README basename wins over benchmark path','categories':dict(totals),'files':files,'layouts':layouts,'state_fields':fields,'state_field_changes':field_changes}
(out/'implementation-size-audit.json').write_text(json.dumps(result,indent=2)+'\n')
rows=['| 区分 | 追加 | 削除 | 差引 |','|---|---:|---:|---:|'];labels={'product_code':'製品コード','regression_test':'回帰テスト','standard_benchmark':'標準ベンチマーク','README':'README','other':'その他'}
for c in ['product_code','regression_test','standard_benchmark','README','other']:
 if c in totals:v=totals[c];rows.append(f"| {labels[c]} | {v['added']} | {v['deleted']} | {v['added']-v['deleted']:+d} |")
rows+=['','| State／読出し設定 | main bytes | 変更後 bytes | 差引 |','|---|---:|---:|---:|']
for name in layouts['before']:
 b=layouts['before'][name]['bytes'];a=layouts['after'][name]['bytes'];rows.append(f'| {name} | {b} | {a} | {a-b:+d} |')
rows+=['','| 製品ファイル | 本体追加 | 本体削除 | テスト追加 | テスト削除 |','|---|---:|---:|---:|---:|']
for item in files:
 if item['path'].startswith('src/'):
  p=item['categories'].get('product_code',{'added':0,'deleted':0});t=item['categories'].get('regression_test',{'added':0,'deleted':0});rows.append(f"| `{item['path']}` | {p['added']} | {p['deleted']} | {t['added']} | {t['deleted']} |")
(out/'implementation-size-tables.md').write_text('\n'.join(rows)+'\n')
import matplotlib.pyplot as plt
import numpy as np
fig,axs=plt.subplots(1,2,figsize=(12,5));cats=[c for c in labels if c in totals];y=np.arange(len(cats));axs[0].barh(y,[totals[c]['added']for c in cats],label='Added',color='#25846b');axs[0].barh(y,[-totals[c]['deleted']for c in cats],label='Deleted',color='#cd7652');axs[0].set_yticks(y,cats);axs[0].set_title('Source lines by responsibility');axs[0].legend();axs[0].axvline(0,color='#555',lw=.8)
parts=['3 × Oscillator','2 × Envelope','Filter','Distortion','Voice local'];data=[]
for side in ['before','after']:
 l=layouts[side];s=[3*l['OscillatorState']['bytes'],2*l['EnvelopeState']['bytes'],l['FilterState']['bytes'],l['DistortionState']['bytes']];data.append(s+[l['VoiceState']['bytes']-sum(s)])
bottom=np.zeros(2)
for k,(label,color)in enumerate(zip(parts,['#2c8871','#67b39f','#d8a354','#8d7cb3','#a4b2b9'])):
 values=[v[k]for v in data];axs[1].bar(['main','candidate'],values,bottom=bottom,label=label,color=color);bottom+=values
axs[1].set_ylabel('Bytes per Voice');axs[1].set_title('Owned Voice state');axs[1].legend(fontsize=8)
fig.tight_layout();fig.savefig(out/'implementation-size-audit.png',dpi=150);plt.close(fig)
print(json.dumps({'refs':refs,'categories':dict(totals),'layouts':layouts},indent=2))
