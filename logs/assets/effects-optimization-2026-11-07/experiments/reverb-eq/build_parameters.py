#!/usr/bin/env python3
from pathlib import Path
import subprocess
R=Path(__file__).resolve().parent;V=R/'parameter-variants';V.mkdir(exist_ok=True);BASE=R.parent.parent/'before'
for name in ['reverb','eq']:
    repo=BASE/name;s=(repo/'src/parameters.rs').read_text()
    (V/(name+'-before.rs')).write_text(s)
    if name=='reverb':
        s=s.replace('0.1 * 100_f64.powf(normalized)','0.1 * (normalized * (2.0 * std::f64::consts::LOG2_10)).exp2()').replace('500.0 * 40_f64.powf(normalized)','500.0 * (normalized * (2.0 + std::f64::consts::LOG2_10)).exp2()')
    else:
        s=s.replace('20.0 * 1000_f64.powf(normalized)','20.0 * (normalized * (3.0 * std::f64::consts::LOG2_10)).exp2()').replace('0.1 * 100_f64.powf(normalized)','0.1 * (normalized * (2.0 * std::f64::consts::LOG2_10)).exp2()')
    (V/(name+'-exp2.rs')).write_text(s)
    prefix=(repo/'benchmarks/standard.rs').read_text().split('use std::{')[0].replace('#[path = "../src/','#[path = "'+str(repo/'src')+'/')
    code=prefix+f'#[path="{V/(name+"-exp2.rs")}"] mod optimized;\n'+(R/'parameters_harness.rs').read_text().replace('EFFECT',name).replace('INDEX','35' if name=='reverb' else '37')
    out=V/(name+'-bench.rs');out.write_text(code)
    subprocess.run(['taskset','-c','18','rustc','--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(out),'-o',str(V/(name+'-bench'))],check=True)
