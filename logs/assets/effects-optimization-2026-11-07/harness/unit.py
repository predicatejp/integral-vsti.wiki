#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
from pathlib import Path
import argparse,importlib.util,subprocess,json,hashlib,re
ROOT=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('prepare',ROOT/'build.py'); config=importlib.util.module_from_spec(spec);spec.loader.exec_module(config)
NAMES={'delay':'Delay','reverb':'Reverb','eq':'Eq','chorus':'Chorus','flanger':'Flanger','phaser':'Phaser','compressor':'Compressor','limiter':'Limiter'}
def make(fx,full_dir,out):
 full_path=full_dir/f'full-{fx}.rs'
 full=(full_dir/f'full-{fx}.rs').read_text();source=full[:full.index('use std::{')]
 values=', '.join(f'({i}, {float(v)})' for i,v in config.SETTINGS[fx])
 parameters=f'parameters::{fx}(&values)' if fx!='delay' else '''delay::DelayParameters { mode: parameters::to_plain(34,values[34]) as u32, time_ms:parameters::to_plain(35,values[35]), division:parameters::to_plain(36,values[36]) as usize, feedback:parameters::to_plain(37,values[37])/100.0, mix:parameters::to_plain(38,values[38])/100.0, ping_pong:parameters::to_plain(39,values[39])!=0.0 }'''.replace(':.',':0.')
 if fx in ['reverb','eq']: ctor=f'{fx}::{NAMES[fx]}::new(48000.0, p)'
 elif fx in ['compressor','limiter']: ctor=f'{fx}::{NAMES[fx]}::new(p, 48000.0)'
 elif fx=='delay': ctor='delay::Delay::new()'
 else: ctor=f'{fx}::{NAMES[fx]}::new(p)'
 prep='' if fx in ['compressor','limiter'] else 'assert!(effect.prepare(48000.0));'
 if fx=='delay': prep+='effect.set_parameters(p);'
 process='effect.process_sample(*input, *input)' if fx=='limiter' else 'effect.process_sample(*input)'
 modes=['off','free','sync'] if fx=='delay' else ['off','fixed']
 source+='''use std::time::{Duration,Instant};
fn main() {
    let args: Vec<String> = std::env::args().collect();
    let modes: &[&str] = &MODES_PLACEHOLDER;
    if args.get(1).is_some_and(|s| s=="--list") { for mode in modes { println!("{mode}"); } return; }
    assert_eq!(args.len(),4,"usage: unit MODE BURN_MS INPUT_F64");
    let mode = &args[1];
    assert!(modes.contains(&mode.as_str()));
    let burn_ms: u64 = args[2].parse().unwrap();
    assert!(burn_ms>=10);
    let bytes = std::fs::read(&args[3]).unwrap();
    assert_eq!(bytes.len()%16,0);
    let input: Vec<[f64;2]> = bytes.chunks_exact(16).map(|b| [f64::from_le_bytes(b[..8].try_into().unwrap()), f64::from_le_bytes(b[8..].try_into().unwrap())]).collect();
    assert_eq!(input.len(), 48000*6);
    assert!(input.iter().flatten().all(|x| x.is_finite()));
    let mut values=parameters::defaults();
'''+f'for (i,v) in [{values}] {{ values[i]=parameters::to_normalized(i,v); }}'+'''
    if mode=="off" { values[34]=0.0; }
'''+('if mode=="sync" { values[34]=1.0; }\n' if fx=='delay' else '')+f'''
    let p={parameters};
    let mut effect={ctor};
    {prep}
    let warm=48000*2;
    let mut warm_output=vec![[0.0;2];warm];
    let mut output=vec![[0.0;2];48000*4];
    let begin=Instant::now();
    let mut cycles=0;
    loop {{
        effect.reset();
        for (src,dst) in input[..warm].chunks(256).zip(warm_output.chunks_mut(256)) {{
            let _mode=float_mode::FloatMode::flush_subnormals();
            let effect=std::hint::black_box(&mut effect);
            let src=std::hint::black_box(src);
            for (input,out) in src.iter().zip(dst) {{ *out={process}; }}
        }}
        std::hint::black_box(&warm_output);
        if cycles>0 && begin.elapsed()>=Duration::from_millis(burn_ms) {{ break; }}
        for (src,dst) in input[warm..].chunks(256).zip(output.chunks_mut(256)) {{
            let _mode=float_mode::FloatMode::flush_subnormals();
            let effect=std::hint::black_box(&mut effect);
            let src=std::hint::black_box(src);
            for (input,out) in src.iter().zip(dst) {{ *out={process}; }}
        }}
        std::hint::black_box(&output);
        cycles+=1;
    }}
    let burn_ns=begin.elapsed().as_nanos();
    let start=Instant::now();
    for (src,dst) in input[warm..].chunks(256).zip(output.chunks_mut(256)) {{
        let _mode=float_mode::FloatMode::flush_subnormals();
        let effect=std::hint::black_box(&mut effect);
        let src=std::hint::black_box(src);
        for (input,out) in src.iter().zip(dst) {{ *out={process}; }}
    }}
    std::hint::black_box(&output);
    std::hint::black_box(&mut effect);
    let elapsed=start.elapsed().as_nanos();
    if let Ok(path) = std::env::var("RAW_OUTPUT") {{
        let mut raw=Vec::with_capacity(input.len()*16);
        for frame in warm_output.iter().chain(&output) {{ for x in frame {{ raw.extend(x.to_le_bytes()); }} }}
        std::fs::write(path,raw).unwrap();
    }}
    let mut peak=0.0_f64; let mut sum=0.0_f64; let mut hash=0xcbf29ce484222325_u64;
    for frame in &output {{ for x in frame {{ assert!(x.is_finite()); peak=peak.max(x.abs());sum+=x*x;hash=(hash^x.to_bits()).wrapping_mul(0x100000001b3); }} }}
    let rms=(sum/(output.len()*2) as f64).sqrt();
    println!("case,ns,burn_in_ns,burn_in_cycles,measurement_ns,fingerprint,peak,rms");
    println!("{{mode}},{{:.6}},{{burn_ns}},{{cycles}},{{elapsed}},{{hash:016x}},{{peak:.12}},{{rms:.12}}",elapsed as f64/output.len() as f64);
}}
'''
 source=source.replace('MODES_PLACEHOLDER',json.dumps(modes))
 out.mkdir(parents=True,exist_ok=True)
 p=out/f'unit-{fx}.rs';p.write_text(source)
 subprocess.run(['rustc','--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(p),'-o',str(out/f'unit-{fx}')],check=True)
 def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
 modules={match:sha(Path(match)) for match in re.findall(r'#\[path = "([^"]+)"\]',source)}
 record={'effect':fx,'generator_sha256':sha(Path(__file__)),'settings_source_sha256':sha(ROOT/'build.py'),'full_source_sha256':sha(full_path),'source_sha256':sha(p),'binary_sha256':sha(out/f'unit-{fx}'),'module_sha256':modules,'settings':config.SETTINGS[fx],'rate':48000,'buffer':256,'warm_audio_seconds':2,'measured_audio_seconds':4,'modes':modes,'black_box':'input slice and mutable effect per 256-frame block; final state and output before clock stop','raw_output':'warm-up + measured; stereo f64 little-endian'}
 (out/f'unit-{fx}.json').write_text(json.dumps(record,indent=2)+'\n')
 print(json.dumps({'effect':fx,'binary':str(out/f'unit-{fx}'),'modes':modes}))
if __name__=='__main__':
 a=argparse.ArgumentParser();a.add_argument('--full-dir',type=Path,required=True);a.add_argument('--out',type=Path,required=True);a.add_argument('--effect',choices=NAMES,required=True);args=a.parse_args()
 make(args.effect,args.full_dir.resolve(),args.out.resolve())
