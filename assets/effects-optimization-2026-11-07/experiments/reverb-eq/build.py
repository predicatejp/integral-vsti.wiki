#!/usr/bin/env python3
from pathlib import Path
import os,subprocess,sys
R=Path(__file__).resolve().parent
for name in sys.argv[1:]:
    kind=name.split('-')[0];out=R/os.environ.get('BUILD_SUBDIR','build')/name;out.mkdir(parents=True,exist_ok=True)
    (out/'harness.rs').write_text((R/'harness.rs').read_text())
    for target,source in [('reference-body.rs',R/'variants'/f'{kind}-reference.rs'),('candidate-body.rs',R/'variants'/f'{name}.rs'),('float-mode-body.rs',R.parent.parent/'before/reverb/src/float_mode.rs')]:
        (out/target).write_text(source.read_text().replace('//!','//'))
    env=os.environ.copy();env['CARGO_MANIFEST_DIR']=str(out)
    subprocess.run(['taskset','-c','10','rustc','--edition=2024','--cfg',kind,'-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(out/'harness.rs'),'-o',str(out/'run')],env=env,check=True)
