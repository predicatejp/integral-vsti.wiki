#!/usr/bin/env python3
import hashlib, importlib.util, json, os, random, subprocess, sys, time
from pathlib import Path
ROOT=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('paired_statistics',ROOT/'baseline/scripts/bench-standard.py')
statistics=importlib.util.module_from_spec(spec);spec.loader.exec_module(statistics)
CASES=['unchanged','8','13','19','21','33','37','52','66','76','93','109','133','multi','zero-only','mixed-zero','dense-2','dense-6','dense-16','dense-134']
METHODS=['full','sparse','single']
BLOCKS=10;SEED=2026111443;COOLDOWN=5;ITERATIONS=1_000_000
binary=ROOT/'numeric-copy-probe'
os.sched_setaffinity(0,{0})
rng=random.Random(SEED);blocks=[];origin=time.perf_counter_ns();wall_started=time.time_ns();checksums={}
for number in range(BLOCKS):
    if number:time.sleep(COOLDOWN)
    jobs=[(case,method) for case in CASES for method in METHODS];rng.shuffle(jobs)
    block=dict(number=number+1,started_ns=time.perf_counter_ns()-origin,runs=[])
    print(f'Block {number+1}/{BLOCKS}: {len(jobs)} randomized runs',flush=True)
    for case,method in jobs:
        start=time.perf_counter_ns()-origin
        run=json.loads(subprocess.check_output([str(binary),method,case,str(ITERATIONS)],text=True))
        run.update(case=case,method=method,started_ns=start,finished_ns=time.perf_counter_ns()-origin)
        if run['burn_in_ns']<10_000_000:raise ValueError('Insufficient burn-in')
        key=case
        if key in checksums and run['checksum']!=checksums[key]:raise ValueError('Different comparison result')
        checksums[key]=run['checksum'];block['runs'].append(run)
    block['finished_ns']=time.perf_counter_ns()-origin;blocks.append(block)
results={}
for case in CASES:
    data={method:[next(r['ns'] for r in b['runs'] if r['case']==case and r['method']==method) for b in blocks] for method in METHODS}
    for method in METHODS[1:]:results[case+'/'+method]=statistics.paired_statistics(data['full'],data[method])
for (name,result),p in zip(results.items(),statistics.holm([r['p'] for r in results.values()])):
    result['p_holm']=p;result['status']='undefined' if p is None else 'not_detected' if p>=0.05 else 'slower' if result['difference']['mean']>0 else 'faster'
    print(name,result['status'],result['before']['mean'],result['after']['mean'],result['difference']['mean'],p)
conditions=dict(kind='parameter-comparison-proxy-not-dsp',description='134-value numeric change mask,15 group flags,and final snapshot save; alternating two input arrays every iteration; numeric values and NaN payloads retained; signed zero may keep the previous private DSP-cache sign; owned caller copy excluded equally from every method',blocks=BLOCKS,seed=SEED,cooldown_seconds=COOLDOWN,iterations=ITERATIONS,burn_in_ms=10,cases=CASES,methods=METHODS,cpu=0,rustc=subprocess.check_output(['rustc','--version'],text=True).strip(),flags=['--edition=2024','-Dwarnings','-Copt-level=3','-Ccodegen-units=16','-Cpanic=abort'],source_sha256=hashlib.sha256((ROOT/'numeric-copy-probe.rs').read_bytes()).hexdigest(),binary_sha256=hashlib.sha256(binary.read_bytes()).hexdigest())
(ROOT/'results/numeric-copy-probe.json').write_text(json.dumps(dict(conditions=conditions,wallclock=dict(started_unix_ns=wall_started,finished_unix_ns=time.time_ns()),blocks=blocks,results=results),indent=2)+'\n')
