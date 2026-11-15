from pathlib import Path
import json,re,subprocess,hashlib
R=Path(__file__).resolve().parent;ROOT=R.parent.parent
heads=json.loads((ROOT/'round1/heads.json').read_text());rows=[];sources=[]
for fx in heads:
 repo=ROOT/'round1/source'/fx;original=(repo/'src/synth.rs').read_text();template=(ROOT/f'round1/standard-after/standard-{fx}.rs').read_text()
 for kind in ['front','front-align64']:
  source=original
  fields=[]
  for name in ['voices',fx]:
   start=source.index('pub struct SynthesizerState {');end=source.index('\n}',start)
   field=re.search(r'    /// [^\n]*\n    '+name+r': [^\n]+,\n',source[start:end])
   assert field,(fx,name)
   a,b=start+field.start(),start+field.end();fields.append(source[a:b]);source=source[:a]+source[b:]
  end=source.index('\n}',source.index('pub struct SynthesizerState {'))
  source=source[:end]+'\n'+''.join(fields).rstrip()+source[end:]
  attr='#[repr(C, align(64))]' if kind.endswith('align64') else '#[repr(C)]'
  source=source.replace('pub struct SynthesizerState {',attr+'\npub struct SynthesizerState {',1)
  d=R/kind/fx;d.mkdir(parents=True,exist_ok=True);(d/'synth.rs').write_text(source)
  rs=d/f'standard-{fx}.rs';rs.write_text(template.replace(str(repo/'src/synth.rs'),str(d/'synth.rs')))
  subprocess.run(['rustc','--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(rs),'-o',str(d/'standard')],check=True)
  sources.append({'effect':fx,'variant':kind,'synth_sha256':hashlib.sha256(source.encode()).hexdigest(),'binary_sha256':hashlib.sha256((d/'standard').read_bytes()).hexdigest()})
  names=['off/sine-mono','on/sine-mono','off/phase-mod-bell','on/phase-mod-bell','off/idle-pad','on/idle-pad','on/saw-chords','on/auto-volume']
  # 初回正式の悪化点を、事前固定した確認条件へ追加する。
  failures=json.loads((ROOT/'round1/formal/comparisons.json').read_text())
  for fail in failures:
   prefix=f'standard/{fx}/48000/'
   if fail['classification']=='slower' and fail['name'].startswith(prefix):names.append(fail['name'][len(prefix):])
  for name in dict.fromkeys(names):
   rows.append({'name':f'{fx}/{kind}/{name}','before':{'binary':f'round1/standard-after/standard-{fx}','args':['48000','256','4',name,'{burn}']},'after':{'binary':str((d/'standard').relative_to(ROOT)),'args':['48000','256','4',name,'{burn}']}})
(R/'candidate-sources.json').write_text(json.dumps(sources,indent=2)+'\n')
(R/'plan.json').write_text(json.dumps({'purpose':'共通metadataを巨大Voice配列より前へ置く単純なState順序変更。metadata→voices→effectのC順、64byte整列との組合せ。初回候補との独立探索。','blocks':10,'burn_in_ms':100,'cooldown_seconds':5,'seed':2026110717,'cpu':2,'cases':rows},indent=2)+'\n')
print('layout prepared',len(rows),'pairs',flush=True)
