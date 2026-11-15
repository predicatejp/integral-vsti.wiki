from pathlib import Path
import json,subprocess,re,hashlib
R=Path(__file__).resolve().parent;ROOT=R.parent.parent
fields=['voices','next_oscillator_id','polyphony','used_voices','sample_rate','parameters','master_gain','panning_gains','mono_gains','processing','transition','started','unused_pending','previous_dry','previous_master_gain','distortion']
records=[]
for fx in ['delay','reverb','chorus','flanger','phaser','eq','compressor','limiter']:
 for side in ['before','after']:
  repo=ROOT/('before' if side=='before' else 'round1/source')/fx
  d=R/side/fx;d.mkdir(parents=True,exist_ok=True)
  source=(repo/'src/synth.rs').read_text()
  code='\npub fn layout_dump() {\nprintln!("state-size {}",std::mem::size_of::<SynthesizerState>());\n'
  for field in fields+[fx]:
   code+=f'println!("{field} {{}}",std::mem::offset_of!(SynthesizerState,{field}));\n'
  code+='}\n';(d/'synth.rs').write_text(source+code)
  full=(ROOT/f'round1/standard-{side}/standard-{fx}.rs').read_text();header=full[:full.index('use std::{')]
  header=header.replace(str(repo/'src/synth.rs'),str(d/'synth.rs'))
  rust=d/'layout.rs';rust.write_text(header+'fn main(){synth::layout_dump();}\n')
  binary=d/'layout'
  subprocess.run(['rustc','--edition=2024','-A','warnings',str(rust),'-o',str(binary)],check=True)
  output=subprocess.check_output([str(binary)],text=True)
  rec={'effect':fx,'side':side,'fields':dict((name,int(value)) for name,value in (s.split() for s in output.splitlines()))}
  records.append(rec)
  print(fx,side,rec['fields'],flush=True)
(R/'layout.json').write_text(json.dumps(records,indent=2)+'\n')
