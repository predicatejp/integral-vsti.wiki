#!/usr/bin/env python3
import hashlib,importlib.util,json,os,random,subprocess,time
from pathlib import Path
ROOT=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('paired_statistics',ROOT/'baseline/scripts/bench-standard.py')
statistics=importlib.util.module_from_spec(spec);spec.loader.exec_module(statistics)
PLATFORMS=['linux','windows']; CASES=['full','standard']; METHODS=['pow10','exp2','exp']
BLOCKS=10;SEED=2026111335;COOLDOWN=5;ITERATIONS=1_000_000
wine=ROOT/'profiling-tools/wine11/opt/wine-stable/bin/wine';server=wine.with_name('wineserver')
env=dict(os.environ,WINEPREFIX=str(ROOT/'wine11-prefix'),WINESERVER=str(server),WINEDEBUG='-all',WINEDLLOVERRIDES='winemenubuilder.exe=d')
binaries={'linux':ROOT/'master-gain-probe-linux','windows':ROOT/'master-gain-probe-windows.exe'}
def execute(platform,*args):
    command=[str(binaries[platform]),*map(str,args)]
    if platform=='windows': command.insert(0,str(wine))
    return json.loads(subprocess.check_output(command,text=True,env=env))
os.sched_setaffinity(0,{0})
try:
    accuracy={}
    for platform in PLATFORMS:
        accuracy[platform]=execute(platform,'--accuracy')
        (ROOT/f'results/master-gain-accuracy-{platform}.json').write_text(json.dumps(accuracy[platform],indent=2)+'\n')
    rng=random.Random(SEED);blocks=[];origin=time.perf_counter_ns();wall_started=time.time_ns();checksums={}
    for number in range(BLOCKS):
        if number:time.sleep(COOLDOWN)
        jobs=[(platform,case,method) for platform in PLATFORMS for case in CASES for method in METHODS];rng.shuffle(jobs)
        block=dict(number=number+1,started_ns=time.perf_counter_ns()-origin,runs=[])
        print(f'Block {number+1}/{BLOCKS}: {len(jobs)} randomized runs',flush=True)
        for platform,case,method in jobs:
            start=time.perf_counter_ns()-origin
            run=execute(platform,method,case,ITERATIONS)
            run.update(platform=platform,case=case,method=method,started_ns=start,finished_ns=time.perf_counter_ns()-origin)
            if run['burn_in_ns']<10_000_000:raise ValueError('Insufficient burn-in')
            key=(platform,case,method)
            if key in checksums and run['checksum']!=checksums[key]:raise ValueError('Non-reproducible checksum')
            checksums[key]=run['checksum'];block['runs'].append(run)
        block['finished_ns']=time.perf_counter_ns()-origin;blocks.append(block)
    results={}
    for platform in PLATFORMS:
        for case in CASES:
            data={method:[next(r['ns'] for r in b['runs'] if (r['platform'],r['case'],r['method'])==(platform,case,method)) for b in blocks] for method in METHODS}
            for method in METHODS[1:]:results[f'{platform}/{case}/{method}']=statistics.paired_statistics(data['pow10'],data[method])
    for (name,result),p in zip(results.items(),statistics.holm([r['p'] for r in results.values()])):
        result['p_holm']=p;result['status']='undefined' if p is None else 'not_detected' if p>=0.05 else 'slower' if result['difference']['mean']>0 else 'faster'
        print(name,result['status'],result['before']['mean'],result['after']['mean'],result['difference']['mean'],p,flush=True)
    conditions=dict(kind='master-gain-formula-proxy-not-dsp',description='Changing dB inputs: full -60..+12 and standard auto-volume -12..0; 1024 midpoint inputs repeat; no timing for constant mute; coefficient accuracy includes normalized 0 and one million finite intervals',blocks=BLOCKS,seed=SEED,cooldown_seconds=COOLDOWN,iterations=ITERATIONS,burn_in_ms=10,cases=CASES,methods=METHODS,platforms={'linux':'Linux x86_64 GNU','windows':'Windows x86_64 MSVC via Wine 11.0'},cpu=0,rustc=subprocess.check_output(['rustc','--version'],text=True).strip(),flags=['--edition=2024','-Dwarnings','-Copt-level=3','-Ccodegen-units=16','-Cpanic=abort'],windows_flags=['--target=x86_64-pc-windows-msvc','-Ctarget-feature=+crt-static','lld-link','static UCRT'],source_sha256=hashlib.sha256((ROOT/'master-gain-probe.rs').read_bytes()).hexdigest(),binary_sha256={k:hashlib.sha256(p.read_bytes()).hexdigest() for k,p in binaries.items()})
    (ROOT/'results/master-gain-probe.json').write_text(json.dumps(dict(conditions=conditions,wallclock=dict(started_unix_ns=wall_started,finished_unix_ns=time.time_ns()),accuracy=accuracy,blocks=blocks,results=results),indent=2)+'\n')
finally:
    subprocess.run([str(server),'-k'],env=env,check=False)
    subprocess.run([str(server),'-w'],env=env,check=False)
