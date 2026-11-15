#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""標準演奏ハーネスを共有し、独立したeffect試作の比較ケースだけを差し替える。"""
from pathlib import Path
import argparse, json, re, subprocess
ROOT=Path(__file__).resolve().parent.parent / 'before'
OVERRIDES={}
OUT=Path(__file__).resolve().parent
SETTINGS={
 'delay': [(34,1),(35,250),(36,2),(37,35),(38,25),(39,0)],
 'reverb': [(34,1),(35,2),(36,6000),(37,100),(38,25)],
 'chorus': [(34,1),(35,20),(36,2),(37,.7),(38,50)],
 'flanger': [(34,1),(35,2.5),(36,.5),(37,.25),(38,50),(39,50)],
 'phaser': [(34,1),(35,1000),(36,1200),(37,.5),(38,50),(39,50)],
 'eq': [(34,1),(35,120),(36,3),(37,1000),(38,-4),(39,1),(40,6000),(41,2)],
 'compressor': [(34,1),(35,-18),(36,4),(37,10),(38,100),(39,6),(40,0),(41,100)],
 'limiter': [(34,1),(35,-1),(36,100),(37,6)]}
AUTOMATION={'reverb':(35,1.2,3), 'chorus':(36,.5,3), 'flanger':(38,20,70), 'phaser':(35,300,1800), 'eq':(37,600,2400),'compressor':(35,-24,-12),'limiter':(35,-6,-1)}
def number(v): return repr(float(v))
def cases(fx):
 rows=[('off',[],None)]
 if fx=='delay':
  rows += [('free',SETTINGS[fx],None),('sync',[(i,2 if i==34 else v) for i,v in SETTINGS[fx]],None),('free-changing',SETTINGS[fx],None),('sync-changing',[(i,2 if i==34 else v) for i,v in SETTINGS[fx]],None)]
 elif fx!='main':
  idx=AUTOMATION[fx][0];value=dict(SETTINGS[fx])[idx]
  rows += [('fixed',SETTINGS[fx],None),('fixed-sample',SETTINGS[fx],(idx,value,value)),('automation',SETTINGS[fx],AUTOMATION[fx])]
 result=[]
 for name, params, auto in rows:
  extra=', '.join(f'({i}, {number(v)})' for i,v in [(13,0),*params])
  a='None' if auto is None else 'Some(Automation { index: %d, low: %s, high: %s, period_seconds: 4.0 })'%(auto[0],number(auto[1]),number(auto[2]))
  result.append(f'Case {{ name: "{name}", phrase: Phrase::Chord, settings: CHORD, extra: &[{extra}], automation: {a} }}')
 return 'fn cases() -> Vec<Case> { vec!['+',\n'.join(result)+'] }'
def make(fx):
 repo=ROOT/fx
 source=(repo/'benchmarks/standard.rs').read_text()
 a=source.index('fn cases()');b=source.index('\nstruct Event',a);source=source[:a]+cases(fx)+source[b:]
 source=source.replace('#[path = "../src/', '#[path = "'+str(repo/'src')+'/')
 # 再現性・by-pass音声比較用に、生成波形の保存は測定終了後だけ行う。
 at=source.index('    let (hash, peak, rms) = fingerprint(&output);')
 source=source[:at]+'''    if let Ok(path) = std::env::var("RAW_OUTPUT") {
        let mut bytes = Vec::with_capacity((warm.len()+output.len())*16);
        for frame in warm.iter().chain(&output) { for x in frame { bytes.extend(x.to_le_bytes()); } }
        std::fs::write(path, bytes).unwrap();
    }
'''+source[at:]
 if fx=='delay':
  source=source.replace('struct Scenario {','struct Scenario {\n    tempo: Vec<(f64, f64)>,\n    free_change: bool,')
  # create the fields at the final Scenario initializer, not its type or function signature.
  a=source.index('    Scenario {',source.index('fn scenario('));source=source[:a]+source[a:].replace('    Scenario {','''    Scenario {
        tempo: (0..length).step_by(block).map(|n| {
            let p = (n as f64 / rate as f64 / 4.0).fract();
            let tri = 1.0 - (2.0*p-1.0).abs();
            let bpm = if case.name.ends_with("changing") { 80.0 + 80.0*tri } else {120.0};
            (bpm, parameters::to_normalized(35, 30000.0/bpm))
        }).collect(),
        free_change: case.name == "free-changing",
''',1)
  source=source.replace('            let _float_mode = float_mode::FloatMode::flush_subnormals();','''            let _float_mode = float_mode::FloatMode::flush_subnormals();
            let (bpm, time) = scenario.tempo[s.position/block];
            s.synth.set_tempo(bpm);
            if scenario.free_change { s.parameters[35] = time; s.synth.set_parameters(s.parameters); }
''')
 for name,replacement in OVERRIDES.items():
  source=source.replace(str(repo/'src'/f'{name}.rs'),str(replacement))
 path=OUT/f'full-{fx}.rs';path.write_text(source)
 subprocess.run(['rustc','--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(path),'-o',str(OUT/f'full-{fx}')],check=True)
 return {'repo':str(repo),'commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=repo,text=True).strip(),'settings':SETTINGS.get(fx),'automation':AUTOMATION.get(fx)}
if __name__=='__main__':
 parser=argparse.ArgumentParser();parser.add_argument('--root',type=Path,required=True);parser.add_argument('--out',type=Path,required=True);parser.add_argument('--override',action='append',default=[]);parser.add_argument('effects',nargs='+');args=parser.parse_args()
 ROOT=args.root.resolve();OUT=args.out.resolve();OUT.mkdir(parents=True,exist_ok=True)
 OVERRIDES={name:Path(path).resolve() for name,path in (entry.split('=',1) for entry in args.override)}
 records={fx:make(fx) for fx in args.effects}
 (OUT/'builds.json').write_text(json.dumps(records,indent=2))
