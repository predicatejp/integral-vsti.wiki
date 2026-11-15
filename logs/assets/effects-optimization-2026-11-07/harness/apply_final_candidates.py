#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import argparse,hashlib,json,re,subprocess
R=Path(__file__).resolve().parent.parent
parser=argparse.ArgumentParser();parser.add_argument('--dispatch',nargs='*',default=[]);parser.add_argument('--layout',nargs='*',default=[]);args=parser.parse_args()
records=[]
for fx in sorted(set(args.dispatch)|set(args.layout)):
 repo=R/'after'/fx;p=repo/'src/synth.rs';before=p.read_text();expected=(R/'round1/source'/fx/'src/synth.rs').read_text()
 assert before==expected,(fx,'unexpected source change')
 source=(R/'experiments/shared/guarded'/fx/'synth.rs').read_text() if fx in args.dispatch else before
 if fx in args.layout:
  start=source.index('pub struct SynthesizerState {');end=source.index('\n}',start)
  field=re.search(r'    /// [^\n]*\n    '+fx+r': [^\n]+,\n',source[start:end]);assert field,fx
  a,b=start+field.start(),start+field.end();block=source[a:b];source=source[:a]+source[b:]
  end=source.index('\n}',start);source=source[:end]+'\n'+block.rstrip()+source[end:]
  source=source.replace('pub struct SynthesizerState {','// エフェクトのサイズ変更で共通状態の配置が動かないよう、宣言順を固定する。\n#[repr(C)]\npub struct SynthesizerState {',1)
 p.write_text(source)
 subprocess.run(['cargo','fmt','--check'],cwd=repo,check=True)
 subprocess.run(['git','diff','--check'],cwd=repo,check=True)
 records.append({'effect':fx,'dispatch':'guarded' if fx in args.dispatch else 'original','layout':'hot-order' if fx in args.layout else 'original','before_sha256':hashlib.sha256(before.encode()).hexdigest(),'after_sha256':hashlib.sha256(source.encode()).hexdigest()})
(R/'reports/final-candidate-selection.json').write_text(json.dumps(records,indent=2,ensure_ascii=False)+'\n')
print(json.dumps(records,indent=2,ensure_ascii=False))
