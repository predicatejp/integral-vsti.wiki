#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""None/FX-Offの後段処理だけを系列へ分離する候補。--buildで静的バイナリを生成。"""
from pathlib import Path
import argparse
import hashlib
import json
import re
import subprocess
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
FLAGS=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def rel(p):return p.relative_to(ROOT).as_posix()
def main():
 p=argparse.ArgumentParser();p.add_argument('--build',action='store_true');args=p.parse_args()
 repo=ROOT/'round2/source/chorus';directory=HERE/'chorus';directory.mkdir(exist_ok=True)
 original=repo/'src/synth.rs';source=original.read_text()
 old='''            for out in output {
                *out = self.finish_sample(*out, [0.0; 2], 0.0, 1.0);
            }'''
 new='''            if self.state.chorus.enabled() {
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
 assert source.count(old)==1
 synth=directory/'synth.rs';synth.write_text(source.replace(old,new))
 original_harness=ROOT/'round2/standard-after/standard-chorus.rs'
 harness=original_harness.read_text();assert harness.count(str(original))==1
 generated=directory/'standard-chorus.rs';generated.write_text(harness.replace(str(original),str(synth)))
 assert re.sub(r'#\[path = "[^"]*/synth.rs"\]', 'SYNTH',generated.read_text())==re.sub(r'#\[path = "[^"]*/synth.rs"\]', 'SYNTH',harness)
 binary=generated.with_suffix('')
 cases=[]
 for c in json.loads((ROOT/'round2/plan.json').read_text())['cases']:
  if c['name'].startswith('standard/chorus/'):
   cases.append({'name':c['name'],'before':c['after'],'after':{'binary':rel(binary),'args':c['after']['args']}})
 plan={'purpose':'Round2 Chorus対、Clipper=NoneかつFX-Off時だけの後段系列分離。','blocks':10,'burn_in_ms':100,'cooldown_seconds':5,'seed':2026110723,'cpu':2,'cases':cases}
 (HERE/'plan.json').write_text(json.dumps(plan,indent=2)+'\n')
 registration={'round2_head':json.loads((ROOT/'round2/heads.json').read_text())['chorus'],'files':{rel(f):sha(f) for f in [Path(__file__),original,original_harness,synth,generated,HERE/'plan.json']},'flags':FLAGS,'candidate_binary':rel(binary)}
 (HERE/'source-registration.json').write_text(json.dumps(registration,indent=2)+'\n')
 if args.build:
  subprocess.run(['rustc',*FLAGS,str(generated),'-o',str(binary)],check=True)
  (HERE/'build-registration.json').write_text(json.dumps({'source_registration_sha256':sha(HERE/'source-registration.json'),'binary_sha256':sha(binary),'rustc':subprocess.check_output(['rustc','-Vv'],text=True)},indent=2)+'\n')
 print('prepared',len(cases),'audio cases',flush=True)
if __name__=='__main__':main()
