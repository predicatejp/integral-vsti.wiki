#!/usr/bin/env python3
"""Campaign-only runner: freeze/build on one CPU; lock only paired measurements."""
import argparse, fcntl, hashlib, importlib.util, json, os, platform, secrets, shutil, subprocess, tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parent
INITIAL_ALLOWED=os.sched_getaffinity(0)
# Keep SciPy/NumPy startup on the build CPU, before loading the statistics module.
if __name__=='__main__':
    early=argparse.ArgumentParser(add_help=False);early.add_argument('--build-cpu',type=int,default=6)
    early_args,_=early.parse_known_args()
    if early_args.build_cpu in INITIAL_ALLOWED:os.sched_setaffinity(0,{early_args.build_cpu})
SPEC=importlib.util.spec_from_file_location('standard_benchmark',ROOT/'bench-standard.py')
BENCH=importlib.util.module_from_spec(SPEC);SPEC.loader.exec_module(BENCH)

def build(tree,harness,cache,deterministic=False):
    commit=BENCH.capture('git','rev-parse','HEAD',cwd=tree)
    dirty=bool(BENCH.capture('git','status','--porcelain','--','src',cwd=tree))
    with tempfile.TemporaryDirectory(prefix='bench-build-',dir=ROOT) as temporary:
        dest=Path(temporary);shutil.copytree(tree/'src',dest/'src');(dest/'benchmarks').mkdir();(dest/'benchmarks/standard.rs').write_bytes(harness)
        if deterministic:
            random=dest/'src/random.rs';text=random.read_text()
            text=text.replace('use std::{collections::hash_map::RandomState as SeedSource, hash::BuildHasher};', 'use std::sync::atomic::{AtomicU64, Ordering};\nstatic SEED: AtomicU64 = AtomicU64::new(1);\npub fn reset_benchmark_seed() { SEED.store(1, Ordering::Relaxed); }')
            old='let source = SeedSource::new();\n        Self::from_seed(std::array::from_fn(|i| source.hash_one(i)))'
            replacement='let n=SEED.fetch_add(1, Ordering::Relaxed); Self::from_seed([n, n.wrapping_mul(0x9e3779b97f4a7c15), n ^ 0xdeadbeef, n.wrapping_add(42)])'
            assert old in text;random.write_text(text.replace(old,replacement))
            runner=dest/'benchmarks/standard.rs';text=runner.read_text();old='fn new(scenario: &Scenario, rate: usize) -> Self {'
            assert old in text;runner.write_text(text.replace(old,old+'\n        random::reset_benchmark_seed();'))
        effective_harness=(dest/'benchmarks/standard.rs').read_bytes()
        digest=hashlib.sha256()
        for path in sorted((dest/'src').rglob('*')):
            if path.is_file():digest.update(path.relative_to(dest).as_posix().encode()+b'\0'+path.read_bytes())
        source_sha=digest.hexdigest();rustc=BENCH.capture('rustc','--version','--verbose')
        key=hashlib.sha256((source_sha+rustc+repr(BENCH.FLAGS)).encode()+effective_harness).hexdigest()
        cache.mkdir(parents=True,exist_ok=True);entry=cache/key;binary=entry/'standard'
        with (cache/(key+'.lock')).open('w') as guard:
            fcntl.flock(guard,fcntl.LOCK_EX)
            if not binary.exists():
                subprocess.run(['rustc',*BENCH.FLAGS,'benchmarks/standard.rs','-o',str(dest/'standard')],cwd=dest,check=True)
                entry.mkdir(exist_ok=True);shutil.move(str(dest/'standard'),binary)
            if deterministic:(entry/'measured-harness.rs').write_bytes(effective_harness)
            if not (entry/'source.patch').exists():
                reference=ROOT.parent/'baseline'
                patch=subprocess.run(['git','diff','--no-index','--no-renames','--binary',str(reference/'src'),str(dest/'src')],capture_output=True,text=True)
                if patch.returncode not in (0,1):raise RuntimeError(patch.stderr)
                text=patch.stdout
                for root in [reference,dest]:text=text.replace('a'+str(root)+'/', 'a/').replace('b'+str(root)+'/', 'b/')
                (entry/'source.patch').write_text(text)
        return binary,dict(commit=commit,dirty=dirty,source_sha256=source_sha,harness_sha256=hashlib.sha256(effective_harness).hexdigest(),binary_sha256=hashlib.sha256(binary.read_bytes()).hexdigest(),cache_key=key,patch_base_commit=BENCH.capture('git','rev-parse','HEAD',cwd=ROOT.parent/'baseline'))

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--before',type=Path,required=True);p.add_argument('--after',type=Path,default=Path.cwd());p.add_argument('--output',type=Path,required=True)
    p.add_argument('--harness',type=Path,default=ROOT.parent/'baseline/benchmarks/standard.rs')
    p.add_argument('--blocks',type=int,default=10);p.add_argument('--burn-in-ms',type=int,default=10);p.add_argument('--cooldown-seconds',type=int,default=5)
    p.add_argument('--rate',type=int,choices=[44100,48000,96000],default=48000);p.add_argument('--block',type=int,default=256)
    p.add_argument('--audio-seconds',type=int,choices=range(4,61),default=4);p.add_argument('--case',action='append',default=[]);p.add_argument('--seed',type=int)
    p.add_argument('--cpu',type=int,default=0);p.add_argument('--build-cpu',type=int,default=6);p.add_argument('--cache',type=Path,default=ROOT/'bench-cache');p.add_argument('--lock',type=Path,default=ROOT/'measurement.lock');p.add_argument('--list',action='store_true');p.add_argument('--deterministic',action='store_true')
    a=p.parse_args()
    if a.blocks<10 or a.burn_in_ms<10 or a.cooldown_seconds<3:p.error('Require >=10 blocks, >=10ms burn-in per run and >=3s cooldown')
    if not 1<=a.block<=2048:p.error('block must be 1..2048')
    allowed=INITIAL_ALLOWED
    if a.cpu not in allowed or a.build_cpu not in allowed:p.error('CPU must be in allowed affinity')
    os.sched_setaffinity(0,{a.build_cpu});harness=a.harness.read_bytes();binaries={};implementations={}
    for side in (['after'] if a.list else BENCH.SIDES):
        binaries[side],implementations[side]=build(getattr(a,side).resolve(),harness,a.cache,a.deterministic)
        print(f'Prepared {side}: {implementations[side]["source_sha256"]}',flush=True)
    names=BENCH.capture(str(binaries['after']),'--list').splitlines()
    if a.list:print('\n'.join(names));return 0
    if BENCH.capture(str(binaries['before']),'--list').splitlines()!=names:raise ValueError('Different case lists')
    names=[n for n in names if not a.case or any(n.startswith(k) for k in a.case)]
    if not names:p.error('No matching cases')
    cpu=platform.processor()
    if Path('/proc/cpuinfo').is_file():cpu=next((line.split(':',1)[1].strip() for line in Path('/proc/cpuinfo').read_text().splitlines() if line.startswith('model name')),cpu)
    seed=a.seed if a.seed is not None else secrets.randbits(64)
    conditions=dict(schema=4,deterministic_initialization_seed=a.deterministic,suite_sha256=hashlib.sha256(harness).hexdigest(),rustc=BENCH.capture('rustc','--version','--verbose'),flags=BENCH.FLAGS,platform=platform.platform(),cpu=cpu,affinity=[a.cpu],build_affinity=[a.build_cpu],python=platform.python_version(),numpy=BENCH.np.__version__,scipy=BENCH.scipy.__version__,rate=a.rate,buffer=a.block,audio_seconds=a.audio_seconds,preparation_audio_seconds=2,blocks=a.blocks,burn_in_ms=a.burn_in_ms,minimum_burn_in_cycles=1,cooldown_seconds=a.cooldown_seconds,seed=seed,cases=names,alternative='two-sided',alpha=BENCH.ALPHA,correction='holm')
    print(f'Prepared both binaries; waiting for {a.lock}',flush=True)
    with a.lock.open('w') as guard:
        fcntl.flock(guard,fcntl.LOCK_EX);os.sched_setaffinity(0,{a.cpu})
        print(f'Acquired measurement lock on CPU {a.cpu}',flush=True)
        blocks=BENCH.run_blocks(names,lambda side,name:BENCH.measure(binaries[side],name,a.rate,a.block,a.audio_seconds,a.burn_in_ms),a.blocks,a.cooldown_seconds,seed)
        os.sched_setaffinity(0,{a.build_cpu})
    results=BENCH.analyze(blocks,names);a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text(json.dumps(dict(conditions=conditions,implementations=implementations,blocks=blocks,cases=results),indent=2,allow_nan=False)+'\n')
    print(f'Result: {a.output}');return BENCH.report(results)
if __name__=='__main__':raise SystemExit(main())
