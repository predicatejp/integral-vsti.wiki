from pathlib import Path
import hashlib,json,os,subprocess
r=Path('<experiment>');tree=r/'snapshots/c36-miri-selectors';out=r/'vst-final-c36-artifacts'
assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=tree,text=True).strip()=='e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80'
command=['c++','-std=c++17','-O3','-Wall','-Wextra','-Werror','-UNDEBUG','-I/tmp/sample-vsti-ci-sdk-clean','-I/tmp/sample-vsti-x11/root/usr/include','-I'+str(tree/'tests'),str(r/'vst-pitch-probe.cpp'),'-ldl','-lX11','-L/tmp/sample-vsti-x11/root/usr/lib/x86_64-linux-gnu','-o',str(out/'linux/abi-probe')]
subprocess.run(command,check=True)
log=subprocess.check_output([str(out/'linux/abi-probe'),str(out/'linux/after.so'),'--check'],text=True)
(r/'results/vst-final-c36-linux-abi.log').write_text(log);print(log,flush=True)
s=(r/'build-vst-windows-probe.py').read_text().replace('automation-vst-pitch-only/tests','snapshots/c36-miri-selectors/tests').replace('vst-pitch-artifacts/probe.exe','vst-final-c36-artifacts/windows/abi-probe.exe')
p=r/'build-vst-final-c36-windows-abi.py';p.write_text(s);subprocess.run(['python3',str(p)],check=True)
metadata=dict(commit='e3ac904cff7e3f5baf8b21e8d67f6bfdd148ce80',sdk_commit=subprocess.check_output(['git','rev-parse','HEAD'],cwd='/tmp/sample-vsti-ci-sdk-clean',text=True).strip(),checks='checkPrograms and checkPitchBend, each float32 and float64',test_source_sha256={str(p.relative_to(tree)):hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted([tree/'tests/abi-smoke.cpp',*list((tree/'tests').glob('*.h'))])},probe_source_sha256={platform:hashlib.sha256((r/('vst-pitch-probe.cpp'if platform=='linux'else'vst-pitch-probe-windows.cpp')).read_bytes()).hexdigest()for platform in ['linux','windows']},probe_binary_sha256={platform:hashlib.sha256((out/platform/('abi-probe'if platform=='linux'else'abi-probe.exe')).read_bytes()).hexdigest()for platform in ['linux','windows']},library_binary_sha256={platform:hashlib.sha256((out/platform/('after.so'if platform=='linux'else'after.dll')).read_bytes()).hexdigest()for platform in ['linux','windows']},linux_passed=True)
(r/'results/vst-final-c36-abi-metadata.json').write_text(json.dumps(metadata,indent=2)+'\n')
