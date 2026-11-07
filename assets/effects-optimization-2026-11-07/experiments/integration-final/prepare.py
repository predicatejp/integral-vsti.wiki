#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import json,re,hashlib,subprocess
D=Path(__file__).resolve().parent;R=D.parent.parent
fxs=['delay','reverb','chorus','flanger','phaser','eq','limiter']
flags=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
plan=json.loads((R/'round2/plan.json').read_text());heads=json.loads((R/'round2/heads.json').read_text())
failing=set()
for rnd in ['round1','round2']:
 for x in json.loads((R/rnd/'formal/comparisons.json').read_text()):
  if x['classification']=='slower': failing.add(x['name'])
core={'off/sine-mono','on/sine-mono','off/phase-mod-bell','on/phase-mod-bell','off/idle-pad','on/idle-pad','on/saw-chords','on/auto-phase-mod','on/auto-volume'}
old='''            for out in output {
                *out = self.finish_sample(*out, [0.0; 2], 0.0, 1.0);
            }'''
new='''            if self.state.EFFECT.enabled() {
                for out in output {
                    *out = self.finish_sample(*out, [0.0; 2], 0.0, 1.0);
                }
            } else {
                let gain = self.state.master_gain;
                for out in output {
                    let dry = std::mem::replace(&mut self.state.previous_dry, *out);
                    let previous_gain =
                        std::mem::replace(&mut self.state.previous_master_gain, gain);
                    // 旧Dry経路のMaster時刻と、最後の+0.0による符号を保つ。
                    *out = dry.map(|value| value * previous_gain + 0.0);
                }
            }'''
cases=[];audio=[];records=[]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for fx in fxs:
 d=D/fx;d.mkdir(exist_ok=True);repo=R/'round2/source'/fx;path=repo/'src/synth.rs';source=path.read_text()
 if fx!='limiter':
  assert source.count(old)==1,fx
  source=source.replace(old,new.replace('EFFECT',fx))
 else:
  start=source.index('pub struct SynthesizerState {');end=source.index('\n}',start)
  field=re.search(r'    /// [^\n]*\n    limiter: [^\n]+,\n',source[start:end]);assert field
  a,b=start+field.start(),start+field.end();block=source[a:b];source=source[:a]+source[b:]
  end=source.index('\n}',start);source=source[:end]+'\n'+block.rstrip()+source[end:]
  source=source.replace('pub struct SynthesizerState {','// エフェクトのサイズ変更で共通状態の配置が動かないよう、宣言順を固定する。\n#[repr(C)]\npub struct SynthesizerState {',1)
 p=d/'synth.rs';p.write_text(source)
 template=R/f'round2/standard-after/standard-{fx}.rs';rs=d/f'standard-{fx}.rs';rs.write_text(template.read_text().replace(str(path),str(p)));binary=rs.with_suffix('')
 subprocess.run(['rustc',*flags,str(rs),'-o',str(binary)],check=True)
 records.append({'effect':fx,'head':heads[fx],'files':{str(x.relative_to(R)):sha(x) for x in [path,p,template,rs,binary]}})
 for c in plan['cases']:
  if not c['name'].startswith(f'standard/{fx}/'):continue
  after={'binary':str(binary.relative_to(R)),'args':c['after']['args']}
  audio.append({'name':c['name'],'before':c['before'],'after':after})
  if c['name'] in failing or (c['name'].split('/')[2]=='48000' and '/'.join(c['name'].split('/')[3:]) in core):
   for ref in ['original','round2']:
    cases.append({'name':f'{ref}/{c["name"]}','before':c['before'] if ref=='original' else c['after'],'after':after})
 print('built',fx,flush=True)
base={'blocks':10,'burn_in_ms':100,'cooldown_seconds':5,'seed':2026110724,'cpu':2}
(D/'plan.json').write_text(json.dumps(base|{'purpose':'Round2で残る統合悪化への小さい追加案。6FXはNone/Off後段loop分離、LimiterはC順＋末尾。元draftとround2を別比較。','cases':cases},indent=2)+'\n')
(D/'audio-plan.json').write_text(json.dumps(base|{'cases':audio},indent=2)+'\n')
(D/'registration.json').write_text(json.dumps({'generator_sha256':sha(Path(__file__)),'plan_sha256':sha(D/'plan.json'),'flags':flags,'sources':records},indent=2)+'\n')
print('pairs',len(cases),'audio',len(audio),flush=True)
