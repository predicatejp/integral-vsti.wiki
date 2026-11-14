"""Build a deterministic export from a frozen tree and the unchanged main scenarios."""
from pathlib import Path
import argparse, fcntl, hashlib, json, os, shlex, shutil, subprocess
r=Path('<experiment>');p=argparse.ArgumentParser()
p.add_argument('tree',type=Path);p.add_argument('destination',type=Path);p.add_argument('--baseline',action='store_true');p.add_argument('--audio-main',type=Path);p.add_argument('--windows',action='store_true')
a=p.parse_args();tree=a.tree.resolve();dest=a.destination.resolve();os.sched_setaffinity(0,set(range(8,16)))
assert not dest.exists(), 'Keep immutable source snapshots; use a fresh destination'
with (r/'measurement.lock').open('a') as gate:
 fcntl.flock(gate,fcntl.LOCK_SH)
 dest.mkdir(parents=True);shutil.copytree(tree/'src',dest/'src');(dest/'benchmarks').mkdir()
 original=(r/'baseline/benchmarks/standard.rs').read_text()
 main=(a.audio_main or r/'wiki/assets/optimization-12h-2026-11-14/reproduction/audio-main.rs.txt').read_text()
 canonical=(original[:original.index('fn main() {')]+main).replace('    time::{Duration, Instant},\n','')
 source=canonical;adapters=[]
 api=(tree/'src/synth.rs').read_text()
 if 'pub fn set_parameters(&mut self, values: &[f64; parameters::COUNT])' in api:
  old='synth.set_parameters(scenario.parameters);';new='synth.set_parameters(&scenario.parameters);'
  assert source.count(old)==1;source=source.replace(old,new);adapters.append(dict(before=old,after=new))
  old='s.synth.set_parameters(black_box(s.parameters));'
  if 'pub fn set_automated_parameters(' in api:
   assert 'ParameterChanges::from_candidates(' in api, 'Expected candidate-mask API, not confirmed-change API'
   new="""{
                                let mut candidates = [0; parameters::COUNT.div_ceil(64)];
                                candidates[index / 64] = 1 << (index % 64);
                                s.synth.set_automated_parameters(black_box(&s.parameters), candidates);
                            }"""
  else:new='s.synth.set_parameters(black_box(&s.parameters));'
  assert source.count(old)==1;source=source.replace(old,new);adapters.append(dict(before=old,after=new))
  # The coherent-volume probe has two separate, known parameter writes per sample.
  if 'pub fn set_automated_parameters(' in api and a.audio_main:
   for index,prefix in [(13,'values[13] = parameters::to_normalized(13, db);'),(10,'values[10]=parameters::to_normalized(10,[-600.,0.,600.][position/29%3]);')]:
    old=prefix+'\n            synth.set_parameters(values);'
    new=prefix+f'\n            let mut candidates = [0; parameters::COUNT.div_ceil(64)];\n            candidates[0] = 1 << {index};\n            synth.set_automated_parameters(&values, candidates);'
    if old in source:assert source.count(old)==1;source=source.replace(old,new);adapters.append(dict(before=old,after=new))
  old='synth.set_parameters(values);';new='synth.set_parameters(&values);'
  if old in source:
   count=source.count(old);source=source.replace(old,new);adapters.append(dict(before=old,after=new,count=count))
 (dest/'benchmarks/audio.rs').write_text(source)
 digest=hashlib.sha256()
 for f in sorted((dest/'src').rglob('*')):
  if f.is_file():digest.update(f.relative_to(dest/'src').as_posix().encode()+b'\0');digest.update(f.read_bytes())
 path=dest/'src/random.rs';random=path.read_text();random=random.replace('use std::{collections::hash_map::RandomState as SeedSource, hash::BuildHasher};','')
 old='''        let source = SeedSource::new();
        Self::from_seed(std::array::from_fn(|i| source.hash_one(i)))'''
 new='''        static COUNT: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(1);
        let mut word = COUNT.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        Self::from_seed(std::array::from_fn(|_| {
            word = word.wrapping_add(0x9e3779b97f4a7c15);
            let mut z = word;
            z = (z ^ (z >> 30)).wrapping_mul(0xbf58476d1ce4e5b9);
            z = (z ^ (z >> 27)).wrapping_mul(0x94d049bb133111eb);
            z ^ (z >> 31)
        }))'''
 assert random.count(old)==1;path.write_text(random.replace(old,new))
 flags=['--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16']
 features=[] if a.baseline else ['+avx2','+fma'];env=os.environ.copy()
 if a.windows:
  features.insert(0,'+crt-static');llvm=Path('<llvm>/root/usr/lib/llvm-19/bin');xwin=Path('<xwin>/xwin')
  flags+=['--target=x86_64-pc-windows-msvc','-C','linker='+str(llvm/'lld-link'),'-C','linker-flavor=lld-link','-C','link-arg=-nodefaultlib:ucrt','-C','link-arg=-defaultlib:libucrt','-C','link-arg=/ignore:4099']
  for suffix in ['crt/lib/x86_64','sdk/lib/um/x86_64','sdk/lib/ucrt/x86_64']:flags.append('-Lnative='+str(xwin/suffix))
  env['LD_LIBRARY_PATH']='<llvm>/root/usr/lib/x86_64-linux-gnu'
 if features:flags+=['-C','target-feature='+','.join(features)]
 output=dest/('audio.exe'if a.windows else'audio');command=['rustc',*flags,'benchmarks/audio.rs','-o',str(output)]
 with (r/'build.lock').open('a')as build:
  fcntl.flock(build,fcntl.LOCK_EX);subprocess.run(command,cwd=dest,env=env,check=True)
 if a.windows:
  runner=dest/'audio';wine=r/'wine11/root/opt/wine-stable/bin/wine';prefix=r/'wine-final-audio'
  runner.write_text('#!/bin/sh\nexport WINEPREFIX=${WINEPREFIX:-'+shlex.quote(str(prefix))+'}\nexport WINEDEBUG=-all\nexport WINEDLLOVERRIDES=mscoree,mshtml=\nexec '+shlex.quote(str(wine))+' '+shlex.quote(str(output))+' "$@"\n');runner.chmod(0o755)
 metadata=dict(target='x86_64-pc-windows-msvc'if a.windows else'x86_64-unknown-linux-gnu',commit=subprocess.check_output(['git','rev-parse','HEAD'],cwd=tree,text=True).strip(),source_sha256=digest.hexdigest(),suite_sha256=hashlib.sha256(original.encode()).hexdigest(),harness_sha256=hashlib.sha256(canonical.encode()).hexdigest(),compiled_harness_sha256=hashlib.sha256(source.encode()).hexdigest(),api_adapters=adapters,random_initialization_sha256=hashlib.sha256(new.encode()).hexdigest(),flags=flags,command=command,binary_sha256=hashlib.sha256(output.read_bytes()).hexdigest())
 (dest/'metadata.json').write_text(json.dumps(metadata,indent=2)+'\n');print(output,flush=True)
