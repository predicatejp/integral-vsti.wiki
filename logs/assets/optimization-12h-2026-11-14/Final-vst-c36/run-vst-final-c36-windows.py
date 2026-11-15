from pathlib import Path
import csv
import hashlib
import importlib.util
import io
import json
import math
import os
import platform
import subprocess
import time

root = Path('<experiment>')
spec = importlib.util.spec_from_file_location('paired', root/'baseline/scripts/bench-standard.py')
paired = importlib.util.module_from_spec(spec)
spec.loader.exec_module(paired)
artifacts = root/'vst-final-c36-artifacts/windows'
wine='<experiment>/profiling-tools/wine11/opt/wine-stable/bin/wine'
server='<experiment>/profiling-tools/wine11/opt/wine-stable/bin/wineserver'
env=dict(os.environ,WINEPREFIX=str(root/'wine11-prefix'),WINESERVER=server,WINEDEBUG='-all',WINEDLLOVERRIDES='winemenubuilder.exe=d')
def invoke(side,args):
    return subprocess.check_output([wine,str(artifacts/'probe.exe'),'Z:'+str(artifacts/(side+'.dll')),*args],text=True,env=env)
names = ['pitch-mono', 'pitch-poly', 'volume-mono', 'pitch-volume', 'reverb-mix', 'constant-mono']
output = root/'results/vst-final-c36-windows.json'
def measure(side, name):
    raw = invoke(side,[name,'10'])
    rows = list(csv.DictReader(io.StringIO(raw)))
    assert len(rows)==1 and rows[0]['case']==name
    row = rows[0]
    result = {k:float(row[k]) for k in ['ns','peak','rms']}
    result.update({k:int(row[k]) for k in ['burn_in_ns','burn_in_cycles','measurement_ns']})
    result['fingerprint']=row['fingerprint']
    assert result['burn_in_ns']>=10_000_000 and result['burn_in_cycles']>=1
    assert all(math.isfinite(result[k]) for k in ['ns','peak','rms'])
    assert result['ns']>0 and 0<=result['rms']<=result['peak'] and result['measurement_ns']>0
    return result
meta = json.loads((artifacts/'implementations.json').read_text())
for side in paired.SIDES:
    tree=Path(meta[side]['tree']);digest=hashlib.sha256()
    for path in sorted((tree/'src').rglob('*')):
        if path.is_file():
            digest.update(path.relative_to(tree).as_posix().encode()+b'\0');digest.update(path.read_bytes())
    meta[side]['source_sha256']=digest.hexdigest()
    meta[side]['dirty']=bool(paired.capture('git','status','--porcelain','--','src',cwd=tree))
    meta[side]['binary_sha256']=hashlib.sha256((artifacts/(side+'.dll')).read_bytes()).hexdigest()
conditions = dict(schema=4, suite_sha256=hashlib.sha256((root/'vst-pitch-probe-windows.cpp').read_bytes()).hexdigest(),
                  platform=platform.platform(),execution_environment='Windows x86_64 MSVC via Wine 11.0; static UCRT',cpu=next(line.split(':',1)[1].strip() for line in Path('/proc/cpuinfo').read_text().splitlines() if line.startswith('model name')),
                  sdk_commit=paired.capture('git','-C','/tmp/sample-vsti-ci-sdk-clean','rev-parse','HEAD'),
                  rate=48000, buffer=256, audio_seconds=4,
                  preparation_audio_seconds=2, blocks=10, burn_in_ms=10,
                  minimum_burn_in_cycles=1,cooldown_seconds=5,seed=2026111355,
                  cases=names,alternative='two-sided',alpha=.05,correction='holm',
                  affinity=sorted(os.sched_getaffinity(0)),
                  interface='Official SDK C++ fixtures calling the VST3 process ABI of the release cdylib',
                  rustc=paired.capture('rustc','--version','--verbose'),
                  python=platform.python_version(),numpy=paired.np.__version__,scipy=paired.scipy.__version__,
                  flags=['cargo build --release --locked --target=x86_64-pc-windows-msvc','static UCRT','C++17 -O3 -UNDEBUG -D_CRT_USE_BUILTIN_OFFSETOF'])
conditions['fixture_commit']='73b0ffa29e6ad723d86a354b62b41eb97340aa64'
conditions['probe_sha256']=hashlib.sha256((artifacts/'probe.exe').read_bytes()).hexdigest()
start=time.time_ns()
try:
    for side in paired.SIDES:
        print(side,invoke(side,['--check']),flush=True)
        abi_output=subprocess.check_output([wine,str(artifacts/'abi-probe.exe'),'Z:'+str(artifacts/(side+'.dll')),'--check'],env=env,text=True)
        print(abi_output,flush=True)
        if side=='after':
            (root/'results/vst-final-c36-windows-abi.log').write_text(abi_output)
            metadata_file=root/'results/vst-final-c36-abi-metadata.json'
            metadata=json.loads(metadata_file.read_text());metadata['windows_passed']=True;metadata_file.write_text(json.dumps(metadata,indent=2)+'\n')
    blocks=paired.run_blocks(names,measure,10,5,2026111355)
finally:
    output.with_suffix('.wallclock.json').write_text(json.dumps(dict(start_unix_ns=start,finish_unix_ns=time.time_ns()))+'\n')
    subprocess.run([server,'-k'],env=env,check=False)
    subprocess.run([server,'-w'],env=env,check=False)
cases=paired.analyze(blocks,names)
output.write_text(json.dumps(dict(conditions=conditions,implementations=meta,blocks=blocks,cases=cases),indent=2)+'\n')
raise SystemExit(paired.report(cases))
